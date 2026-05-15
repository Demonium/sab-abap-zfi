*"* ZFI — Vendor (BUS1008) adapter. Generated (phase 2).
*"* Optional zif_zfi_vendor_exit runs before/after each FM call.
CLASS zcl_zfi_vendor DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zfi_vendor.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zfi_vendor_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zfi_vendor_exit.
ENDCLASS.

CLASS zcl_zfi_vendor IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zfi_vendor~vendor_getdetail.
    DATA l_companycode TYPE BAPIVENDOR_01-COMP_CODE.
    DATA l_vendorno TYPE BAPIVENDOR_01-VENDOR_NO.
    DATA l_companydetail TYPE BAPIVENDOR_05.
    DATA l_generaldetail TYPE BAPIVENDOR_04.
    DATA l_return TYPE BAPIRET1.
    DATA l_bankdetail TYPE zif_zfi_types=>tt_bapivendor_06.
    DATA l_vendoribandetail TYPE zif_zfi_types=>tt_bapivendor_02.
    l_companycode = companycode.
    l_vendorno = vendorno.
    l_bankdetail = bankdetail.
    l_vendoribandetail = vendoribandetail.

    IF mo_exit IS BOUND.
      mo_exit->before_vendor_getdetail( CHANGING
        companycode = l_companycode
        vendorno = l_vendorno
        companydetail = l_companydetail
        generaldetail = l_generaldetail
        return = l_return
        bankdetail = l_bankdetail
        vendoribandetail = l_vendoribandetail ).
    ENDIF.

    CALL FUNCTION 'BAPI_VENDOR_GETDETAIL'
      EXPORTING
        COMPANYCODE = l_companycode
        VENDORNO    = l_vendorno
      IMPORTING
        COMPANYDETAIL = l_companydetail
        GENERALDETAIL = l_generaldetail
        RETURN        = l_return
      TABLES
        BANKDETAIL       = l_bankdetail
        VENDORIBANDETAIL = l_vendoribandetail.

    IF mo_exit IS BOUND.
      mo_exit->after_vendor_getdetail( CHANGING
        companycode = l_companycode
        vendorno = l_vendorno
        companydetail = l_companydetail
        generaldetail = l_generaldetail
        return = l_return
        bankdetail = l_bankdetail
        vendoribandetail = l_vendoribandetail ).
    ENDIF.

    companydetail = l_companydetail.
    generaldetail = l_generaldetail.
    return = l_return.
    bankdetail = l_bankdetail.
    vendoribandetail = l_vendoribandetail.
  ENDMETHOD.

  METHOD zif_zfi_vendor~vendor_getlist.
    " BAPI_VENDOR_GETLIST: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zfi_error( ).
  ENDMETHOD.

  METHOD zif_zfi_vendor~vendor_find.
    DATA l_max_cnt TYPE BAPIVENDOR_12-MAX_CNT.
    DATA l_pl_hold TYPE BAPIVENDOR_12-PL_HOLD.
    DATA l_return TYPE BAPIRETURN1.
    DATA l_result_tab TYPE zif_zfi_types=>tt_bapivendor_11.
    DATA l_selopt_tab TYPE zif_zfi_types=>tt_bapivendor_10.
    l_max_cnt = max_cnt.
    l_pl_hold = pl_hold.
    l_result_tab = result_tab.
    l_selopt_tab = selopt_tab.

    IF mo_exit IS BOUND.
      mo_exit->before_vendor_find( CHANGING
        max_cnt = l_max_cnt
        pl_hold = l_pl_hold
        return = l_return
        result_tab = l_result_tab
        selopt_tab = l_selopt_tab ).
    ENDIF.

    CALL FUNCTION 'BAPI_VENDOR_FIND'
      EXPORTING
        MAX_CNT = l_max_cnt
        PL_HOLD = l_pl_hold
      IMPORTING
        RETURN = l_return
      TABLES
        RESULT_TAB = l_result_tab
        SELOPT_TAB = l_selopt_tab.

    IF mo_exit IS BOUND.
      mo_exit->after_vendor_find( CHANGING
        max_cnt = l_max_cnt
        pl_hold = l_pl_hold
        return = l_return
        result_tab = l_result_tab
        selopt_tab = l_selopt_tab ).
    ENDIF.

    return = l_return.
    result_tab = l_result_tab.
    selopt_tab = l_selopt_tab.
  ENDMETHOD.

  METHOD zif_zfi_vendor~vendor_create.
    DATA l_return TYPE BAPIRET1.
    DATA l_vendor TYPE BAPIVENDOR_01-VENDOR_NO.
    DATA l_vendorno TYPE BAPIVENDOR_01-VENDOR_NO.

    IF mo_exit IS BOUND.
      mo_exit->before_vendor_create( CHANGING
        return = l_return
        vendor = l_vendor
        vendorno = l_vendorno ).
    ENDIF.

    CALL FUNCTION 'BAPI_VENDOR_CREATE'
      IMPORTING
        RETURN   = l_return
        VENDOR   = l_vendor
        VENDORNO = l_vendorno.

    IF mo_exit IS BOUND.
      mo_exit->after_vendor_create( CHANGING
        return = l_return
        vendor = l_vendor
        vendorno = l_vendorno ).
    ENDIF.

    return = l_return.
    vendor = l_vendor.
    vendorno = l_vendorno.
  ENDMETHOD.

  METHOD zif_zfi_vendor~vendor_change.
    " BAPI_VENDOR_CHANGE: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zfi_error( ).
  ENDMETHOD.

ENDCLASS.
