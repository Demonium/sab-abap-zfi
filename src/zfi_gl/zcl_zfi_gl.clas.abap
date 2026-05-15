*"* ZFI — G/L Account (BUS3007) adapter. Generated (phase 2).
*"* Optional zif_zfi_gl_exit runs before/after each FM call.
CLASS zcl_zfi_gl DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zfi_gl.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zfi_gl_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zfi_gl_exit.
ENDCLASS.

CLASS zcl_zfi_gl IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zfi_gl~gl_acc_getdetail.
    DATA l_companycode TYPE BAPI3006_0-COMP_CODE.
    DATA l_glacct TYPE BAPI3006_0-GL_ACCOUNT.
    DATA l_language TYPE BAPI3006_5-LANGU.
    DATA l_language_iso TYPE BAPI3006_5-LANGU_ISO.
    DATA l_text_only TYPE BAPI3006_5-TEXT_ONLY.
    DATA l_account_detail TYPE BAPI3006_2.
    DATA l_return TYPE BAPIRETURN.
    l_companycode = companycode.
    l_glacct = glacct.
    l_language = language.
    l_language_iso = language_iso.
    l_text_only = text_only.

    IF mo_exit IS BOUND.
      mo_exit->before_gl_acc_getdetail( CHANGING
        companycode = l_companycode
        glacct = l_glacct
        language = l_language
        language_iso = l_language_iso
        text_only = l_text_only
        account_detail = l_account_detail
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_GL_ACC_GETDETAIL'
      EXPORTING
        COMPANYCODE  = l_companycode
        GLACCT       = l_glacct
        LANGUAGE     = l_language
        LANGUAGE_ISO = l_language_iso
        TEXT_ONLY    = l_text_only
      IMPORTING
        ACCOUNT_DETAIL = l_account_detail
        RETURN         = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_gl_acc_getdetail( CHANGING
        companycode = l_companycode
        glacct = l_glacct
        language = l_language
        language_iso = l_language_iso
        text_only = l_text_only
        account_detail = l_account_detail
        return = l_return ).
    ENDIF.

    account_detail = l_account_detail.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zfi_gl~gl_acc_getlist.
    DATA l_companycode TYPE BAPI3006_0-COMP_CODE.
    DATA l_language TYPE BAPI3006_5-LANGU.
    DATA l_language_iso TYPE BAPI3006_5-LANGU_ISO.
    DATA l_return TYPE BAPIRETURN.
    DATA l_account_list TYPE zif_zfi_types=>tt_bapi3006_1.
    l_companycode = companycode.
    l_language = language.
    l_language_iso = language_iso.
    l_account_list = account_list.

    IF mo_exit IS BOUND.
      mo_exit->before_gl_acc_getlist( CHANGING
        companycode = l_companycode
        language = l_language
        language_iso = l_language_iso
        return = l_return
        account_list = l_account_list ).
    ENDIF.

    CALL FUNCTION 'BAPI_GL_ACC_GETLIST'
      EXPORTING
        COMPANYCODE  = l_companycode
        LANGUAGE     = l_language
        LANGUAGE_ISO = l_language_iso
      IMPORTING
        RETURN = l_return
      TABLES
        ACCOUNT_LIST = l_account_list.

    IF mo_exit IS BOUND.
      mo_exit->after_gl_acc_getlist( CHANGING
        companycode = l_companycode
        language = l_language
        language_iso = l_language_iso
        return = l_return
        account_list = l_account_list ).
    ENDIF.

    return = l_return.
    account_list = l_account_list.
  ENDMETHOD.

  METHOD zif_zfi_gl~gl_acc_existencecheck.
    DATA l_companycode TYPE BAPI3006_0-COMP_CODE.
    DATA l_glacct TYPE BAPI3006_0-GL_ACCOUNT.
    DATA l_return TYPE BAPIRETURN.
    l_companycode = companycode.
    l_glacct = glacct.

    IF mo_exit IS BOUND.
      mo_exit->before_gl_acc_existencecheck( CHANGING
        companycode = l_companycode
        glacct = l_glacct
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_GL_ACC_EXISTENCECHECK'
      EXPORTING
        COMPANYCODE = l_companycode
        GLACCT      = l_glacct
      IMPORTING
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_gl_acc_existencecheck( CHANGING
        companycode = l_companycode
        glacct = l_glacct
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

  METHOD zif_zfi_gl~gl_acc_create.
    " BAPI_GL_ACC_CREATE: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zfi_error( ).
  ENDMETHOD.

  METHOD zif_zfi_gl~gl_acc_change.
    " BAPI_GL_ACC_CHANGE: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zfi_error( ).
  ENDMETHOD.

ENDCLASS.
