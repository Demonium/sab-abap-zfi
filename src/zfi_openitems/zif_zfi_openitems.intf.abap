*"* ZFI — Open items & balances (BSID/BSIK/SKA1) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zfi_openitems PUBLIC.

  "! Wraps BAPI_AR_ACC_GETOPENITEMS.
  METHODS ar_acc_getopenitems
    IMPORTING
      !companycode TYPE BAPI3007_1-COMP_CODE
      !customer TYPE BAPI3007_1-CUSTOMER
      !keydate TYPE BAPI3007-KEY_DATE
      !noteditems TYPE BAPI3007-NTDITMS_RQ OPTIONAL
      !secindex TYPE BAPI3007-SINDEX_RQ OPTIONAL
    EXPORTING
      !return TYPE BAPIRETURN
    CHANGING
      !lineitems TYPE zif_zfi_types=>tt_bapi3007_2
    RAISING zcx_zfi_error.

  "! Wraps BAPI_AP_ACC_GETOPENITEMS.
  METHODS ap_acc_getopenitems
    IMPORTING
      !companycode TYPE BAPI3008_1-COMP_CODE
      !keydate TYPE BAPI3008-KEY_DATE
      !noteditems TYPE BAPI3008-NTDITMS_RQ OPTIONAL
      !vendor TYPE BAPI3008_1-VENDOR
    EXPORTING
      !return TYPE BAPIRETURN
    CHANGING
      !lineitems TYPE zif_zfi_types=>tt_bapi3008_2
    RAISING zcx_zfi_error.

  "! Wraps BAPI_AR_ACC_GETKEYDATEBALANCE.
  METHODS ar_acc_getkeydatebalance
    IMPORTING
      !balancespgli TYPE BAPI3007-BAL_SGLIND OPTIONAL
      !companycode TYPE BAPI3007_1-COMP_CODE
      !customer TYPE BAPI3007_1-CUSTOMER
      !keydate TYPE BAPI3007-KEY_DATE
      !noteditems TYPE BAPI3007-NTDITMS_RQ OPTIONAL
    EXPORTING
      !return TYPE BAPIRETURN
    CHANGING
      !keybalance TYPE zif_zfi_types=>tt_bapi3007_3
    RAISING zcx_zfi_error.

  "! Wraps BAPI_AP_ACC_GETKEYDATEBALANCE.
  METHODS ap_acc_getkeydatebalance
    IMPORTING
      !balancespgli TYPE BAPI3008-BAL_SGLIND OPTIONAL
      !companycode TYPE BAPI3008_1-COMP_CODE
      !keydate TYPE BAPI3008-KEY_DATE
      !noteditems TYPE BAPI3008-NTDITMS_RQ OPTIONAL
      !vendor TYPE BAPI3008_1-VENDOR
    EXPORTING
      !return TYPE BAPIRETURN
    CHANGING
      !keybalance TYPE zif_zfi_types=>tt_bapi3008_3
    RAISING zcx_zfi_error.

  "! Wraps BAPI_GL_GETGLACCBALANCE.
  METHODS gl_getglaccbalance
    IMPORTING
      !companycode TYPE BAPI1028_0-COMP_CODE
      !currencytype TYPE BAPI1028_5-CURR_TYPE
      !fiscalyear TYPE BAPI1028_3-FISC_YEAR
      !glacct TYPE BAPI1028_0-GL_ACCOUNT
    EXPORTING
      !account_balance TYPE BAPI1028_3
      !return TYPE BAPIRETURN
    RAISING zcx_zfi_error.

  "! Wraps BAPI_GL_GETGLACCPERIODBALANCES.
  METHODS gl_getglaccperiodbalances
    IMPORTING
      !companycode TYPE BAPI1028_0-COMP_CODE
      !currencytype TYPE BAPI1028_5-CURR_TYPE
      !fiscalyear TYPE BAPI1028_4-FISC_YEAR
      !glacct TYPE BAPI1028_0-GL_ACCOUNT
    EXPORTING
      !balance_carried_forward TYPE BAPI1028_4-BALANCE
      !return TYPE BAPIRETURN
    CHANGING
      !account_balances TYPE zif_zfi_types=>tt_bapi1028_4
    RAISING zcx_zfi_error.

ENDINTERFACE.
