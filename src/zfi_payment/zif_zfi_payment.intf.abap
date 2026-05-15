*"* ZFI — Payment (BUS1009) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zfi_payment PUBLIC.

  "! Wraps BAPI_ACC_PAYMENT_POST.
  "! No introspection JSON yet — stub signature.
  METHODS acc_payment_post RAISING zcx_zfi_error.

  "! Wraps BAPI_ACC_INVOICE_RECEIPT_POST.
  METHODS acc_invoice_receipt_post
    IMPORTING
      !customercpd TYPE BAPIACPA00 OPTIONAL
      !documentheader TYPE BAPIACHE03
    EXPORTING
      !obj_key TYPE BAPIACHE03-OBJ_KEY
      !obj_sys TYPE BAPIACHE03-OBJ_SYS
      !obj_type TYPE BAPIACHE03-OBJ_TYPE
    CHANGING
      !accountgl TYPE zif_zfi_types=>tt_bapiacgl03
      !accountpayable TYPE zif_zfi_types=>tt_bapiacap03
      !accounttax TYPE zif_zfi_types=>tt_bapiactx01
      !criteria TYPE zif_zfi_types=>tt_bapiackecr
      !currencyamount TYPE zif_zfi_types=>tt_bapiaccr01
      !extension1 TYPE zif_zfi_types=>tt_bapiextc
      !purchaseamount TYPE zif_zfi_types=>tt_bapiaccrpo
      !purchaseorder TYPE zif_zfi_types=>tt_bapiacpo00
      !return TYPE zif_zfi_types=>tt_bapiret2
      !valuefield TYPE zif_zfi_types=>tt_bapiackeva
    RAISING zcx_zfi_error.

  "! Wraps BAPI_PAYMENTREQUEST_POST.
  METHODS paymentrequest_post
    IMPORTING
      !requestid TYPE BAPI2021_KEYNO-REQUESTID
      !testrun TYPE BAPI2021_HELP-TESTRUN OPTIONAL
    EXPORTING
      !return TYPE BAPIRET2
    RAISING zcx_zfi_error.

ENDINTERFACE.
