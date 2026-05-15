*"* ZFI — Accounting Document (BKPF) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zfi_accdoc PUBLIC.

  "! Wraps BAPI_ACC_DOCUMENT_POST.
  METHODS acc_document_post
    IMPORTING
      !contractheader TYPE BAPIACCAHD OPTIONAL
      !customercpd TYPE BAPIACPA09 OPTIONAL
      !documentheader TYPE BAPIACHE09
    EXPORTING
      !obj_key TYPE BAPIACHE09-OBJ_KEY
      !obj_sys TYPE BAPIACHE09-OBJ_SYS
      !obj_type TYPE BAPIACHE09-OBJ_TYPE
    CHANGING
      !accountgl TYPE zif_zfi_types=>tt_bapiacgl09
      !accountpayable TYPE zif_zfi_types=>tt_bapiacap09
      !accountreceivable TYPE zif_zfi_types=>tt_bapiacar09
      !accounttax TYPE zif_zfi_types=>tt_bapiactx09
      !accountwt TYPE zif_zfi_types=>tt_bapiacwt09
      !contractitem TYPE zif_zfi_types=>tt_bapiaccait
      !criteria TYPE zif_zfi_types=>tt_bapiackec9
      !currencyamount TYPE zif_zfi_types=>tt_bapiaccr09
      !extension1 TYPE zif_zfi_types=>tt_bapiacextc
      !extension2 TYPE zif_zfi_types=>tt_bapiparex
      !paymentcard TYPE zif_zfi_types=>tt_bapiacpc09
      !realestate TYPE zif_zfi_types=>tt_bapiacre09
      !return TYPE zif_zfi_types=>tt_bapiret2
      !valuefield TYPE zif_zfi_types=>tt_bapiackev9
    RAISING zcx_zfi_error.

  "! Wraps BAPI_ACC_DOCUMENT_CHECK.
  METHODS acc_document_check
    IMPORTING
      !contractheader TYPE BAPIACCAHD OPTIONAL
      !customercpd TYPE BAPIACPA09 OPTIONAL
      !documentheader TYPE BAPIACHE09
    CHANGING
      !accountgl TYPE zif_zfi_types=>tt_bapiacgl09
      !accountpayable TYPE zif_zfi_types=>tt_bapiacap09
      !accountreceivable TYPE zif_zfi_types=>tt_bapiacar09
      !accounttax TYPE zif_zfi_types=>tt_bapiactx09
      !accountwt TYPE zif_zfi_types=>tt_bapiacwt09
      !contractitem TYPE zif_zfi_types=>tt_bapiaccait
      !criteria TYPE zif_zfi_types=>tt_bapiackec9
      !currencyamount TYPE zif_zfi_types=>tt_bapiaccr09
      !extension1 TYPE zif_zfi_types=>tt_bapiacextc
      !extension2 TYPE zif_zfi_types=>tt_bapiparex
      !paymentcard TYPE zif_zfi_types=>tt_bapiacpc09
      !realestate TYPE zif_zfi_types=>tt_bapiacre09
      !return TYPE zif_zfi_types=>tt_bapiret2
      !valuefield TYPE zif_zfi_types=>tt_bapiackev9
    RAISING zcx_zfi_error.

  "! Wraps BAPI_ACC_DOCUMENT_REV_CHECK.
  METHODS acc_document_rev_check
    IMPORTING
      !bus_act TYPE BAPIACHE09-BUS_ACT
      !reversal TYPE BAPIACREV
    CHANGING
      !return TYPE zif_zfi_types=>tt_bapiret2
    RAISING zcx_zfi_error.

  "! Wraps BAPI_ACC_DOCUMENT_REVERSE.
  "! No introspection JSON yet — stub signature.
  METHODS acc_document_reverse RAISING zcx_zfi_error.

  "! Wraps BAPI_ACC_GL_POSTING_CHECK.
  METHODS acc_gl_posting_check
    IMPORTING
      !documentheader TYPE BAPIACHE08 OPTIONAL
    CHANGING
      !accountgl TYPE zif_zfi_types=>tt_bapiacgl08
      !currencyamount TYPE zif_zfi_types=>tt_bapiaccr08
      !extension1 TYPE zif_zfi_types=>tt_bapiextc
      !return TYPE zif_zfi_types=>tt_bapiret2
    RAISING zcx_zfi_error.

  "! Wraps BAPI_ACC_GL_POSTING_POST.
  METHODS acc_gl_posting_post
    IMPORTING
      !documentheader TYPE BAPIACHE08
    EXPORTING
      !obj_key TYPE BAPIACHE02-OBJ_KEY
      !obj_sys TYPE BAPIACHE02-OBJ_SYS
      !obj_type TYPE BAPIACHE02-OBJ_TYPE
    CHANGING
      !accountgl TYPE zif_zfi_types=>tt_bapiacgl08
      !currencyamount TYPE zif_zfi_types=>tt_bapiaccr08
      !extension1 TYPE zif_zfi_types=>tt_bapiextc
      !return TYPE zif_zfi_types=>tt_bapiret2
    RAISING zcx_zfi_error.

ENDINTERFACE.
