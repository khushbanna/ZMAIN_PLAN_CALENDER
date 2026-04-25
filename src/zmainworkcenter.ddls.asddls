@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS FOR WORK  CENTER F4'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZMAINWORKCENTER as select distinct from I_WorkCenter as A 
{
    key A.WorkCenter 
} where A.WorkCenterCategoryCode = '0005'
group by A.WorkCenter
