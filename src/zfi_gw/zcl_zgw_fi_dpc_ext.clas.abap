*"* ZFI — OData V2 Data Provider (extension). Generated (phase 2).
*"* Generic dispatch: GET_ENTITYSET over read entities, EXECUTE_ACTION
*"* over write actions. Each branch instantiates the assistance class
*"* (adapter zcl_zfi_<area>) and calls its port method.
CLASS zcl_zgw_fi_dpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_data CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~get_entityset  REDEFINITION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~execute_action REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_fi_dpc_ext IMPLEMENTATION.

  METHOD /iwbep/if_mgw_appl_srv_runtime~get_entityset.
    DATA lo_gl TYPE REF TO zcl_zfi_gl.
    DATA lo_openitems TYPE REF TO zcl_zfi_openitems.
    DATA lo_vendor TYPE REF TO zcl_zfi_vendor.
    CASE iv_entity_set_name.
      WHEN 'ArOpenItemSet'.
        CREATE OBJECT lo_openitems.
        " assistance class: zcl_zfi_openitems ; read FM: BAPI_AR_ACC_GETOPENITEMS
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_openitems->zif_zfi_openitems~ar_acc_getopenitems( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'ApOpenItemSet'.
        CREATE OBJECT lo_openitems.
        " assistance class: zcl_zfi_openitems ; read FM: BAPI_AP_ACC_GETOPENITEMS
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_openitems->zif_zfi_openitems~ap_acc_getopenitems( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'ArBalanceSet'.
        CREATE OBJECT lo_openitems.
        " assistance class: zcl_zfi_openitems ; read FM: BAPI_AR_ACC_GETKEYDATEBALANCE
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_openitems->zif_zfi_openitems~ar_acc_getkeydatebalance( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'ApBalanceSet'.
        CREATE OBJECT lo_openitems.
        " assistance class: zcl_zfi_openitems ; read FM: BAPI_AP_ACC_GETKEYDATEBALANCE
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_openitems->zif_zfi_openitems~ap_acc_getkeydatebalance( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'GlBalanceSet'.
        CREATE OBJECT lo_openitems.
        " assistance class: zcl_zfi_openitems ; read FM: BAPI_GL_GETGLACCBALANCE
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_openitems->zif_zfi_openitems~gl_getglaccbalance( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'GlPeriodBalanceSet'.
        CREATE OBJECT lo_openitems.
        " assistance class: zcl_zfi_openitems ; read FM: BAPI_GL_GETGLACCPERIODBALANCES
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_openitems->zif_zfi_openitems~gl_getglaccperiodbalances( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'GlAccountSet'.
        CREATE OBJECT lo_gl.
        " assistance class: zcl_zfi_gl ; read FM: BAPI_GL_ACC_GETDETAIL
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_gl->zif_zfi_gl~gl_acc_getdetail( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'VendorSet'.
        CREATE OBJECT lo_vendor.
        " assistance class: zcl_zfi_vendor ; read FM: BAPI_VENDOR_GETDETAIL
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_vendor->zif_zfi_vendor~vendor_getdetail( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
    ENDCASE.
  ENDMETHOD.

  METHOD /iwbep/if_mgw_appl_srv_runtime~execute_action.
    DATA lo_accdoc TYPE REF TO zcl_zfi_accdoc.
    DATA lo_gl TYPE REF TO zcl_zfi_gl.
    DATA lo_payment TYPE REF TO zcl_zfi_payment.
    DATA lo_vendor TYPE REF TO zcl_zfi_vendor.
    CASE iv_action_name.
      WHEN 'AccDocumentPost'.
        CREATE OBJECT lo_accdoc.
        " assistance class: zcl_zfi_accdoc ; write FM: BAPI_ACC_DOCUMENT_POST
        " TODO bind it_parameter -> adapter params
        " lo_accdoc->zif_zfi_accdoc~acc_document_post( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'AccDocumentCheck'.
        CREATE OBJECT lo_accdoc.
        " assistance class: zcl_zfi_accdoc ; write FM: BAPI_ACC_DOCUMENT_CHECK
        " TODO bind it_parameter -> adapter params
        " lo_accdoc->zif_zfi_accdoc~acc_document_check( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'AccDocumentRevCheck'.
        CREATE OBJECT lo_accdoc.
        " assistance class: zcl_zfi_accdoc ; write FM: BAPI_ACC_DOCUMENT_REV_CHECK
        " TODO bind it_parameter -> adapter params
        " lo_accdoc->zif_zfi_accdoc~acc_document_rev_check( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'AccDocumentReverse'.
        CREATE OBJECT lo_accdoc.
        " assistance class: zcl_zfi_accdoc ; write FM: BAPI_ACC_DOCUMENT_REVERSE
        " TODO bind it_parameter -> adapter params
        " lo_accdoc->zif_zfi_accdoc~acc_document_reverse( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'GlPostingCheck'.
        CREATE OBJECT lo_accdoc.
        " assistance class: zcl_zfi_accdoc ; write FM: BAPI_ACC_GL_POSTING_CHECK
        " TODO bind it_parameter -> adapter params
        " lo_accdoc->zif_zfi_accdoc~acc_gl_posting_check( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'GlPostingPost'.
        CREATE OBJECT lo_accdoc.
        " assistance class: zcl_zfi_accdoc ; write FM: BAPI_ACC_GL_POSTING_POST
        " TODO bind it_parameter -> adapter params
        " lo_accdoc->zif_zfi_accdoc~acc_gl_posting_post( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'GlAccCreate'.
        CREATE OBJECT lo_gl.
        " assistance class: zcl_zfi_gl ; write FM: BAPI_GL_ACC_CREATE
        " TODO bind it_parameter -> adapter params
        " lo_gl->zif_zfi_gl~gl_acc_create( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'GlAccChange'.
        CREATE OBJECT lo_gl.
        " assistance class: zcl_zfi_gl ; write FM: BAPI_GL_ACC_CHANGE
        " TODO bind it_parameter -> adapter params
        " lo_gl->zif_zfi_gl~gl_acc_change( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'VendorCreate'.
        CREATE OBJECT lo_vendor.
        " assistance class: zcl_zfi_vendor ; write FM: BAPI_VENDOR_CREATE
        " TODO bind it_parameter -> adapter params
        " lo_vendor->zif_zfi_vendor~vendor_create( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'VendorChange'.
        CREATE OBJECT lo_vendor.
        " assistance class: zcl_zfi_vendor ; write FM: BAPI_VENDOR_CHANGE
        " TODO bind it_parameter -> adapter params
        " lo_vendor->zif_zfi_vendor~vendor_change( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'PaymentPost'.
        CREATE OBJECT lo_payment.
        " assistance class: zcl_zfi_payment ; write FM: BAPI_ACC_PAYMENT_POST
        " TODO bind it_parameter -> adapter params
        " lo_payment->zif_zfi_payment~acc_payment_post( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'InvoiceReceiptPost'.
        CREATE OBJECT lo_payment.
        " assistance class: zcl_zfi_payment ; write FM: BAPI_ACC_INVOICE_RECEIPT_POST
        " TODO bind it_parameter -> adapter params
        " lo_payment->zif_zfi_payment~acc_invoice_receipt_post( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'PaymentRequestPost'.
        CREATE OBJECT lo_payment.
        " assistance class: zcl_zfi_payment ; write FM: BAPI_PAYMENTREQUEST_POST
        " TODO bind it_parameter -> adapter params
        " lo_payment->zif_zfi_payment~paymentrequest_post( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
    ENDCASE.
  ENDMETHOD.

ENDCLASS.
