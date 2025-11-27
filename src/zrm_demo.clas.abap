CLASS zrm_demo DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zrm_demo IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  data : zrm type ZRM_FLIGHT_ENTITY-CarrierId.

  data : zrc type zpdf_get.

  data(obj) = new zco_cinv_invoicingdocument( ).

  obj->pdf_get(
    EXPORTING
      input  = zrc
*    IMPORTING
*      output =
  ).
*  CATCH cx_ai_system_fault.


  ENDMETHOD.
ENDCLASS.
