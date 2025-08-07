CLASS zcl_fabap_jul2025_exer09_jbc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_fabap_jul2025_exer09_jbc IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    "Estrutura
    TYPES: BEGIN OF ty_flight,
             carrier_id    TYPE /dmo/carrier_id,        "ID da Linha Aérea
             connection_id TYPE /dmo/connection_id,     "ID do Voo
             price         TYPE /dmo/flight_price,      "Preço do Voo
             distance      TYPE /dmo/flight_distance,   "Distância do Voo
           END OF ty_flight.

    "Tabela
    DATA t_flights TYPE STANDARD TABLE OF ty_flight
       WITH NON-UNIQUE KEY carrier_id connection_id.


**********************************************************************

    SELECT flight~carrier_id,
           flight~connection_id,
           flight~price,
           connection~distance
         FROM /dmo/flight             AS flight
           INNER JOIN /dmo/connection AS connection
                       ON  flight~carrier_id    = connection~carrier_id
                       AND flight~connection_id = connection~connection_id
         WHERE connection~distance > 1000
           AND flight~carrier_id   = 'UA'
         INTO TABLE @t_flights.

    LOOP AT t_flights ASSIGNING FIELD-SYMBOL(<fs_flight>).
      <fs_flight>-price *= '1.10'.
      out->write( |Preço atualizado para voo { <fs_flight>-carrier_id }-{ <fs_flight>-connection_id }| ).
    ENDLOOP.


  ENDMETHOD.
ENDCLASS.
