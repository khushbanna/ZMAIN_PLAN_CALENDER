@EndUserText.label: 'RESPONCE CDS'
@Metadata.allowExtensions: true
// @OData.publish : true
@ObjectModel: {
    query: {
        implementedBy: 'ABAP:ZCL_MAIN_PLAN_CALENDER_CLASS'
    }
}
// @OData.publish : true
 
define root custom entity ZMAIN_PLAN_MAINT_FINAL 
{
 key   MONT   : abap.char( 10 );
 key     YEA    : abap.char( 5 );
     Equipment  : abap.char( 18 ) ;
     EquipmentName : abap.char( 50 );
     FunctionalLocation :abap.char( 30 ) ;
     MaintenancePlanningPlant : abap.char( 4 ) ;
     MaintenancePlannerGroup : abap.char( 3 )  ;
     MaintenancePlan  : abap.char( 12 ) ;
     MaintenanceItemDescription : abap.char( 50 ) ;
     WorkCenter : abap.char( 8 ) ;
     DATE01 : abap.dats ;
     DATE02 : abap.dats ;
     DATE03 : abap.dats ;
     DATE04 : abap.dats ;
     DATE05 : abap.dats ;
     DATE06 : abap.dats ;
     DATE07 : abap.dats ;
     DATE08 : abap.dats ;
     DATE09 : abap.dats ;
     DATE10 : abap.dats ;
     DATE11 : abap.dats ;
     DATE12 : abap.dats ;
     DATE13 : abap.dats ;
     DATE14 : abap.dats ;
     DATE15 : abap.dats ;
     DATE16 : abap.dats ;
     DATE17 : abap.dats ;
     DATE18 : abap.dats ;
     DATE19 : abap.dats ;
     DATE20 : abap.dats ;
     DATE21 : abap.dats ;
     DATE22 : abap.dats ;
     DATE23 : abap.dats ;
     DATE24 : abap.dats ;
     DATE25 : abap.dats ;
     DATE26 : abap.dats ;
     DATE27 : abap.dats ;
     DATE28 : abap.dats ;
     DATE29 : abap.dats ;
     DATE30 : abap.dats ;
     DATE31 : abap.dats ;
     X01    : abap.char(2) ;
     X02    : abap.char(2) ;
     X03    : abap.char(2) ;
     X04    : abap.char(2) ;
     X05    : abap.char(2) ;
     X06    : abap.char(2) ;
     X07    : abap.char(2) ;
     X08    : abap.char(2) ;
     X09    : abap.char(2) ;
     X10    : abap.char(2) ;
     X11    : abap.char(2) ;
     X12    : abap.char(2) ;
     X13    : abap.char(2) ;
     X14    : abap.char(2) ;
     X15    : abap.char(2) ;
     X16    : abap.char(2) ;
     X17    : abap.char(2) ;
     X18    : abap.char(2) ;
     X19    : abap.char(2) ;
     X20    : abap.char(2) ;
     X21    : abap.char(2) ;
     X22    : abap.char(2) ;
     X23    : abap.char(2) ;
     X24    : abap.char(2) ;
     X25    : abap.char(2) ;
     X26    : abap.char(2) ;
     X27    : abap.char(2) ;
     X28    : abap.char(2) ;
     X29    : abap.char(2) ;
     X30    : abap.char(2) ;
     X31    : abap.char(2) ;    
  
 
 
    
}
