*"* ZFI — G/L Account (BUS3007) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zfi_gl PUBLIC.

  "! Wraps BAPI_GL_ACC_GETDETAIL.
  METHODS gl_acc_getdetail
    IMPORTING
      !companycode TYPE BAPI3006_0-COMP_CODE
      !glacct TYPE BAPI3006_0-GL_ACCOUNT
      !language TYPE BAPI3006_5-LANGU OPTIONAL
      !language_iso TYPE BAPI3006_5-LANGU_ISO OPTIONAL
      !text_only TYPE BAPI3006_5-TEXT_ONLY OPTIONAL
    EXPORTING
      !account_detail TYPE BAPI3006_2
      !return TYPE BAPIRETURN
    RAISING zcx_zfi_error.

  "! Wraps BAPI_GL_ACC_GETLIST.
  METHODS gl_acc_getlist
    IMPORTING
      !companycode TYPE BAPI3006_0-COMP_CODE
      !language TYPE BAPI3006_5-LANGU OPTIONAL
      !language_iso TYPE BAPI3006_5-LANGU_ISO OPTIONAL
    EXPORTING
      !return TYPE BAPIRETURN
    CHANGING
      !account_list TYPE zif_zfi_types=>tt_bapi3006_1
    RAISING zcx_zfi_error.

  "! Wraps BAPI_GL_ACC_EXISTENCECHECK.
  METHODS gl_acc_existencecheck
    IMPORTING
      !companycode TYPE BAPI3006_0-COMP_CODE
      !glacct TYPE BAPI3006_0-GL_ACCOUNT
    EXPORTING
      !return TYPE BAPIRETURN
    RAISING zcx_zfi_error.

  "! Wraps BAPI_GL_ACC_CREATE.
  "! No introspection JSON yet — stub signature.
  METHODS gl_acc_create RAISING zcx_zfi_error.

  "! Wraps BAPI_GL_ACC_CHANGE.
  "! No introspection JSON yet — stub signature.
  METHODS gl_acc_change RAISING zcx_zfi_error.

ENDINTERFACE.
