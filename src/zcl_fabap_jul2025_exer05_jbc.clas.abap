CLASS zcl_fabap_jul2025_exer05_jbc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER05_JBC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    "Exercício 1
    SELECT * FROM zi_fabap_exer01_jbc
      INTO TABLE @DATA(t_table1).

    out->write( t_table1 ).

    "Exercício 2
    SELECT * FROM zi_fabap_exer02_jbc
        INTO TABLE @DATA(t_table2).

    out->write( '===================================' ).
    out->write( t_table2 ).

    "Exercício 3
    SELECT * FROM zi_fabap_exer03_jbc
        INTO TABLE @DATA(t_table3).

    out->write( '===================================' ).
    out->write( t_table3 ).
  ENDMETHOD.
ENDCLASS.
