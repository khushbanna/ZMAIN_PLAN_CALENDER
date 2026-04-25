CLASS zcl_main_plan_calender_class DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    TYPES : BEGIN OF TY_FINLA ,

         Equipment  TYPE  I_Equipment-Equipment,
         EquipmentName TYPE I_EquipmentText-EquipmentName ,
         FunctionalLocation TYPE   I_MAINTENANCEITEM-FunctionalLocation ,
         MaintenancePlanningPlant TYPE I_MAINTENANCEITEM-MaintenancePlanningPlant ,
         MaintenancePlannerGroup TYPE I_MAINTENANCEITEM-MaintenancePlannerGroup ,
         MaintenancePlan TYPE I_MAINTENANCEITEM-MaintenancePlan ,
         MaintenanceItemDescription TYPE I_MAINTENANCEITEM-MaintenanceItemDescription ,
*         MaintenanceCallNextPlannedDate TYPE I_MAINTENANCEPLANSCHEDULE-MaintenanceCallNextPlannedDate ,
         WorkCenter  TYPE  I_WorkCenter-WorkCenter,
         DATE01   TYPE SY-datum ,
         DATE02   TYPE SY-datum ,
         DATE03   TYPE SY-datum,
         DATE04   TYPE SY-datum ,
         DATE05   TYPE SY-datum ,
         DATE06   TYPE SY-datum ,
         DATE07   TYPE SY-datum ,
         DATE08   TYPE SY-datum,
         DATE09   TYPE SY-datum ,
         DATE10   TYPE SY-datum ,
         DATE11   TYPE SY-datum,
         DATE12   TYPE SY-datum,
         DATE13   TYPE SY-datum ,
         DATE14   TYPE SY-datum ,
         DATE15   TYPE SY-datum ,
         DATE16   TYPE SY-datum ,
         DATE17   TYPE SY-datum ,
         DATE18   TYPE SY-datum ,
         DATE19   TYPE SY-datum ,
         DATE20   TYPE SY-datum ,
         DATE21   TYPE SY-datum ,
         DATE22   TYPE SY-datum ,
         DATE23   TYPE SY-datum ,
         DATE24   TYPE SY-datum ,
         DATE25   TYPE SY-datum ,
         DATE26   TYPE SY-datum ,
         DATE27   TYPE SY-datum ,
         DATE28   TYPE SY-datum ,
         DATE29   TYPE SY-datum ,
         DATE30   TYPE SY-datum ,
         DATE31   TYPE SY-datum ,
         X01(2)      TYPE C  ,
         X02(2)      TYPE C  ,
         X03(2)      TYPE C  ,
         X04(2)      TYPE C  ,
         X05(2)      TYPE C  ,
         X06(2)      TYPE C  ,
         X07(2)      TYPE C  ,
         X08(2)      TYPE C  ,
         X09(2)      TYPE C  ,
         X10(2)      TYPE C  ,
         X11(2)      TYPE C  ,
         X12(2)      TYPE C  ,
         X13(2)      TYPE C  ,
         X14(2)      TYPE C  ,
         X15(2)      TYPE C  ,
         X16(2)      TYPE C  ,
         X17(2)      TYPE C  ,
         X18(2)      TYPE C  ,
         X19(2)      TYPE C  ,
         X20(2)      TYPE C  ,
         X21(2)      TYPE C  ,
         X22(2)      TYPE C  ,
         X23(2)      TYPE C  ,
         X24(2)      TYPE C  ,
         X25(2)      TYPE C  ,
         X26(2)      TYPE C  ,
         X27(2)      TYPE C  ,
         X28(2)      TYPE C  ,
         X29(2)      TYPE C  ,
         X30(2)      TYPE C  ,
         X31(2)      TYPE C  ,
         MONT(10)    TYPE C,
         YEA(5)      TYPE C ,


      END OF ty_finla .

   DATA: IT_FINAL TYPE TABLE OF ty_finla ,
         WA_FINAL TYPE ty_finla .

*  data : lv_plan

   INTERFACES if_rap_query_provider.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_MAIN_PLAN_CALENDER_CLASS IMPLEMENTATION.


   METHOD if_rap_query_provider~select.
*  METHOD if_oo_adt_classrun~main.


    DATA:it_total TYPE TABLE OF  ZMAIN_PLAN_MAINT_FINAL . " ZMAIN_PLAN_MAINT_FINAL.

    DATA: lt_response TYPE TABLE OF ZMAIN_PLAN_MAINT_FINAL . " ZMAIN_PLAN_MAINT_FINAL.
    DATA:lt_current_output TYPE TABLE OF ZMAIN_PLAN_MAINT_FINAL . "ZMAIN_PLAN_MAINT_FINAL.
    DATA:wa1 TYPE  ZMAIN_PLAN_MAINT_FINAL ."ZMAIN_PLAN_MAINT_FINAL.

    DATA(lv_top)           = io_request->get_paging( )->get_page_size( ).
    DATA(lv_skip)          = io_request->get_paging( )->get_offset( ).
    DATA(lt_clause) = io_request->get_filter( )->get_as_sql_string( ).
    DATA(lt_filter)        = io_request->get_filter( )->get_as_sql_string( ).
    DATA(lt_fields)        = io_request->get_requested_elements( ).
    DATA(lt_sort)          = io_request->get_sort_elements( ).

    DATA(get_agge)         = io_request->get_aggregation(  ) .
    DATA(get_agge1)         = io_request->get_aggregation(  )->co_standard_aggregation_method .

    TRY.
        DATA(lt_filter_cond) = io_request->get_filter( )->get_as_ranges( ).
      CATCH cx_rap_query_filter_no_range INTO DATA(lx_no_sel_option).
    ENDTRY.

     DATA(MONT)                  =  VALUE #( lt_filter_cond[ name   =  'MONT'  ]-range OPTIONAL ).
     DATA(YEAR)                  =  VALUE #( lt_filter_cond[ name   =  'YEA'  ]-range OPTIONAL ).

    DATA(mainworkcenter)             =  VALUE #( lt_filter_cond[ name   =  'WORKCENTER'  ]-range OPTIONAL ).
    DATA(Equipment)                  =  VALUE #( lt_filter_cond[ name   =  'EQUIPMENT'  ]-range OPTIONAL ).
    DATA(MAINTENANCEPLANNERGROUP)    =  VALUE #( lt_filter_cond[ name   =  'MAINTENANCEPLANNERGROUP'  ]-range OPTIONAL ).
    DATA(Maintenanceplan)            =  VALUE #( lt_filter_cond[ name   =  'MAINTENANCEPLAN'  ]-range OPTIONAL ).
*    DATA(MONTH)                      =  VALUE #( lt_filter_cond[ name   =  'MONTH'  ]-range OPTIONAL ).
    DATA(FUNATIONLOCATION)           =  VALUE #( lt_filter_cond[ name   =  'FUNATIONLOCATION'  ]-range OPTIONAL ).
    DATA(MaintenancePlanningPlant)   = VALUE #( lt_filter_cond[ name   =  'MAINTENANCEPLANNINGPLANT'  ]-range OPTIONAL ).

        DATA :Maintenanceplan1(12) TYPE  C.
        DATA :Maintenanceplan2(12) TYPE  C .
        IF Maintenanceplan[] IS NOT INITIAL.
      LOOP AT Maintenanceplan ASSIGNING FIELD-SYMBOL(<ls_range>).
        Maintenanceplan1  = |{ <ls_range>-low  ALPHA = IN }|.
       IF <ls_range>-high IS NOT INITIAL.
      maintenanceplan2 = |{ <ls_range>-high ALPHA = IN }|.
    ELSE.
      maintenanceplan2 = maintenanceplan1.
    ENDIF.
      ENDLOOP.
*      CLEAR : <ls_range> .
    ENDIF.

 DATA: lt_maint TYPE RANGE OF I_MAINTENANCEITEM-MaintenancePlan,
      ls_maint LIKE LINE OF lt_maint.

IF Maintenanceplan[] IS NOT INITIAL.
  LOOP AT Maintenanceplan ASSIGNING FIELD-SYMBOL(<ls_range1>).
    CLEAR ls_maint.
    ls_maint-sign = 'I'.
    ls_maint-option = 'BT'.    " Between
    ls_maint-low  = |{ <ls_range1>-low  ALPHA = IN }|.
    ls_maint-high = COND #( WHEN <ls_range1>-high IS NOT INITIAL
                            THEN |{ <ls_range1>-high ALPHA = IN }|
                            ELSE ls_maint-low ).
    APPEND ls_maint TO lt_maint.
  ENDLOOP.
ENDIF .

     DATA :  lv_month TYPE string .
     data : lv_year TYPE string .

    LOOP AT  YEAR INTO  DATA(WA_YEAR) .

     lv_year = wa_YEAR-low.

     CLear : WA_YEAR .
    ENDLOOP.




    LOOP AT  MONT INTO  DATA(WA_MONTH) .

     lv_month = wa_month-low.

     CLear : WA_MONTH .
    ENDLOOP.


""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
   DATA: lt_maintNENCE       TYPE RANGE OF I_MAINTENANCEITEM-MaintenancePlan,
      lt_workcenter  TYPE RANGE OF I_WorkCenter-WorkCenter,
      lt_funloc      TYPE RANGE OF I_MAINTENANCEITEM-FunctionalLocation,
      lt_equipment   TYPE RANGE OF I_Equipment-Equipment.

"--- MaintenancePlan RANGE ---
IF Maintenanceplan[] IS NOT INITIAL.
  LOOP AT Maintenanceplan ASSIGNING FIELD-SYMBOL(<ls_range2>).
    APPEND VALUE #( sign   = 'I'
                    option = 'BT'
                    low    = <ls_range2>-low
                    high   = COND #( WHEN <ls_range2>-high IS INITIAL THEN <ls_range2>-low ELSE <ls_range>-high ) ) TO lt_maintNENCE.
  ENDLOOP.
ENDIF.

"--- WorkCenter RANGE ---
IF mainworkcenter[] IS NOT INITIAL.
  LOOP AT mainworkcenter INTO DATA(ls_wc).

    APPEND VALUE #( sign = 'I' option = 'EQ' low = ls_wc-low high = ls_wc-high ) TO lt_workcenter.

  ENDLOOP.
ENDIF.

"--- Functional Location RANGE ---
IF funationlocation[] IS NOT INITIAL.
  LOOP AT funationlocation INTO DATA(ls_fun).
    APPEND VALUE #( sign = 'I' option = 'EQ' low = ls_fun-low high = ls_fun-high ) TO lt_funloc.
  ENDLOOP.
ENDIF.

"--- Equipment RANGE ---
IF Equipment[] IS NOT INITIAL.
  LOOP AT Equipment INTO DATA(ls_eq).
    APPEND VALUE #( sign = 'I' option = 'EQ' low = ls_eq-low high = ls_eq-high ) TO lt_equipment.
  ENDLOOP.
ENDIF.

"--- Month and Year ---
DATA :lv_month_c1 TYPE n LENGTH 2.
DATA :lv_year_c1  TYPE n LENGTH 4.

  IF MONT IS NOT INITIAL.
  lv_month_c1 = MONT[ 1 ]-low.
ENDIF.

IF YEAR IS NOT INITIAL.
  lv_year_c1 = YEAR[ 1 ]-low.
ENDIF. "first value of year



""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""


*    DATA:lv_from TYPE dats.
*    DATA:lv_to   TYPE dats.
*
*
*IF lv_month IS NOT INITIAL AND lv_year IS NOT INITIAL.
*  lv_from = |{ lv_year }{ lv_month WIDTH = 2 ALPHA = IN }01|.
*
*
*
*  DATA(lv_next_month) = lv_month + 01.
*  DATA(lv_next_year)  = lv_year.
*
* DATA : lv_next_month1(2) TYPE C  .
*    lv_next_month1 =  lv_next_month  .
*    lv_next_month1 = |{ lv_next_month1 ALPHA = IN }| .
*
*  IF lv_next_month1 > 12.
*    lv_next_month1 = 01.
*    lv_next_year  = lv_year + 1.
*  ENDIF.
*
*  DATA:lv_next_first TYPE dats.
*  lv_next_first = |{ lv_next_year }{ lv_next_month1  }01|.
*
*  lv_to = lv_next_first - 1.
*
*ENDIF.


DATA: lv_from       TYPE dats,
      lv_to         TYPE dats,
      lv_next_first TYPE dats,
      lv_next_month TYPE i,
      lv_next_year  TYPE i,
      lv_month_c    TYPE n LENGTH 2,
      lv_next_month_c TYPE n LENGTH 2.

IF lv_month IS NOT INITIAL AND lv_year IS NOT INITIAL.

  lv_month_c = lv_month.

  lv_from = |{ lv_year }{ lv_month_c }01|.

  lv_next_month = lv_month + 1.
  lv_next_year  = lv_year.

  IF lv_next_month > 12.
    lv_next_month = 1.
    lv_next_year  = lv_year + 1.
  ENDIF.

  lv_next_month_c = lv_next_month.

  lv_next_first = |{ lv_next_year }{ lv_next_month_c }01|.

  lv_to = lv_next_first - 1.

ENDIF.


 SELECT FROM  I_Equipment  AS A
  LEFT  JOIN I_MAINTENANCEITEM  AS  B  ON ( B~Equipment = A~Equipment )
  LEFT  JOIN I_MAINTENANCEPLANSCHEDULE AS C  ON ( C~MaintenancePlan = B~MaintenancePlan )
  LEFT  JOIN I_WorkCenter as d on ( d~WorkCenterInternalID = b~MainWorkCenterInternalID  )
  LEFT  JOIN I_EquipmentText as e on ( e~Equipment = a~Equipment and  e~Language =  'E' )
  FIELDS
  A~Equipment,
  b~FunctionalLocation ,
  b~MaintenancePlanningPlant ,
  b~MaintenancePlannerGroup,
  B~MaintenancePlan ,
  b~MaintenanceItemDescription,
  d~WorkCenter,
  C~MaintenanceCallNextPlannedDate,
  E~EquipmentName
  WHERE d~WorkCenter IN @mainworkcenter
  AND   b~FunctionalLocation IN @funationlocation
  AND   A~Equipment  IN  @equipment
*   AND ( @maintenanceplan1 IS INITIAL OR B~MaintenancePlan BETWEEN @maintenanceplan1 AND @maintenanceplan2 )
  AND   B~MaintenancePlan IN @lt_maint
  and    b~MaintenancePlanningPlant  in  @maintenanceplanningplant
  and     b~MaintenancePlannerGroup in  @maintenanceplannergroup
*  AND   B~MaintenancePlan BETWEEN @Maintenanceplan1 AND  @Maintenanceplan2
  AND   C~MaintenanceCallNextPlannedDate  BETWEEN @lv_from and  @lv_to
  into  TABLE @DATA(it_TAB) .

   data(it_TAB1) = it_TAB[] .
*      SORT  it_TAB1 by MaintenanceCallNextPlannedDate  .
       sort it_TAB1 by  equipment  FunctionalLocation  MaintenancePlannerGroup  WorkCenter MaintenancePlan MaintenancePlanningPlant  .
*     sort it_TAB1 by  MaintenanceCallNextPlannedDate .
       DELETE ADJACENT DUPLICATES FROM it_TAB1 COMPARING   equipment  FunctionalLocation  MaintenancePlannerGroup  WorkCenter MaintenancePlan MaintenancePlanningPlant  .
*     SORT  it_TAB1 by MaintenanceCallNextPlannedDate  .
     SORT it_tab1 BY MaintenanceCallNextPlannedDate  .
    loop at  it_tab1 INTO data(wa_data1) .

      wa_final-equipment = wa_data1-equipment .
     wa_final-equipmentname = wa_data1-EquipmentName .
     wa_final-functionallocation = wa_data1-FunctionalLocation .
*     wa_final-maintenanceplanningplant = wa_data-MaintenancePlanningPlant .
     wa_final-maintenanceplannergroup = wa_data1-MaintenancePlannerGroup .
     wa_final-maintenanceplan = | { wa_data1-MaintenancePlan ALPHA = OUT } | .
     wa_final-maintenanceitemdescription = wa_data1-MaintenanceItemDescription .
     wa_final-maintenanceplanningplant = wa_data1-MaintenancePlanningPlant .
     wa_final-workcenter = wa_data1-WorkCenter .
     wa_final-MONT = lv_month.
     wa_final-YEA = lv_year .
*    LOOP AT  it_tab INTO DATA(WA_DATA) .
*     READ TABLE it_tab INTO DATA(WA_DATA) with key equipment  = wa_data1-Equipment
*                                                   FunctionalLocation  = wa_data1-FunctionalLocation
*                                                   MaintenancePlannerGroup  = wa_data1-MaintenancePlannerGroup
*                                                   WorkCenter               = wa_data1-WorkCenter
*                                                   MaintenancePlan          = wa_data1-MaintenancePlan .
     loop at  it_tab INTO DATA(WA_DATA) WHERE  equipment                = wa_data1-Equipment
                                       and     FunctionalLocation       = wa_data1-FunctionalLocation
                                       and     MaintenancePlannerGroup  = wa_data1-MaintenancePlannerGroup
                                       and     WorkCenter               = wa_data1-WorkCenter
                                       and     MaintenancePlan          = wa_data1-MaintenancePlan
                                       AND     MaintenancePlanningPlant = wa_data1-MaintenancePlanningPlant.

*
*     wa_final-maintenanceplanningplant = wa_data-MaintenancePlanningPlant .

     IF wa_data-MaintenanceCallNextPlannedDate+6(2) = 01 .
       wa_final-date01 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x01 = 'X' .
      ELSEIF  wa_data-MaintenanceCallNextPlannedDate+6(2) = 02 .
       wa_final-date02 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x02 = 'X' .
      ELSEIF  wa_data-MaintenanceCallNextPlannedDate+6(2) = 03 .
       wa_final-date03 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x03 = 'X' .
      ELSEIF  wa_data-MaintenanceCallNextPlannedDate+6(2) = 04 .
       wa_final-date04 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x04 = 'X' .
      ELSEIF  wa_data-MaintenanceCallNextPlannedDate+6(2) = 05 .
       wa_final-date05 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x05 = 'X' .
      ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 06 .
       wa_final-date06 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x06 = 'X' .
      ELSEIF  wa_data-MaintenanceCallNextPlannedDate+6(2) = 07 .
       wa_final-date07 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x07 = 'X' .
      ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 08 .
       wa_final-date08 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x08 = 'X' .
      ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 09 .
       wa_final-date09 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x09 = 'X' .
      ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 10 .
       wa_final-date10 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x10 = 'X' .
      ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 11 .
       wa_final-date11 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x11 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 12 .
       wa_final-date12 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x12 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 13 .
       wa_final-date13 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x13 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 14 .
       wa_final-date14 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x14 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 15 .
       wa_final-date15 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x15 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 16 .
       wa_final-date16 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x16 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 17 .
       wa_final-date17 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x17 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 18 .
       wa_final-date18 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x18 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 19 .
       wa_final-date19 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x19 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 20 .
       wa_final-date20 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x20 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 21 .
       wa_final-date21 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x21 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 22 .
       wa_final-date22 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x22 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 23 .
       wa_final-date23 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x23 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 24 .
       wa_final-date24 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x24 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 25 .
       wa_final-date25 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x25 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 26 .
       wa_final-date26 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x26 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 27 .
       wa_final-date27 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x27 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 28 .
       wa_final-date28 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x28 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 29 .
       wa_final-date29 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x29 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 30 .
       wa_final-date30 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x30 = 'X' .
       ELSEIF wa_data-MaintenanceCallNextPlannedDate+6(2) = 31 .
       wa_final-date31 = wa_data-MaintenanceCallNextPlannedDate .
       wa_final-x31 = 'X' .
       ENDIF.
     CLear : wa_data .
     ENDLOOP.

       APPEND wa_final TO  it_final .
       CLEAR : wa_final , wa_data , wa_data1 .
   ENDLOOP.
  """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
*   SORT it_final BY X01 x02 x03 x04 x05 x06 x07 x08 x09 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 x25 x26 x27 x28 x29 x30 x31 .
   SELECT a~*
              FROM @it_final  AS a
                INTO CORRESPONDING FIELDS OF TABLE  @it_total.



       CLEAR lt_current_output.

LOOP AT it_total INTO DATA(ls_row).
  " यहाँ सिर्फ filtered rows को lt_current_output में डालो
  APPEND ls_row TO lt_current_output.
ENDLOOP.


      IF io_request->is_data_requested( ).
**paging
      DATA(lv_offset) = io_request->get_paging( )->get_offset( ).
      DATA(lv_page_size) = io_request->get_paging( )->get_page_size( ).
      DATA(lv_max_rows) = COND #( WHEN lv_page_size = if_rap_query_paging=>page_size_unlimited
                                  THEN 0 ELSE lv_page_size ).



**sorting
      DATA(sort_elements) = io_request->get_sort_elements( ).
      DATA(lt_sort_criteria) = VALUE string_table( FOR sort_element IN sort_elements
                                                 ( sort_element-element_name && COND #( WHEN sort_element-descending = abap_true THEN ` descending`
                                                                                                                          ELSE ` ascending` ) ) ).
       data  lv_sort_string  TYPE string.
      lv_sort_string  = COND #( WHEN lt_sort_criteria IS INITIAL THEN '                                   '
                                                                       ELSE concat_lines_of( table = lt_sort_criteria sep = `, ` ) ).
**requested elements
      DATA(lt_req_elements) = io_request->get_requested_elements( ).
**aggregate
      DATA(lt_aggr_element) = io_request->get_aggregation( )->get_aggregated_elements( ).

      IF lt_aggr_element IS NOT INITIAL.
        LOOP AT lt_aggr_element ASSIGNING FIELD-SYMBOL(<fs_aggr_element>).
          DELETE lt_req_elements WHERE table_line = <fs_aggr_element>-result_element.
          DATA(lv_aggregation) = |{ <fs_aggr_element>-aggregation_method }( { <fs_aggr_element>-input_element } ) as { <fs_aggr_element>-result_element }|.
          APPEND lv_aggregation TO lt_req_elements.
        ENDLOOP.
      ENDIF.
      DATA(lv_req_elements)  = concat_lines_of( table = lt_req_elements sep = `, ` ).
****grouping
      DATA(lt_grouped_element) = io_request->get_aggregation( )->get_grouped_elements( ).
      DATA(lv_grouping) = concat_lines_of(  table = lt_grouped_element sep = `, ` ).

*      DATA(lt_paged_output) = VALUE string_table( FOR wa IN lt_current_output
*                                  FROM lv_offset + 1
*                                  TO lv_offset + lv_max_rows  ) .



*   lt_current_output = VALUE #(
*  FOR wa IN it_total
*  WHERE ( mont IN MONT
*          AND yea IN YEAR
*          AND maintenanceplan IN lt_maintNENCE
*          AND workcenter IN mainworkcenter
*          AND functionalLocation IN FUNATIONLOCATION
*          AND equipment IN Equipment
*          AND maintenanceplannergroup IN MAINTENANCEPLANNERGROUP
*          AND maintenanceplanningplant IN MaintenancePlanningPlant )
*  ( WA )
*).



*       IF lv_sort_string IS INITIAL .

*
*     IF lt_clause IS INITIAL.
*  SELECT (lv_req_elements)
*    FROM @it_total AS a
*    INTO CORRESPONDING FIELDS OF TABLE @lt_current_output
*    UP TO @lv_max_rows ROWS.
*ELSE.
*  SELECT (lv_req_elements)
*    FROM @it_total AS a
*    WHERE (lt_clause)
*    INTO CORRESPONDING FIELDS OF TABLE @lt_current_output
*    UP TO @lv_max_rows ROWS.
*ENDIF.
*   loop  at  lt_clause INTO DATA()
*  loop at  it_total INTO DATA(ls_row)
*                                WHERE mont  = lt_clause
*  SELECT (lv_req_elements) FROM    @it_total AS a
*                          WHERE (lt_clause)
**                          GROUP BY (lv_grouping)
**                                       ORDER BY (lv_sort_string)
*                               INTO CORRESPONDING FIELDS OF TABLE @lt_current_output
**                                        OFFSET @lv_offset
*                               UP TO @lv_max_rows ROWS.

*      ELSE.



*  SELECT (lv_req_elements) FROM    @it_total AS a
*                            WHERE (lt_clause)
**                                            GROUP BY (lv_grouping)
**                                           ORDER BY (lv_sort_string)
*                              INTO CORRESPONDING FIELDS OF TABLE @lt_current_output
**                                            OFFSET @lv_offset
*                              UP TO @lv_max_rows ROWS.



*    ENDIF .
    ENDIF .

    TRY .
      io_response->set_total_number_of_records( lines( lt_current_output ) ).
        io_response->set_data( lt_current_output ).

      CATCH cx_root INTO DATA(lv_exception).
        DATA(lv_exception_message) = cl_message_helper=>get_latest_t100_exception( lv_exception )->if_message~get_longtext( ).
    ENDTRY.






    ENDMETHOD.
ENDCLASS.
