*"* ZFI — Accounting Document (BKPF) adapter. Generated (phase 2).
*"* Optional zif_zfi_accdoc_exit runs before/after each FM call.
CLASS zcl_zfi_accdoc DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zfi_accdoc.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zfi_accdoc_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zfi_accdoc_exit.
ENDCLASS.

CLASS zcl_zfi_accdoc IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zfi_accdoc~acc_document_post.
    DATA l_contractheader TYPE BAPIACCAHD.
    DATA l_customercpd TYPE BAPIACPA09.
    DATA l_documentheader TYPE BAPIACHE09.
    DATA l_obj_key TYPE BAPIACHE09-OBJ_KEY.
    DATA l_obj_sys TYPE BAPIACHE09-OBJ_SYS.
    DATA l_obj_type TYPE BAPIACHE09-OBJ_TYPE.
    DATA l_accountgl TYPE zif_zfi_types=>tt_bapiacgl09.
    DATA l_accountpayable TYPE zif_zfi_types=>tt_bapiacap09.
    DATA l_accountreceivable TYPE zif_zfi_types=>tt_bapiacar09.
    DATA l_accounttax TYPE zif_zfi_types=>tt_bapiactx09.
    DATA l_accountwt TYPE zif_zfi_types=>tt_bapiacwt09.
    DATA l_contractitem TYPE zif_zfi_types=>tt_bapiaccait.
    DATA l_criteria TYPE zif_zfi_types=>tt_bapiackec9.
    DATA l_currencyamount TYPE zif_zfi_types=>tt_bapiaccr09.
    DATA l_extension1 TYPE zif_zfi_types=>tt_bapiacextc.
    DATA l_extension2 TYPE zif_zfi_types=>tt_bapiparex.
    DATA l_paymentcard TYPE zif_zfi_types=>tt_bapiacpc09.
    DATA l_realestate TYPE zif_zfi_types=>tt_bapiacre09.
    DATA l_return TYPE zif_zfi_types=>tt_bapiret2.
    DATA l_valuefield TYPE zif_zfi_types=>tt_bapiackev9.
    l_contractheader = contractheader.
    l_customercpd = customercpd.
    l_documentheader = documentheader.
    l_accountgl = accountgl.
    l_accountpayable = accountpayable.
    l_accountreceivable = accountreceivable.
    l_accounttax = accounttax.
    l_accountwt = accountwt.
    l_contractitem = contractitem.
    l_criteria = criteria.
    l_currencyamount = currencyamount.
    l_extension1 = extension1.
    l_extension2 = extension2.
    l_paymentcard = paymentcard.
    l_realestate = realestate.
    l_return = return.
    l_valuefield = valuefield.

    IF mo_exit IS BOUND.
      mo_exit->before_acc_document_post( CHANGING
        contractheader = l_contractheader
        customercpd = l_customercpd
        documentheader = l_documentheader
        obj_key = l_obj_key
        obj_sys = l_obj_sys
        obj_type = l_obj_type
        accountgl = l_accountgl
        accountpayable = l_accountpayable
        accountreceivable = l_accountreceivable
        accounttax = l_accounttax
        accountwt = l_accountwt
        contractitem = l_contractitem
        criteria = l_criteria
        currencyamount = l_currencyamount
        extension1 = l_extension1
        extension2 = l_extension2
        paymentcard = l_paymentcard
        realestate = l_realestate
        return = l_return
        valuefield = l_valuefield ).
    ENDIF.

    CALL FUNCTION 'BAPI_ACC_DOCUMENT_POST'
      EXPORTING
        CONTRACTHEADER = l_contractheader
        CUSTOMERCPD    = l_customercpd
        DOCUMENTHEADER = l_documentheader
      IMPORTING
        OBJ_KEY  = l_obj_key
        OBJ_SYS  = l_obj_sys
        OBJ_TYPE = l_obj_type
      TABLES
        ACCOUNTGL         = l_accountgl
        ACCOUNTPAYABLE    = l_accountpayable
        ACCOUNTRECEIVABLE = l_accountreceivable
        ACCOUNTTAX        = l_accounttax
        ACCOUNTWT         = l_accountwt
        CONTRACTITEM      = l_contractitem
        CRITERIA          = l_criteria
        CURRENCYAMOUNT    = l_currencyamount
        EXTENSION1        = l_extension1
        EXTENSION2        = l_extension2
        PAYMENTCARD       = l_paymentcard
        REALESTATE        = l_realestate
        RETURN            = l_return
        VALUEFIELD        = l_valuefield.

    IF mo_exit IS BOUND.
      mo_exit->after_acc_document_post( CHANGING
        contractheader = l_contractheader
        customercpd = l_customercpd
        documentheader = l_documentheader
        obj_key = l_obj_key
        obj_sys = l_obj_sys
        obj_type = l_obj_type
        accountgl = l_accountgl
        accountpayable = l_accountpayable
        accountreceivable = l_accountreceivable
        accounttax = l_accounttax
        accountwt = l_accountwt
        contractitem = l_contractitem
        criteria = l_criteria
        currencyamount = l_currencyamount
        extension1 = l_extension1
        extension2 = l_extension2
        paymentcard = l_paymentcard
        realestate = l_realestate
        return = l_return
        valuefield = l_valuefield ).
    ENDIF.

    obj_key = l_obj_key.
    obj_sys = l_obj_sys.
    obj_type = l_obj_type.
    accountgl = l_accountgl.
    accountpayable = l_accountpayable.
    accountreceivable = l_accountreceivable.
    accounttax = l_accounttax.
    accountwt = l_accountwt.
    contractitem = l_contractitem.
    criteria = l_criteria.
    currencyamount = l_currencyamount.
    extension1 = l_extension1.
    extension2 = l_extension2.
    paymentcard = l_paymentcard.
    realestate = l_realestate.
    return = l_return.
    valuefield = l_valuefield.
  ENDMETHOD.

  METHOD zif_zfi_accdoc~acc_document_check.
    DATA l_contractheader TYPE BAPIACCAHD.
    DATA l_customercpd TYPE BAPIACPA09.
    DATA l_documentheader TYPE BAPIACHE09.
    DATA l_accountgl TYPE zif_zfi_types=>tt_bapiacgl09.
    DATA l_accountpayable TYPE zif_zfi_types=>tt_bapiacap09.
    DATA l_accountreceivable TYPE zif_zfi_types=>tt_bapiacar09.
    DATA l_accounttax TYPE zif_zfi_types=>tt_bapiactx09.
    DATA l_accountwt TYPE zif_zfi_types=>tt_bapiacwt09.
    DATA l_contractitem TYPE zif_zfi_types=>tt_bapiaccait.
    DATA l_criteria TYPE zif_zfi_types=>tt_bapiackec9.
    DATA l_currencyamount TYPE zif_zfi_types=>tt_bapiaccr09.
    DATA l_extension1 TYPE zif_zfi_types=>tt_bapiacextc.
    DATA l_extension2 TYPE zif_zfi_types=>tt_bapiparex.
    DATA l_paymentcard TYPE zif_zfi_types=>tt_bapiacpc09.
    DATA l_realestate TYPE zif_zfi_types=>tt_bapiacre09.
    DATA l_return TYPE zif_zfi_types=>tt_bapiret2.
    DATA l_valuefield TYPE zif_zfi_types=>tt_bapiackev9.
    l_contractheader = contractheader.
    l_customercpd = customercpd.
    l_documentheader = documentheader.
    l_accountgl = accountgl.
    l_accountpayable = accountpayable.
    l_accountreceivable = accountreceivable.
    l_accounttax = accounttax.
    l_accountwt = accountwt.
    l_contractitem = contractitem.
    l_criteria = criteria.
    l_currencyamount = currencyamount.
    l_extension1 = extension1.
    l_extension2 = extension2.
    l_paymentcard = paymentcard.
    l_realestate = realestate.
    l_return = return.
    l_valuefield = valuefield.

    IF mo_exit IS BOUND.
      mo_exit->before_acc_document_check( CHANGING
        contractheader = l_contractheader
        customercpd = l_customercpd
        documentheader = l_documentheader
        accountgl = l_accountgl
        accountpayable = l_accountpayable
        accountreceivable = l_accountreceivable
        accounttax = l_accounttax
        accountwt = l_accountwt
        contractitem = l_contractitem
        criteria = l_criteria
        currencyamount = l_currencyamount
        extension1 = l_extension1
        extension2 = l_extension2
        paymentcard = l_paymentcard
        realestate = l_realestate
        return = l_return
        valuefield = l_valuefield ).
    ENDIF.

    CALL FUNCTION 'BAPI_ACC_DOCUMENT_CHECK'
      EXPORTING
        CONTRACTHEADER = l_contractheader
        CUSTOMERCPD    = l_customercpd
        DOCUMENTHEADER = l_documentheader
      TABLES
        ACCOUNTGL         = l_accountgl
        ACCOUNTPAYABLE    = l_accountpayable
        ACCOUNTRECEIVABLE = l_accountreceivable
        ACCOUNTTAX        = l_accounttax
        ACCOUNTWT         = l_accountwt
        CONTRACTITEM      = l_contractitem
        CRITERIA          = l_criteria
        CURRENCYAMOUNT    = l_currencyamount
        EXTENSION1        = l_extension1
        EXTENSION2        = l_extension2
        PAYMENTCARD       = l_paymentcard
        REALESTATE        = l_realestate
        RETURN            = l_return
        VALUEFIELD        = l_valuefield.

    IF mo_exit IS BOUND.
      mo_exit->after_acc_document_check( CHANGING
        contractheader = l_contractheader
        customercpd = l_customercpd
        documentheader = l_documentheader
        accountgl = l_accountgl
        accountpayable = l_accountpayable
        accountreceivable = l_accountreceivable
        accounttax = l_accounttax
        accountwt = l_accountwt
        contractitem = l_contractitem
        criteria = l_criteria
        currencyamount = l_currencyamount
        extension1 = l_extension1
        extension2 = l_extension2
        paymentcard = l_paymentcard
        realestate = l_realestate
        return = l_return
        valuefield = l_valuefield ).
    ENDIF.

    accountgl = l_accountgl.
    accountpayable = l_accountpayable.
    accountreceivable = l_accountreceivable.
    accounttax = l_accounttax.
    accountwt = l_accountwt.
    contractitem = l_contractitem.
    criteria = l_criteria.
    currencyamount = l_currencyamount.
    extension1 = l_extension1.
    extension2 = l_extension2.
    paymentcard = l_paymentcard.
    realestate = l_realestate.
    return = l_return.
    valuefield = l_valuefield.
  ENDMETHOD.

  METHOD zif_zfi_accdoc~acc_document_rev_check.
    DATA l_bus_act TYPE BAPIACHE09-BUS_ACT.
    DATA l_reversal TYPE BAPIACREV.
    DATA l_return TYPE zif_zfi_types=>tt_bapiret2.
    l_bus_act = bus_act.
    l_reversal = reversal.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_acc_document_rev_check( CHANGING
        bus_act = l_bus_act
        reversal = l_reversal
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_ACC_DOCUMENT_REV_CHECK'
      EXPORTING
        BUS_ACT  = l_bus_act
        REVERSAL = l_reversal
      TABLES
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_acc_document_rev_check( CHANGING
        bus_act = l_bus_act
        reversal = l_reversal
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

  METHOD zif_zfi_accdoc~acc_document_reverse.
    " BAPI_ACC_DOCUMENT_REVERSE: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zfi_error( ).
  ENDMETHOD.

  METHOD zif_zfi_accdoc~acc_gl_posting_check.
    DATA l_documentheader TYPE BAPIACHE08.
    DATA l_accountgl TYPE zif_zfi_types=>tt_bapiacgl08.
    DATA l_currencyamount TYPE zif_zfi_types=>tt_bapiaccr08.
    DATA l_extension1 TYPE zif_zfi_types=>tt_bapiextc.
    DATA l_return TYPE zif_zfi_types=>tt_bapiret2.
    l_documentheader = documentheader.
    l_accountgl = accountgl.
    l_currencyamount = currencyamount.
    l_extension1 = extension1.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_acc_gl_posting_check( CHANGING
        documentheader = l_documentheader
        accountgl = l_accountgl
        currencyamount = l_currencyamount
        extension1 = l_extension1
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_ACC_GL_POSTING_CHECK'
      EXPORTING
        DOCUMENTHEADER = l_documentheader
      TABLES
        ACCOUNTGL      = l_accountgl
        CURRENCYAMOUNT = l_currencyamount
        EXTENSION1     = l_extension1
        RETURN         = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_acc_gl_posting_check( CHANGING
        documentheader = l_documentheader
        accountgl = l_accountgl
        currencyamount = l_currencyamount
        extension1 = l_extension1
        return = l_return ).
    ENDIF.

    accountgl = l_accountgl.
    currencyamount = l_currencyamount.
    extension1 = l_extension1.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zfi_accdoc~acc_gl_posting_post.
    DATA l_documentheader TYPE BAPIACHE08.
    DATA l_obj_key TYPE BAPIACHE02-OBJ_KEY.
    DATA l_obj_sys TYPE BAPIACHE02-OBJ_SYS.
    DATA l_obj_type TYPE BAPIACHE02-OBJ_TYPE.
    DATA l_accountgl TYPE zif_zfi_types=>tt_bapiacgl08.
    DATA l_currencyamount TYPE zif_zfi_types=>tt_bapiaccr08.
    DATA l_extension1 TYPE zif_zfi_types=>tt_bapiextc.
    DATA l_return TYPE zif_zfi_types=>tt_bapiret2.
    l_documentheader = documentheader.
    l_accountgl = accountgl.
    l_currencyamount = currencyamount.
    l_extension1 = extension1.
    l_return = return.

    IF mo_exit IS BOUND.
      mo_exit->before_acc_gl_posting_post( CHANGING
        documentheader = l_documentheader
        obj_key = l_obj_key
        obj_sys = l_obj_sys
        obj_type = l_obj_type
        accountgl = l_accountgl
        currencyamount = l_currencyamount
        extension1 = l_extension1
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_ACC_GL_POSTING_POST'
      EXPORTING
        DOCUMENTHEADER = l_documentheader
      IMPORTING
        OBJ_KEY  = l_obj_key
        OBJ_SYS  = l_obj_sys
        OBJ_TYPE = l_obj_type
      TABLES
        ACCOUNTGL      = l_accountgl
        CURRENCYAMOUNT = l_currencyamount
        EXTENSION1     = l_extension1
        RETURN         = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_acc_gl_posting_post( CHANGING
        documentheader = l_documentheader
        obj_key = l_obj_key
        obj_sys = l_obj_sys
        obj_type = l_obj_type
        accountgl = l_accountgl
        currencyamount = l_currencyamount
        extension1 = l_extension1
        return = l_return ).
    ENDIF.

    obj_key = l_obj_key.
    obj_sys = l_obj_sys.
    obj_type = l_obj_type.
    accountgl = l_accountgl.
    currencyamount = l_currencyamount.
    extension1 = l_extension1.
    return = l_return.
  ENDMETHOD.

ENDCLASS.
