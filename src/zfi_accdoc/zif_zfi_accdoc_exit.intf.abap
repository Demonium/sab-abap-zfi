*"* ZFI — Accounting Document (BKPF) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zfi_accdoc constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zfi_accdoc_exit PUBLIC.

  METHODS before_acc_document_post
    CHANGING
      !contractheader TYPE BAPIACCAHD
      !customercpd TYPE BAPIACPA09
      !documentheader TYPE BAPIACHE09
      !obj_key TYPE BAPIACHE09-OBJ_KEY
      !obj_sys TYPE BAPIACHE09-OBJ_SYS
      !obj_type TYPE BAPIACHE09-OBJ_TYPE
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
      !valuefield TYPE zif_zfi_types=>tt_bapiackev9.
  METHODS after_acc_document_post
    CHANGING
      !contractheader TYPE BAPIACCAHD
      !customercpd TYPE BAPIACPA09
      !documentheader TYPE BAPIACHE09
      !obj_key TYPE BAPIACHE09-OBJ_KEY
      !obj_sys TYPE BAPIACHE09-OBJ_SYS
      !obj_type TYPE BAPIACHE09-OBJ_TYPE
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
      !valuefield TYPE zif_zfi_types=>tt_bapiackev9.

  METHODS before_acc_document_check
    CHANGING
      !contractheader TYPE BAPIACCAHD
      !customercpd TYPE BAPIACPA09
      !documentheader TYPE BAPIACHE09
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
      !valuefield TYPE zif_zfi_types=>tt_bapiackev9.
  METHODS after_acc_document_check
    CHANGING
      !contractheader TYPE BAPIACCAHD
      !customercpd TYPE BAPIACPA09
      !documentheader TYPE BAPIACHE09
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
      !valuefield TYPE zif_zfi_types=>tt_bapiackev9.

  METHODS before_acc_document_rev_check
    CHANGING
      !bus_act TYPE BAPIACHE09-BUS_ACT
      !reversal TYPE BAPIACREV
      !return TYPE zif_zfi_types=>tt_bapiret2.
  METHODS after_acc_document_rev_check
    CHANGING
      !bus_act TYPE BAPIACHE09-BUS_ACT
      !reversal TYPE BAPIACREV
      !return TYPE zif_zfi_types=>tt_bapiret2.

  METHODS before_acc_document_reverse.
  METHODS after_acc_document_reverse.

  METHODS before_acc_gl_posting_check
    CHANGING
      !documentheader TYPE BAPIACHE08
      !accountgl TYPE zif_zfi_types=>tt_bapiacgl08
      !currencyamount TYPE zif_zfi_types=>tt_bapiaccr08
      !extension1 TYPE zif_zfi_types=>tt_bapiextc
      !return TYPE zif_zfi_types=>tt_bapiret2.
  METHODS after_acc_gl_posting_check
    CHANGING
      !documentheader TYPE BAPIACHE08
      !accountgl TYPE zif_zfi_types=>tt_bapiacgl08
      !currencyamount TYPE zif_zfi_types=>tt_bapiaccr08
      !extension1 TYPE zif_zfi_types=>tt_bapiextc
      !return TYPE zif_zfi_types=>tt_bapiret2.

  METHODS before_acc_gl_posting_post
    CHANGING
      !documentheader TYPE BAPIACHE08
      !obj_key TYPE BAPIACHE02-OBJ_KEY
      !obj_sys TYPE BAPIACHE02-OBJ_SYS
      !obj_type TYPE BAPIACHE02-OBJ_TYPE
      !accountgl TYPE zif_zfi_types=>tt_bapiacgl08
      !currencyamount TYPE zif_zfi_types=>tt_bapiaccr08
      !extension1 TYPE zif_zfi_types=>tt_bapiextc
      !return TYPE zif_zfi_types=>tt_bapiret2.
  METHODS after_acc_gl_posting_post
    CHANGING
      !documentheader TYPE BAPIACHE08
      !obj_key TYPE BAPIACHE02-OBJ_KEY
      !obj_sys TYPE BAPIACHE02-OBJ_SYS
      !obj_type TYPE BAPIACHE02-OBJ_TYPE
      !accountgl TYPE zif_zfi_types=>tt_bapiacgl08
      !currencyamount TYPE zif_zfi_types=>tt_bapiaccr08
      !extension1 TYPE zif_zfi_types=>tt_bapiextc
      !return TYPE zif_zfi_types=>tt_bapiret2.

ENDINTERFACE.
