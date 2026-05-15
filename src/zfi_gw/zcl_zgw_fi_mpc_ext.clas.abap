*"* ZFI — OData V2 Model Provider (extension). Generated (phase 2).
*"* EntityTypes <- read FMs, FunctionImports <- write FMs.
CLASS zcl_zgw_fi_mpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_model CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS define REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_fi_mpc_ext IMPLEMENTATION.
  METHOD define.
    DATA lo_entity TYPE REF TO /iwbep/if_mgw_odata_entity_typ.
    DATA lo_prop   TYPE REF TO /iwbep/if_mgw_odata_property.
    DATA lo_action TYPE REF TO /iwbep/if_mgw_odata_action.

    " --- EntityType ArOpenItem ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'ArOpenItem' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Type' iv_abap_fieldname = 'TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Code' iv_abap_fieldname = 'CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Message' iv_abap_fieldname = 'MESSAGE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogNo' iv_abap_fieldname = 'LOG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogMsgNo' iv_abap_fieldname = 'LOG_MSG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV1' iv_abap_fieldname = 'MESSAGE_V1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV2' iv_abap_fieldname = 'MESSAGE_V2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV3' iv_abap_fieldname = 'MESSAGE_V3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV4' iv_abap_fieldname = 'MESSAGE_V4' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'ArOpenItemSet' iv_entity_type_name = 'ArOpenItem' ).

    " --- EntityType ApOpenItem ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'ApOpenItem' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Type' iv_abap_fieldname = 'TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Code' iv_abap_fieldname = 'CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Message' iv_abap_fieldname = 'MESSAGE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogNo' iv_abap_fieldname = 'LOG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogMsgNo' iv_abap_fieldname = 'LOG_MSG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV1' iv_abap_fieldname = 'MESSAGE_V1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV2' iv_abap_fieldname = 'MESSAGE_V2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV3' iv_abap_fieldname = 'MESSAGE_V3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV4' iv_abap_fieldname = 'MESSAGE_V4' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'ApOpenItemSet' iv_entity_type_name = 'ApOpenItem' ).

    " --- EntityType ArBalance ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'ArBalance' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Type' iv_abap_fieldname = 'TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Code' iv_abap_fieldname = 'CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Message' iv_abap_fieldname = 'MESSAGE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogNo' iv_abap_fieldname = 'LOG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogMsgNo' iv_abap_fieldname = 'LOG_MSG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV1' iv_abap_fieldname = 'MESSAGE_V1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV2' iv_abap_fieldname = 'MESSAGE_V2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV3' iv_abap_fieldname = 'MESSAGE_V3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV4' iv_abap_fieldname = 'MESSAGE_V4' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'ArBalanceSet' iv_entity_type_name = 'ArBalance' ).

    " --- EntityType ApBalance ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'ApBalance' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Type' iv_abap_fieldname = 'TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Code' iv_abap_fieldname = 'CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Message' iv_abap_fieldname = 'MESSAGE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogNo' iv_abap_fieldname = 'LOG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogMsgNo' iv_abap_fieldname = 'LOG_MSG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV1' iv_abap_fieldname = 'MESSAGE_V1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV2' iv_abap_fieldname = 'MESSAGE_V2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV3' iv_abap_fieldname = 'MESSAGE_V3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV4' iv_abap_fieldname = 'MESSAGE_V4' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'ApBalanceSet' iv_entity_type_name = 'ApBalance' ).

    " --- EntityType GlBalance ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'GlBalance' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CompCode' iv_abap_fieldname = 'COMP_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'GlAccount' iv_abap_fieldname = 'GL_ACCOUNT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'FiscYear' iv_abap_fieldname = 'FISC_YEAR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Balance' iv_abap_fieldname = 'BALANCE' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Currency' iv_abap_fieldname = 'CURRENCY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CurrencyIso' iv_abap_fieldname = 'CURRENCY_ISO' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'GlBalanceSet' iv_entity_type_name = 'GlBalance' ).

    " --- EntityType GlPeriodBalance ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'GlPeriodBalance' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CompCode' iv_abap_fieldname = 'COMP_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'GlAccount' iv_abap_fieldname = 'GL_ACCOUNT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'FiscYear' iv_abap_fieldname = 'FISC_YEAR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'FisPeriod' iv_abap_fieldname = 'FIS_PERIOD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DebitsPer' iv_abap_fieldname = 'DEBITS_PER' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CreditPer' iv_abap_fieldname = 'CREDIT_PER' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PerSales' iv_abap_fieldname = 'PER_SALES' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Balance' iv_abap_fieldname = 'BALANCE' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Currency' iv_abap_fieldname = 'CURRENCY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CurrencyIso' iv_abap_fieldname = 'CURRENCY_ISO' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'GlPeriodBalanceSet' iv_entity_type_name = 'GlPeriodBalance' ).

    " --- EntityType GlAccount ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'GlAccount' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CompCode' iv_abap_fieldname = 'COMP_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'GlAccount' iv_abap_fieldname = 'GL_ACCOUNT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ShortText' iv_abap_fieldname = 'SHORT_TEXT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LongText' iv_abap_fieldname = 'LONG_TEXT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ChrtAccts' iv_abap_fieldname = 'CHRT_ACCTS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'BsAccount' iv_abap_fieldname = 'BS_ACCOUNT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PlAccount' iv_abap_fieldname = 'PL_ACCOUNT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AcctCurr' iv_abap_fieldname = 'ACCT_CURR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AcctCurrIso' iv_abap_fieldname = 'ACCT_CURR_ISO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TaxCode' iv_abap_fieldname = 'TAX_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'NoTaxRequired' iv_abap_fieldname = 'NO_TAX_REQUIRED' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'GlAccountSet' iv_entity_type_name = 'GlAccount' ).

    " --- EntityType Vendor ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'Vendor' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Vendor' iv_abap_fieldname = 'VENDOR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CompCode' iv_abap_fieldname = 'COMP_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Clerk' iv_abap_fieldname = 'CLERK' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'HdOffice' iv_abap_fieldname = 'HD_OFFICE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'AltPayee' iv_abap_fieldname = 'ALT_PAYEE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CuvdClear' iv_abap_fieldname = 'CUVD_CLEAR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Pmnttrms' iv_abap_fieldname = 'PMNTTRMS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ActAtVen' iv_abap_fieldname = 'ACT_AT_VEN' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'VendUser' iv_abap_fieldname = 'VEND_USER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Internet' iv_abap_fieldname = 'INTERNET' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Fax' iv_abap_fieldname = 'FAX' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PaymentMethods' iv_abap_fieldname = 'PAYMENT_METHODS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Tel' iv_abap_fieldname = 'TEL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PurpCmplFlag' iv_abap_fieldname = 'PURP_CMPL_FLAG' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'VendorSet' iv_entity_type_name = 'Vendor' ).

    " --- FunctionImport AccDocumentPost (BAPI_ACC_DOCUMENT_POST) ---
    lo_action = model->create_action( iv_action_name = 'AccDocumentPost' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Contractheader' iv_abap_fieldname = 'CONTRACTHEADER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Customercpd' iv_abap_fieldname = 'CUSTOMERCPD' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentheader' iv_abap_fieldname = 'DOCUMENTHEADER' )->set_type_edm_string( ).

    " --- FunctionImport AccDocumentCheck (BAPI_ACC_DOCUMENT_CHECK) ---
    lo_action = model->create_action( iv_action_name = 'AccDocumentCheck' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Contractheader' iv_abap_fieldname = 'CONTRACTHEADER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Customercpd' iv_abap_fieldname = 'CUSTOMERCPD' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentheader' iv_abap_fieldname = 'DOCUMENTHEADER' )->set_type_edm_string( ).

    " --- FunctionImport AccDocumentRevCheck (BAPI_ACC_DOCUMENT_REV_CHECK) ---
    lo_action = model->create_action( iv_action_name = 'AccDocumentRevCheck' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'BusAct' iv_abap_fieldname = 'BUS_ACT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Reversal' iv_abap_fieldname = 'REVERSAL' )->set_type_edm_string( ).

    " --- FunctionImport AccDocumentReverse (BAPI_ACC_DOCUMENT_REVERSE) ---
    lo_action = model->create_action( iv_action_name = 'AccDocumentReverse' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

    " --- FunctionImport GlPostingCheck (BAPI_ACC_GL_POSTING_CHECK) ---
    lo_action = model->create_action( iv_action_name = 'GlPostingCheck' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentheader' iv_abap_fieldname = 'DOCUMENTHEADER' )->set_type_edm_string( ).

    " --- FunctionImport GlPostingPost (BAPI_ACC_GL_POSTING_POST) ---
    lo_action = model->create_action( iv_action_name = 'GlPostingPost' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentheader' iv_abap_fieldname = 'DOCUMENTHEADER' )->set_type_edm_string( ).

    " --- FunctionImport GlAccCreate (BAPI_GL_ACC_CREATE) ---
    lo_action = model->create_action( iv_action_name = 'GlAccCreate' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

    " --- FunctionImport GlAccChange (BAPI_GL_ACC_CHANGE) ---
    lo_action = model->create_action( iv_action_name = 'GlAccChange' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

    " --- FunctionImport VendorCreate (BAPI_VENDOR_CREATE) ---
    lo_action = model->create_action( iv_action_name = 'VendorCreate' ).
    lo_action->set_http_method( 'POST' ).

    " --- FunctionImport VendorChange (BAPI_VENDOR_CHANGE) ---
    lo_action = model->create_action( iv_action_name = 'VendorChange' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

    " --- FunctionImport PaymentPost (BAPI_ACC_PAYMENT_POST) ---
    lo_action = model->create_action( iv_action_name = 'PaymentPost' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

    " --- FunctionImport InvoiceReceiptPost (BAPI_ACC_INVOICE_RECEIPT_POST) ---
    lo_action = model->create_action( iv_action_name = 'InvoiceReceiptPost' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Customercpd' iv_abap_fieldname = 'CUSTOMERCPD' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Documentheader' iv_abap_fieldname = 'DOCUMENTHEADER' )->set_type_edm_string( ).

    " --- FunctionImport PaymentRequestPost (BAPI_PAYMENTREQUEST_POST) ---
    lo_action = model->create_action( iv_action_name = 'PaymentRequestPost' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Requestid' iv_abap_fieldname = 'REQUESTID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Testrun' iv_abap_fieldname = 'TESTRUN' )->set_type_edm_string( ).

  ENDMETHOD.
ENDCLASS.
