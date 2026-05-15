*"* ZFI — Open items & balances (BSID/BSIK/SKA1) adapter. Generated (phase 2).
*"* Optional zif_zfi_openitems_exit runs before/after each FM call.
CLASS zcl_zfi_openitems DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zfi_openitems.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zfi_openitems_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zfi_openitems_exit.
ENDCLASS.

CLASS zcl_zfi_openitems IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zfi_openitems~ar_acc_getopenitems.
    DATA l_companycode TYPE BAPI3007_1-COMP_CODE.
    DATA l_customer TYPE BAPI3007_1-CUSTOMER.
    DATA l_keydate TYPE BAPI3007-KEY_DATE.
    DATA l_noteditems TYPE BAPI3007-NTDITMS_RQ.
    DATA l_secindex TYPE BAPI3007-SINDEX_RQ.
    DATA l_return TYPE BAPIRETURN.
    DATA l_lineitems TYPE zif_zfi_types=>tt_bapi3007_2.
    l_companycode = companycode.
    l_customer = customer.
    l_keydate = keydate.
    l_noteditems = noteditems.
    l_secindex = secindex.
    l_lineitems = lineitems.

    IF mo_exit IS BOUND.
      mo_exit->before_ar_acc_getopenitems( CHANGING
        companycode = l_companycode
        customer = l_customer
        keydate = l_keydate
        noteditems = l_noteditems
        secindex = l_secindex
        return = l_return
        lineitems = l_lineitems ).
    ENDIF.

    CALL FUNCTION 'BAPI_AR_ACC_GETOPENITEMS'
      EXPORTING
        COMPANYCODE = l_companycode
        CUSTOMER    = l_customer
        KEYDATE     = l_keydate
        NOTEDITEMS  = l_noteditems
        SECINDEX    = l_secindex
      IMPORTING
        RETURN = l_return
      TABLES
        LINEITEMS = l_lineitems.

    IF mo_exit IS BOUND.
      mo_exit->after_ar_acc_getopenitems( CHANGING
        companycode = l_companycode
        customer = l_customer
        keydate = l_keydate
        noteditems = l_noteditems
        secindex = l_secindex
        return = l_return
        lineitems = l_lineitems ).
    ENDIF.

    return = l_return.
    lineitems = l_lineitems.
  ENDMETHOD.

  METHOD zif_zfi_openitems~ap_acc_getopenitems.
    DATA l_companycode TYPE BAPI3008_1-COMP_CODE.
    DATA l_keydate TYPE BAPI3008-KEY_DATE.
    DATA l_noteditems TYPE BAPI3008-NTDITMS_RQ.
    DATA l_vendor TYPE BAPI3008_1-VENDOR.
    DATA l_return TYPE BAPIRETURN.
    DATA l_lineitems TYPE zif_zfi_types=>tt_bapi3008_2.
    l_companycode = companycode.
    l_keydate = keydate.
    l_noteditems = noteditems.
    l_vendor = vendor.
    l_lineitems = lineitems.

    IF mo_exit IS BOUND.
      mo_exit->before_ap_acc_getopenitems( CHANGING
        companycode = l_companycode
        keydate = l_keydate
        noteditems = l_noteditems
        vendor = l_vendor
        return = l_return
        lineitems = l_lineitems ).
    ENDIF.

    CALL FUNCTION 'BAPI_AP_ACC_GETOPENITEMS'
      EXPORTING
        COMPANYCODE = l_companycode
        KEYDATE     = l_keydate
        NOTEDITEMS  = l_noteditems
        VENDOR      = l_vendor
      IMPORTING
        RETURN = l_return
      TABLES
        LINEITEMS = l_lineitems.

    IF mo_exit IS BOUND.
      mo_exit->after_ap_acc_getopenitems( CHANGING
        companycode = l_companycode
        keydate = l_keydate
        noteditems = l_noteditems
        vendor = l_vendor
        return = l_return
        lineitems = l_lineitems ).
    ENDIF.

    return = l_return.
    lineitems = l_lineitems.
  ENDMETHOD.

  METHOD zif_zfi_openitems~ar_acc_getkeydatebalance.
    DATA l_balancespgli TYPE BAPI3007-BAL_SGLIND.
    DATA l_companycode TYPE BAPI3007_1-COMP_CODE.
    DATA l_customer TYPE BAPI3007_1-CUSTOMER.
    DATA l_keydate TYPE BAPI3007-KEY_DATE.
    DATA l_noteditems TYPE BAPI3007-NTDITMS_RQ.
    DATA l_return TYPE BAPIRETURN.
    DATA l_keybalance TYPE zif_zfi_types=>tt_bapi3007_3.
    l_balancespgli = balancespgli.
    l_companycode = companycode.
    l_customer = customer.
    l_keydate = keydate.
    l_noteditems = noteditems.
    l_keybalance = keybalance.

    IF mo_exit IS BOUND.
      mo_exit->before_ar_acc_getkeydatebalance( CHANGING
        balancespgli = l_balancespgli
        companycode = l_companycode
        customer = l_customer
        keydate = l_keydate
        noteditems = l_noteditems
        return = l_return
        keybalance = l_keybalance ).
    ENDIF.

    CALL FUNCTION 'BAPI_AR_ACC_GETKEYDATEBALANCE'
      EXPORTING
        BALANCESPGLI = l_balancespgli
        COMPANYCODE  = l_companycode
        CUSTOMER     = l_customer
        KEYDATE      = l_keydate
        NOTEDITEMS   = l_noteditems
      IMPORTING
        RETURN = l_return
      TABLES
        KEYBALANCE = l_keybalance.

    IF mo_exit IS BOUND.
      mo_exit->after_ar_acc_getkeydatebalance( CHANGING
        balancespgli = l_balancespgli
        companycode = l_companycode
        customer = l_customer
        keydate = l_keydate
        noteditems = l_noteditems
        return = l_return
        keybalance = l_keybalance ).
    ENDIF.

    return = l_return.
    keybalance = l_keybalance.
  ENDMETHOD.

  METHOD zif_zfi_openitems~ap_acc_getkeydatebalance.
    DATA l_balancespgli TYPE BAPI3008-BAL_SGLIND.
    DATA l_companycode TYPE BAPI3008_1-COMP_CODE.
    DATA l_keydate TYPE BAPI3008-KEY_DATE.
    DATA l_noteditems TYPE BAPI3008-NTDITMS_RQ.
    DATA l_vendor TYPE BAPI3008_1-VENDOR.
    DATA l_return TYPE BAPIRETURN.
    DATA l_keybalance TYPE zif_zfi_types=>tt_bapi3008_3.
    l_balancespgli = balancespgli.
    l_companycode = companycode.
    l_keydate = keydate.
    l_noteditems = noteditems.
    l_vendor = vendor.
    l_keybalance = keybalance.

    IF mo_exit IS BOUND.
      mo_exit->before_ap_acc_getkeydatebalance( CHANGING
        balancespgli = l_balancespgli
        companycode = l_companycode
        keydate = l_keydate
        noteditems = l_noteditems
        vendor = l_vendor
        return = l_return
        keybalance = l_keybalance ).
    ENDIF.

    CALL FUNCTION 'BAPI_AP_ACC_GETKEYDATEBALANCE'
      EXPORTING
        BALANCESPGLI = l_balancespgli
        COMPANYCODE  = l_companycode
        KEYDATE      = l_keydate
        NOTEDITEMS   = l_noteditems
        VENDOR       = l_vendor
      IMPORTING
        RETURN = l_return
      TABLES
        KEYBALANCE = l_keybalance.

    IF mo_exit IS BOUND.
      mo_exit->after_ap_acc_getkeydatebalance( CHANGING
        balancespgli = l_balancespgli
        companycode = l_companycode
        keydate = l_keydate
        noteditems = l_noteditems
        vendor = l_vendor
        return = l_return
        keybalance = l_keybalance ).
    ENDIF.

    return = l_return.
    keybalance = l_keybalance.
  ENDMETHOD.

  METHOD zif_zfi_openitems~gl_getglaccbalance.
    DATA l_companycode TYPE BAPI1028_0-COMP_CODE.
    DATA l_currencytype TYPE BAPI1028_5-CURR_TYPE.
    DATA l_fiscalyear TYPE BAPI1028_3-FISC_YEAR.
    DATA l_glacct TYPE BAPI1028_0-GL_ACCOUNT.
    DATA l_account_balance TYPE BAPI1028_3.
    DATA l_return TYPE BAPIRETURN.
    l_companycode = companycode.
    l_currencytype = currencytype.
    l_fiscalyear = fiscalyear.
    l_glacct = glacct.

    IF mo_exit IS BOUND.
      mo_exit->before_gl_getglaccbalance( CHANGING
        companycode = l_companycode
        currencytype = l_currencytype
        fiscalyear = l_fiscalyear
        glacct = l_glacct
        account_balance = l_account_balance
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_GL_GETGLACCBALANCE'
      EXPORTING
        COMPANYCODE  = l_companycode
        CURRENCYTYPE = l_currencytype
        FISCALYEAR   = l_fiscalyear
        GLACCT       = l_glacct
      IMPORTING
        ACCOUNT_BALANCE = l_account_balance
        RETURN          = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_gl_getglaccbalance( CHANGING
        companycode = l_companycode
        currencytype = l_currencytype
        fiscalyear = l_fiscalyear
        glacct = l_glacct
        account_balance = l_account_balance
        return = l_return ).
    ENDIF.

    account_balance = l_account_balance.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zfi_openitems~gl_getglaccperiodbalances.
    DATA l_companycode TYPE BAPI1028_0-COMP_CODE.
    DATA l_currencytype TYPE BAPI1028_5-CURR_TYPE.
    DATA l_fiscalyear TYPE BAPI1028_4-FISC_YEAR.
    DATA l_glacct TYPE BAPI1028_0-GL_ACCOUNT.
    DATA l_balance_carried_forward TYPE BAPI1028_4-BALANCE.
    DATA l_return TYPE BAPIRETURN.
    DATA l_account_balances TYPE zif_zfi_types=>tt_bapi1028_4.
    l_companycode = companycode.
    l_currencytype = currencytype.
    l_fiscalyear = fiscalyear.
    l_glacct = glacct.
    l_account_balances = account_balances.

    IF mo_exit IS BOUND.
      mo_exit->before_gl_getglaccperiodbalances( CHANGING
        companycode = l_companycode
        currencytype = l_currencytype
        fiscalyear = l_fiscalyear
        glacct = l_glacct
        balance_carried_forward = l_balance_carried_forward
        return = l_return
        account_balances = l_account_balances ).
    ENDIF.

    CALL FUNCTION 'BAPI_GL_GETGLACCPERIODBALANCES'
      EXPORTING
        COMPANYCODE  = l_companycode
        CURRENCYTYPE = l_currencytype
        FISCALYEAR   = l_fiscalyear
        GLACCT       = l_glacct
      IMPORTING
        BALANCE_CARRIED_FORWARD = l_balance_carried_forward
        RETURN                  = l_return
      TABLES
        ACCOUNT_BALANCES = l_account_balances.

    IF mo_exit IS BOUND.
      mo_exit->after_gl_getglaccperiodbalances( CHANGING
        companycode = l_companycode
        currencytype = l_currencytype
        fiscalyear = l_fiscalyear
        glacct = l_glacct
        balance_carried_forward = l_balance_carried_forward
        return = l_return
        account_balances = l_account_balances ).
    ENDIF.

    balance_carried_forward = l_balance_carried_forward.
    return = l_return.
    account_balances = l_account_balances.
  ENDMETHOD.

ENDCLASS.
