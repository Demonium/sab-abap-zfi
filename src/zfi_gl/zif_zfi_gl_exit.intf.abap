*"* ZFI — G/L Account (BUS3007) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zfi_gl constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zfi_gl_exit PUBLIC.

  METHODS before_gl_acc_getdetail
    CHANGING
      !companycode TYPE BAPI3006_0-COMP_CODE
      !glacct TYPE BAPI3006_0-GL_ACCOUNT
      !language TYPE BAPI3006_5-LANGU
      !language_iso TYPE BAPI3006_5-LANGU_ISO
      !text_only TYPE BAPI3006_5-TEXT_ONLY
      !account_detail TYPE BAPI3006_2
      !return TYPE BAPIRETURN.
  METHODS after_gl_acc_getdetail
    CHANGING
      !companycode TYPE BAPI3006_0-COMP_CODE
      !glacct TYPE BAPI3006_0-GL_ACCOUNT
      !language TYPE BAPI3006_5-LANGU
      !language_iso TYPE BAPI3006_5-LANGU_ISO
      !text_only TYPE BAPI3006_5-TEXT_ONLY
      !account_detail TYPE BAPI3006_2
      !return TYPE BAPIRETURN.

  METHODS before_gl_acc_getlist
    CHANGING
      !companycode TYPE BAPI3006_0-COMP_CODE
      !language TYPE BAPI3006_5-LANGU
      !language_iso TYPE BAPI3006_5-LANGU_ISO
      !return TYPE BAPIRETURN
      !account_list TYPE zif_zfi_types=>tt_bapi3006_1.
  METHODS after_gl_acc_getlist
    CHANGING
      !companycode TYPE BAPI3006_0-COMP_CODE
      !language TYPE BAPI3006_5-LANGU
      !language_iso TYPE BAPI3006_5-LANGU_ISO
      !return TYPE BAPIRETURN
      !account_list TYPE zif_zfi_types=>tt_bapi3006_1.

  METHODS before_gl_acc_existencecheck
    CHANGING
      !companycode TYPE BAPI3006_0-COMP_CODE
      !glacct TYPE BAPI3006_0-GL_ACCOUNT
      !return TYPE BAPIRETURN.
  METHODS after_gl_acc_existencecheck
    CHANGING
      !companycode TYPE BAPI3006_0-COMP_CODE
      !glacct TYPE BAPI3006_0-GL_ACCOUNT
      !return TYPE BAPIRETURN.

  METHODS before_gl_acc_create.
  METHODS after_gl_acc_create.

  METHODS before_gl_acc_change.
  METHODS after_gl_acc_change.

ENDINTERFACE.
