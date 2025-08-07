*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

" Classe Funcionário
CLASS zcl_fabap_jul2025_exer03_jbc DEFINITION
                                   CREATE PUBLIC .

  PUBLIC SECTION.
    DATA v_nome    TYPE string.
    DATA v_id      TYPE string.
    DATA v_salario TYPE decfloat16.

    METHODS constructor
      IMPORTING
        i_nome    TYPE string
        i_id      TYPE string
        i_salario TYPE decfloat16.

    METHODS calcular_salario
      RETURNING VALUE(r_salario) TYPE decfloat16.

    METHODS exibir_dados
      RETURNING VALUE(r_dados)   TYPE string.

  PROTECTED SECTION.

  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_fabap_jul2025_exer03_jbc IMPLEMENTATION.

  METHOD calcular_salario.

    r_salario = v_salario.

  ENDMETHOD. " calcular_salario

  METHOD exibir_dados.

    r_dados = |Nome: { v_nome }, ID: { v_id }, Salário: { v_salario }|.

  ENDMETHOD. " exibir_dados


  METHOD constructor.

    v_nome = i_nome.
    v_id = i_id.
    v_salario = i_salario.

  ENDMETHOD. " constructor

ENDCLASS.

" Classe Salário Integral (Salário + Bônus)
CLASS lcl_fabap_jul2025_exer03_1_jbc DEFINITION
                                     INHERITING FROM ZCL_FABAP_JUL2025_EXER03_JBC
                                     FINAL
                                     CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        i_nome    TYPE string
        i_id      TYPE string
        i_salario TYPE decfloat16
        i_bonus   TYPE decfloat16 OPTIONAL.

    METHODS: calcular_salario REDEFINITION.


  PROTECTED SECTION.

  PRIVATE SECTION.
    DATA: v_bonus TYPE decfloat16.
ENDCLASS.


CLASS lcl_fabap_jul2025_exer03_1_jbc IMPLEMENTATION.


  METHOD calcular_salario.

    r_salario = v_salario + v_bonus.

  ENDMETHOD.


  METHOD constructor.

    super->constructor( i_nome = i_nome i_id = i_id i_salario = i_salario ).
    v_bonus = i_bonus.

  ENDMETHOD.

ENDCLASS.

" Classe Salário Horista (Salário * Horas)
CLASS lcl_fabap_jul2025_exer03_2_jbc DEFINITION
                                     INHERITING FROM ZCL_FABAP_JUL2025_EXER03_JBC
                                     FINAL
                                     CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        i_nome    TYPE string
        i_id      TYPE string
        i_salario TYPE decfloat16
        i_horas   TYPE i OPTIONAL.

    METHODS: calcular_salario REDEFINITION.


  PROTECTED SECTION.
  PRIVATE SECTION.
    DATA v_horas TYPE i.
ENDCLASS.



CLASS lcl_fabap_jul2025_exer03_2_jbc IMPLEMENTATION.



  METHOD calcular_salario.

    r_salario = v_salario * v_horas.

  ENDMETHOD.


  METHOD constructor.

    super->constructor( i_nome = i_nome i_id = i_id i_salario = i_salario ).
    v_horas = i_horas.

  ENDMETHOD.

ENDCLASS.

" Classe Fábrica (Factory Method)
CLASS lcl_fabrica DEFINITION CREATE PRIVATE.
  PUBLIC SECTION.
    CLASS-METHODS create_funcionario
      IMPORTING
                i_tipo                TYPE string
                i_nome                TYPE string
                i_id                  TYPE string
                i_salario             TYPE decfloat16
                i_bonus               TYPE decfloat16 OPTIONAL
                i_horas               TYPE i OPTIONAL
      RETURNING VALUE(o_funcionario) TYPE REF TO zcl_fabap_jul2025_exer03_jbc.
ENDCLASS.

CLASS lcl_fabrica IMPLEMENTATION.
  METHOD create_funcionario.
    CASE i_tipo.
      WHEN 'INTEGRAL'.
        o_funcionario = NEW lcl_fabap_jul2025_exer03_1_jbc(
          i_nome = i_nome
          i_id = i_id
          i_salario = i_salario
          i_bonus = i_bonus ).
      WHEN 'HORISTA'.
        o_funcionario = NEW lcl_fabap_jul2025_exer03_2_jbc(
          i_nome = i_nome
          i_id = i_id
          i_salario = i_salario
          i_horas = i_horas ).
      WHEN OTHERS.
        o_funcionario = NEW zcl_fabap_jul2025_exer03_jbc( i_nome = i_nome i_id = i_id i_salario = i_salario ).
    ENDCASE.
  ENDMETHOD.
ENDCLASS.
