@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4  CDS  FOR  MaintenancePlanningPlant'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZMaintenancePlanningPlant_F4 as select distinct from  I_MaintenanceItem as A 
 {
     
   key A.MaintenancePlanningPlant    
     
         
 }group by A.MaintenancePlanningPlant
