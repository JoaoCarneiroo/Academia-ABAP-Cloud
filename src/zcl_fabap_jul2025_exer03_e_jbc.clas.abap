CLASS zcl_fabap_jul2025_exer03_e_jbc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER03_E_JBC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA: t_funcionario TYPE TABLE OF REF TO zcl_fabap_jul2025_exer03_jbc. "Funcionários

    DATA(o_integral) = NEW zcl_fabap_jul2025_exer03_1_jbc(
      i_nome = 'João Carneiro'
      i_id = '123'
      i_salario = '1500.00'
      i_bonus = '100.00' ).

    DATA(o_horista) = NEW zcl_fabap_jul2025_exer03_2_jbc(
      i_nome = 'Diana Pereira'
      i_id = '1234'
      i_salario = '800.00'
      i_horas = 160 ).

    APPEND o_integral TO t_funcionario. "Funcionário Integral
    APPEND o_horista  TO t_funcionario. "Funcionário Horista

    LOOP AT t_funcionario INTO DATA(o_funcionario).
      out->write( o_funcionario->exibir_dados( ) ).
      out->write( |Salário: { o_funcionario->calcular_salario( ) }| ).
    ENDLOOP.


  ENDMETHOD.
ENDCLASS.
