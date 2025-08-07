CLASS zcl_fabap_jul2025_exer04_jbc DEFINITION
                                   PUBLIC
                                   FINAL
                                   CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER04_JBC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA t_funcionarios TYPE TABLE OF REF TO zcl_fabap_jul2025_exer03_jbc.
    DATA o_funcionario  TYPE REF TO zcl_fabap_jul2025_exer03_jbc.

    o_funcionario = lcl_fabrica=>create_funcionario(
      i_tipo = 'INTEGRAL'
      i_nome = 'João Carneiro'
      i_id = '123'
      i_salario = '1500.00'
      i_bonus = '100.00' ).

    APPEND o_funcionario TO t_funcionarios.

    o_funcionario = lcl_fabrica=>create_funcionario(
      i_tipo = 'HORISTA'
      i_nome = 'Diana Pereira'
      i_id = '1234'
      i_salario = '800.00'
      i_horas = 100 ).

    APPEND o_funcionario TO t_funcionarios.

    LOOP AT t_funcionarios INTO o_funcionario.
      out->write( o_funcionario->exibir_dados( ) ).
      out->write( |Salário Total: { o_funcionario->calcular_salario( ) }€| ).
    ENDLOOP.


  ENDMETHOD.
ENDCLASS.
