*"* ZFI — Payment (BUS1009) adapter. Generated (phase 2).
*"* Optional zif_zfi_payment_exit runs before/after each FM call.
CLASS zcl_zfi_payment DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zfi_payment.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zfi_payment_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zfi_payment_exit.
ENDCLASS.

CLASS zcl_zfi_payment IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zfi_payment~acc_payment_post.
    " BAPI_ACC_PAYMENT_POST: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zfi_error( ).
  ENDMETHOD.

  METHOD zif_zfi_payment~acc_invoice_receipt_post.
    DATA l_customercpd TYPE BAPIACPA00.
    DATA l_documentheader TYPE BAPIACHE03.
    DATA l_obj_key TYPE BAPIACHE03-OBJ_KEY.
    DATA l_obj_sys TYPE BAPIACHE03-OBJ_SYS.
    DATA l_obj_type TYPE BAPIACHE03-OBJ_TYPE.
    DATA l_accountgl TYPE zif_zfi_types=>tt_bapiacgl03.
    DATA l_accountpayable TYPE zif_zfi_types=>tt_bapiacap03.
    DATA l_accounttax TYPE zif_zfi_types=>tt_bapiactx01.
    DATA l_criteria TYPE zif_zfi_types=>tt_bapiackecr.
    DATA l_currencyamount TYPE zif_zfi_types=>tt_bapiaccr01.
    DATA l_extension1 TYPE zif_zfi_types=>tt_bapiextc.
    DATA l_purchaseamount TYPE zif_zfi_types=>tt_bapiaccrpo.
    DATA l_purchaseorder TYPE zif_zfi_types=>tt_bapiacpo00.
    DATA l_return TYPE zif_zfi_types=>tt_bapiret2.
    DATA l_valuefield TYPE zif_zfi_types=>tt_bapiackeva.
    l_customercpd = customercpd.
    l_documentheader = documentheader.
    l_accountgl = accountgl.
    l_accountpayable = accountpayable.
    l_accounttax = accounttax.
    l_criteria = criteria.
    l_currencyamount = currencyamount.
    l_extension1 = extension1.
    l_purchaseamount = purchaseamount.
    l_purchaseorder = purchaseorder.
    l_return = return.
    l_valuefield = valuefield.

    IF mo_exit IS BOUND.
      mo_exit->before_acc_invoice_receipt_post( CHANGING
        customercpd = l_customercpd
        documentheader = l_documentheader
        obj_key = l_obj_key
        obj_sys = l_obj_sys
        obj_type = l_obj_type
        accountgl = l_accountgl
        accountpayable = l_accountpayable
        accounttax = l_accounttax
        criteria = l_criteria
        currencyamount = l_currencyamount
        extension1 = l_extension1
        purchaseamount = l_purchaseamount
        purchaseorder = l_purchaseorder
        return = l_return
        valuefield = l_valuefield ).
    ENDIF.

    CALL FUNCTION 'BAPI_ACC_INVOICE_RECEIPT_POST'
      EXPORTING
        CUSTOMERCPD    = l_customercpd
        DOCUMENTHEADER = l_documentheader
      IMPORTING
        OBJ_KEY  = l_obj_key
        OBJ_SYS  = l_obj_sys
        OBJ_TYPE = l_obj_type
      TABLES
        ACCOUNTGL      = l_accountgl
        ACCOUNTPAYABLE = l_accountpayable
        ACCOUNTTAX     = l_accounttax
        CRITERIA       = l_criteria
        CURRENCYAMOUNT = l_currencyamount
        EXTENSION1     = l_extension1
        PURCHASEAMOUNT = l_purchaseamount
        PURCHASEORDER  = l_purchaseorder
        RETURN         = l_return
        VALUEFIELD     = l_valuefield.

    IF mo_exit IS BOUND.
      mo_exit->after_acc_invoice_receipt_post( CHANGING
        customercpd = l_customercpd
        documentheader = l_documentheader
        obj_key = l_obj_key
        obj_sys = l_obj_sys
        obj_type = l_obj_type
        accountgl = l_accountgl
        accountpayable = l_accountpayable
        accounttax = l_accounttax
        criteria = l_criteria
        currencyamount = l_currencyamount
        extension1 = l_extension1
        purchaseamount = l_purchaseamount
        purchaseorder = l_purchaseorder
        return = l_return
        valuefield = l_valuefield ).
    ENDIF.

    obj_key = l_obj_key.
    obj_sys = l_obj_sys.
    obj_type = l_obj_type.
    accountgl = l_accountgl.
    accountpayable = l_accountpayable.
    accounttax = l_accounttax.
    criteria = l_criteria.
    currencyamount = l_currencyamount.
    extension1 = l_extension1.
    purchaseamount = l_purchaseamount.
    purchaseorder = l_purchaseorder.
    return = l_return.
    valuefield = l_valuefield.
  ENDMETHOD.

  METHOD zif_zfi_payment~paymentrequest_post.
    DATA l_requestid TYPE BAPI2021_KEYNO-REQUESTID.
    DATA l_testrun TYPE BAPI2021_HELP-TESTRUN.
    DATA l_return TYPE BAPIRET2.
    l_requestid = requestid.
    l_testrun = testrun.

    IF mo_exit IS BOUND.
      mo_exit->before_paymentrequest_post( CHANGING
        requestid = l_requestid
        testrun = l_testrun
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_PAYMENTREQUEST_POST'
      EXPORTING
        REQUESTID = l_requestid
        TESTRUN   = l_testrun
      IMPORTING
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_paymentrequest_post( CHANGING
        requestid = l_requestid
        testrun = l_testrun
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

ENDCLASS.
