CLASS zcl_fabap_jul2025_exer06_e_jbc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER06_E_JBC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    zcl_fabap_jul2025_exer06_jbc=>get_data( IMPORTING et_data = DATA(t_data) ).

    out->write( t_data ).

  ENDMETHOD.
ENDCLASS.
