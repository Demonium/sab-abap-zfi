*"* ZFI — Payment (BUS1009) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zfi_payment constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zfi_payment_exit PUBLIC.

  METHODS before_acc_payment_post.
  METHODS after_acc_payment_post.

  METHODS before_acc_invoice_receipt_post
    CHANGING
      !customercpd TYPE BAPIACPA00
      !documentheader TYPE BAPIACHE03
      !obj_key TYPE BAPIACHE03-OBJ_KEY
      !obj_sys TYPE BAPIACHE03-OBJ_SYS
      !obj_type TYPE BAPIACHE03-OBJ_TYPE
      !accountgl TYPE zif_zfi_types=>tt_bapiacgl03
      !accountpayable TYPE zif_zfi_types=>tt_bapiacap03
      !accounttax TYPE zif_zfi_types=>tt_bapiactx01
      !criteria TYPE zif_zfi_types=>tt_bapiackecr
      !currencyamount TYPE zif_zfi_types=>tt_bapiaccr01
      !extension1 TYPE zif_zfi_types=>tt_bapiextc
      !purchaseamount TYPE zif_zfi_types=>tt_bapiaccrpo
      !purchaseorder TYPE zif_zfi_types=>tt_bapiacpo00
      !return TYPE zif_zfi_types=>tt_bapiret2
      !valuefield TYPE zif_zfi_types=>tt_bapiackeva.
  METHODS after_acc_invoice_receipt_post
    CHANGING
      !customercpd TYPE BAPIACPA00
      !documentheader TYPE BAPIACHE03
      !obj_key TYPE BAPIACHE03-OBJ_KEY
      !obj_sys TYPE BAPIACHE03-OBJ_SYS
      !obj_type TYPE BAPIACHE03-OBJ_TYPE
      !accountgl TYPE zif_zfi_types=>tt_bapiacgl03
      !accountpayable TYPE zif_zfi_types=>tt_bapiacap03
      !accounttax TYPE zif_zfi_types=>tt_bapiactx01
      !criteria TYPE zif_zfi_types=>tt_bapiackecr
      !currencyamount TYPE zif_zfi_types=>tt_bapiaccr01
      !extension1 TYPE zif_zfi_types=>tt_bapiextc
      !purchaseamount TYPE zif_zfi_types=>tt_bapiaccrpo
      !purchaseorder TYPE zif_zfi_types=>tt_bapiacpo00
      !return TYPE zif_zfi_types=>tt_bapiret2
      !valuefield TYPE zif_zfi_types=>tt_bapiackeva.

  METHODS before_paymentrequest_post
    CHANGING
      !requestid TYPE BAPI2021_KEYNO-REQUESTID
      !testrun TYPE BAPI2021_HELP-TESTRUN
      !return TYPE BAPIRET2.
  METHODS after_paymentrequest_post
    CHANGING
      !requestid TYPE BAPI2021_KEYNO-REQUESTID
      !testrun TYPE BAPI2021_HELP-TESTRUN
      !return TYPE BAPIRET2.

ENDINTERFACE.
