class ZCO_CINV_INVOICINGDOCUMENT definition
  public
  inheriting from CL_PROXY_CLIENT
  create public .

public section.

  methods CONSTRUCTOR
    importing
      !DESTINATION type ref to IF_PROXY_DESTINATION optional
      !LOGICAL_PORT_NAME type PRX_LOGICAL_PORT_NAME optional
    preferred parameter LOGICAL_PORT_NAME
    raising
      CX_AI_SYSTEM_FAULT .
  methods PDF_GET
    importing
      !INPUT type ZPDF_GET
    exporting
      !OUTPUT type ZPDF_GETRESPONSE
    raising
      CX_AI_SYSTEM_FAULT .
protected section.
private section.
ENDCLASS.



CLASS ZCO_CINV_INVOICINGDOCUMENT IMPLEMENTATION.


  method CONSTRUCTOR.

  super->constructor(
    class_name          = 'ZCO_CINV_INVOICINGDOCUMENT'
    logical_port_name   = logical_port_name
    destination         = destination
  ).

  endmethod.


  method PDF_GET.

  data(lt_parmbind) = value abap_parmbind_tab(
    ( name = 'INPUT' kind = '0' value = ref #( INPUT ) )
    ( name = 'OUTPUT' kind = '1' value = ref #( OUTPUT ) )
  ).
  if_proxy_client~execute(
    exporting
      method_name = 'PDF_GET'
    changing
      parmbind_tab = lt_parmbind
  ).

  endmethod.
ENDCLASS.
