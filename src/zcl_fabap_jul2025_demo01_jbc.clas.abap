CLASS zcl_fabap_jul2025_demo01_jbc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_DEMO01_JBC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

data: agag type c LENGTH 255 , ff type c LENGTH 255.

    DATA nome TYPE string VALUE 'João Carneiro'.
    out->write( |Olá | && nome && |, tu és lindo!| ).


  ENDMETHOD.
ENDCLASS.
