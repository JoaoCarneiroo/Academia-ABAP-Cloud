CLASS zcl_fabap_jul2025_exer10_jbc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS zcl_fabap_jul2025_exer10_jbc IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

    "Estruturas
    TYPES: BEGIN OF ty_flight,
             carrier_id    TYPE /dmo/flight-carrier_id,        "ID da Linha Aérea
             connection_id TYPE /dmo/flight-connection_id,     "ID do Voo
           END OF ty_flight.

    TYPES: BEGIN OF ty_booking,
             carrier_id    TYPE /dmo/booking-carrier_id,       "ID da Linha Aérea
             connection_id TYPE /dmo/booking-connection_id,    "ID do Voo
             flight_date   TYPE /dmo/booking-flight_date,      "Data do Voo
           END OF ty_booking.

    "Tabelas
    DATA t_flights  TYPE SORTED TABLE OF ty_flight
      WITH NON-UNIQUE KEY carrier_id connection_id.

    DATA t_bookings TYPE SORTED TABLE OF ty_booking
      WITH NON-UNIQUE KEY carrier_id connection_id flight_date.


**********************************************************************

    "Seleciona os dados da tabela de voos (ID da Linha Aérea e ID do Voo)
    SELECT carrier_id, connection_id
      FROM /dmo/flight
      INTO TABLE @t_flights.

    "Seleciona os dados da tabela de reservas (ID da Linha Aérea, ID do Voo e Data do Voo)
    SELECT carrier_id, connection_id, flight_date
      FROM /dmo/booking
      FOR ALL ENTRIES IN @t_flights
      WHERE carrier_id      = @t_flights-carrier_id
        AND connection_id   = @t_flights-connection_id
      INTO TABLE @t_bookings.


    "Loops para exibir os dados
    LOOP AT t_flights INTO DATA(ls_flight).

      CHECK line_exists( t_bookings[ carrier_id    = ls_flight-carrier_id
                                     connection_id = ls_flight-connection_id ] ).

      DATA(ls_line) = line_index( t_bookings[ carrier_id    = ls_flight-carrier_id
                                              connection_id = ls_flight-connection_id ] ).

      LOOP AT t_bookings FROM ls_line INTO DATA(ls_booking).
        IF ls_booking-carrier_id <> ls_flight-carrier_id OR ls_booking-connection_id <> ls_flight-connection_id.
          EXIT.
        ENDIF.
        out->write( |Voo { ls_booking-carrier_id } { ls_booking-connection_id }: { ls_booking-flight_date }| ).
      ENDLOOP.

    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
