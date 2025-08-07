CLASS zcl_fabap_jul2025_exer03_1_jbc DEFINITION
                                     PUBLIC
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



CLASS ZCL_FABAP_JUL2025_EXER03_1_JBC IMPLEMENTATION.


  METHOD calcular_salario.

    r_salario = v_salario + v_bonus.

  ENDMETHOD.


  METHOD constructor.

    super->constructor( i_nome = i_nome i_id = i_id i_salario = i_salario ).
    v_bonus = i_bonus.

  ENDMETHOD.
ENDCLASS.
