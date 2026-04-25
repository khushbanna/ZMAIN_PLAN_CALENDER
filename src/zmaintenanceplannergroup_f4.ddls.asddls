@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4 CDS FOR MaintenancePlannerGroup'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZMaintenancePlannerGroup_F4 as select distinct from I_MaintenanceItem as A 
{
    key A.MaintenancePlannerGroup 
} group by A.MaintenancePlannerGroup 
