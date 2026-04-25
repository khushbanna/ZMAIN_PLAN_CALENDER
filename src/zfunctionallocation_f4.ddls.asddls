@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS FOR FunctionalLocation F4'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZFunctionalLocation_F4 as select  from I_MaintenanceItem as A 
{
    key cast( A.FunctionalLocation as abap.char( 50 ) ) as FunctionalLocation
} group by A.FunctionalLocation 
