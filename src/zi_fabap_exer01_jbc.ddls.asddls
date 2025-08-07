@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Exercício 1 Academia ABAP (CDS Views)'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_FABAP_EXER01_JBC
  as select from /dmo/flight  as Flight
    inner join   /dmo/carrier as Carrier on Flight.carrier_id = Carrier.carrier_id
{
  key Flight.carrier_id     as CarrierId,
  key Flight.connection_id  as ConnectionId,
  key Flight.flight_date    as FlightDate,
      Flight.seats_max      as SeatsMax,
      Flight.seats_occupied as SeatsOccupied,
      Carrier.name          as CarrierName,
      
// Primeiro cast sem sinal de %
      cast( (Flight.seats_occupied / Flight.seats_max) * 100 as abap.dec(8,2)) as PercentagemSeatsOccupied,

// Segundo cast com sinal de % (é preciso ter dois casts devido ao simbolo % não ser decimal)
      concat( cast( 
              cast( (Flight.seats_occupied / Flight.seats_max) * 100 as abap.dec(8,2) 
                  )  as abap.char( 10) ), '%' ) 
                            as PercentagemSeatsOccupied2
                            

       
}
