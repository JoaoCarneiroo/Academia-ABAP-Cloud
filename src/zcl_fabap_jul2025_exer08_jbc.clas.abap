CLASS zcl_fabap_jul2025_exer08_jbc DEFINITION
                                   PUBLIC
                                   FINAL
                                   CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_fabap_jul2025_exer08_jbc IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    " ----------------------------------------------------------------------
    " Tópico: Inline Declarations
    " Descrição: Declaração de variáveis depois do ABAP 7.40.
    " ----------------------------------------------------------------------
    DATA(lv_carrid) = 'AA'.

    out->write( |New Version - Carrier ID: { lv_carrid }| ).


**********************************************************************

    TYPES: BEGIN OF ty_flight,
             carrid      TYPE /dmo/carrier_id,
             connid      TYPE /dmo/connection_id,
             flight_date TYPE /dmo/flight_date,
             price       TYPE /dmo/flight_price,
           END OF ty_flight.

    DATA: lt_flights TYPE SORTED TABLE OF ty_flight WITH NON-UNIQUE KEY carrid connid.

    lt_flights = VALUE #( ( carrid = 'LH' connid = '0400' flight_date = '20250725' ) ).

    LOOP AT lt_flights INTO DATA(ls_flight).
      out->write( |New Version - Flight: { ls_flight-carrid }-{ ls_flight-connid }| ).
    ENDLOOP.


**********************************************************************
    SELECT * "#EC CI_NOWHERE
        FROM /dmo/flight
            INTO TABLE @DATA(lt_flights_select)
            UP TO 2 ROWS.
    out->write( |New Version - Flights found (SELECT): { lines( lt_flights_select ) }| ).


    " ----------------------------------------------------------------------
    " Tópico: Table Expressions
    " Descrição: Acesso a linhas de tabelas internas depois do ABAP 7.40.
    " ----------------------------------------------------------------------
    DATA(ls_flight_expr) = lt_flights[ 1 ].
    out->write( |New Version - First Flight: { ls_flight_expr-carrid }-{ ls_flight_expr-connid }| ).

    DATA(ls_flight_key) = lt_flights[ carrid = 'LH' connid = '0400' ].
    out->write( |New Version - Flight LH-0400: { ls_flight_expr-carrid }-{ ls_flight_expr-connid }| ).



    " ----------------------------------------------------------------------
    " Tópico: Conversion Operator CONV
    " Descrição: Conversão de tipos de dados depois do ABAP 7.40.
    " ----------------------------------------------------------------------
    DATA(lv_char) = '12345'.

    DATA(lv_int) = CONV int8( lv_char ).

    out->write( |New Version - Converted to INT: { lv_int }| ).



    " ----------------------------------------------------------------------
    " Tópico: Value Operator VALUE
    " Descrição: Inicialização de estruturas e tabelas internas depois do ABAP 7.40.
    " ----------------------------------------------------------------------
    DATA(ls_connection) = VALUE /dmo/connection(
      airport_from_id = 'FRA'
      airport_to_id   = 'JFK'
    ).

    out->write( |New Version - Connection: { ls_connection-airport_from_id }-{ ls_connection-airport_to_id }| ).


    lt_flights = VALUE #( BASE lt_flights
        ( carrid = 'UA' connid = '0001' flight_date = '20250725' ) ).

    out->write( |New Version - Flights count (VALUE): { lines( lt_flights ) }| ).



    " ----------------------------------------------------------------------
    " Tópico: LOOP X FOR operator
    " Descrição: Criação de tabelas internas com loops explícitos depois do ABAP 7.50.
    " ----------------------------------------------------------------------
    DATA lt_flights_for TYPE STANDARD TABLE OF ty_flight.

    LOOP AT lt_flights INTO ls_flight WHERE carrid = 'UA'.
      APPEND ls_flight TO lt_flights_for.
    ENDLOOP.

    out->write( |New Version - Flights for UA (FOR): { lines( lt_flights_for ) }| ).

    " ----------------------------------------------------------------------
    " Tópico: Reduction operator REDUCE
    " Descrição: Redução de tabelas internas com loops explícitos depois do ABAP 7.50.
    " ----------------------------------------------------------------------
    TYPES ty_number TYPE STANDARD TABLE OF i WITH EMPTY KEY.

    DATA(lt_numbers) = VALUE ty_number( ( 1 ) ( 2 ) ( 3 ) ).

    DATA(lv_version) = REDUCE i(
                       INIT x = 0
                       FOR ty_number
                       IN lt_numbers
                       NEXT x += ty_number ).
    out->write( |New Version - Sum: { lv_version }| ).



    " ----------------------------------------------------------------------
    " Tópico: Conditional operators COND and SWITCH
    " Descrição: Expressões condicionais com IF/ELSEIF/ELSE e CASE depois do ABAP 7.40.
    " ----------------------------------------------------------------------
    DATA(lv_value) = 2.

    DATA(lv_cond_switch) = COND #(
        WHEN lv_value > 0 THEN 'Success'
        WHEN lv_value < 0 THEN 'Warning'
        ELSE 'Error' ).

    out->write( |New Version - Status (COND): { lv_cond_switch }| ).


    lv_cond_switch = SWITCH #( lv_value
        WHEN 1 THEN 'Sucess'
        WHEN 2 THEN 'Warning'
        ELSE 'Other' ).

    out->write( |New Version - Status (SWITCH): { lv_cond_switch }| ).



    " ----------------------------------------------------------------------
    " Tópico: Loop at Group By
    " Descrição: Agrupamento de dados em loops de tabelas internas depois do ABAP 7.50.
    " ----------------------------------------------------------------------
    TYPES ty_flights_group TYPE STANDARD TABLE OF ty_flight WITH EMPTY KEY.

    DATA(lt_flights_group) = VALUE ty_flights_group( ( carrid = 'LH' connid = '0400' price = '100' )
                                                     ( carrid = 'LH' connid = '0401' price = '150' )
                                                     ( carrid = 'UA' connid = '0001' price = '200' ) ).


    LOOP AT lt_flights_group INTO DATA(ls_flight_group)
         GROUP BY ls_flight_group-carrid.
      DATA(lv_total_price_group)
       = REDUCE /dmo/flight_price( INIT s = 0 FOR member IN GROUP ls_flight_group NEXT s = s + member-price ).
      out->write( |New Version - Carrier { ls_flight_group-carrid } Total Price: { lv_total_price_group }| ).
    ENDLOOP.

    " ----------------------------------------------------------------------
    " Tópico: Filter
    " Descrição: Filtragem de tabelas internas com loops explícitos depois do ABAP 7.40.
    " ----------------------------------------------------------------------


    DATA(lt_flights_value_filter) = FILTER #(
                                    lt_flights
                                    WHERE carrid = CONV #( 'UA' )
                                    ).

    out->write( |New Version - Filtered flights (LH): { lines( lt_flights_value_filter ) }| ).

  ENDMETHOD.

ENDCLASS.
