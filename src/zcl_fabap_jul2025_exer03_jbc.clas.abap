CLASS zcl_fabap_jul2025_exer03_jbc DEFINITION
                                   PUBLIC
                                   ABSTRACT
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



CLASS ZCL_FABAP_JUL2025_EXER03_JBC IMPLEMENTATION.


  METHOD calcular_salario.

    r_salario = v_salario.

  ENDMETHOD. " calcular_salario


  METHOD constructor.

    v_nome = i_nome.
    v_id = i_id.
    v_salario = i_salario.

  ENDMETHOD. " constructor


  METHOD exibir_dados.

    r_dados = |Nome: { v_nome }, ID: { v_id }, Salário: { v_salario }|.

  ENDMETHOD. " exibir_dados
ENDCLASS.
