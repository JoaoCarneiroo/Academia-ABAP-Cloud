@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Exercício 2 Academia ABAP (CDS Views)'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_FABAP_EXER02_JBC 
    as select from /dmo/connection as Connection
      inner join   /dmo/carrier    as Carrier on Carrier.carrier_id = Connection.carrier_id
{
    key Connection.carrier_id                      as CarrierId,
        Carrier.name                               as CarrierName,
        count( distinct Connection.connection_id ) as Total_Connections,
        max( Connection.distance )                 as Max_Distance
}
group by Connection.carrier_id,
         Carrier.name
