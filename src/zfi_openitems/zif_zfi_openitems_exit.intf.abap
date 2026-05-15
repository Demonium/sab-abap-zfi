*"* ZFI — Open items & balances (BSID/BSIK/SKA1) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zfi_openitems constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zfi_openitems_exit PUBLIC.

  METHODS before_ar_acc_getopenitems
    CHANGING
      !companycode TYPE BAPI3007_1-COMP_CODE
      !customer TYPE BAPI3007_1-CUSTOMER
      !keydate TYPE BAPI3007-KEY_DATE
      !noteditems TYPE BAPI3007-NTDITMS_RQ
      !secindex TYPE BAPI3007-SINDEX_RQ
      !return TYPE BAPIRETURN
      !lineitems TYPE zif_zfi_types=>tt_bapi3007_2.
  METHODS after_ar_acc_getopenitems
    CHANGING
      !companycode TYPE BAPI3007_1-COMP_CODE
      !customer TYPE BAPI3007_1-CUSTOMER
      !keydate TYPE BAPI3007-KEY_DATE
      !noteditems TYPE BAPI3007-NTDITMS_RQ
      !secindex TYPE BAPI3007-SINDEX_RQ
      !return TYPE BAPIRETURN
      !lineitems TYPE zif_zfi_types=>tt_bapi3007_2.

  METHODS before_ap_acc_getopenitems
    CHANGING
      !companycode TYPE BAPI3008_1-COMP_CODE
      !keydate TYPE BAPI3008-KEY_DATE
      !noteditems TYPE BAPI3008-NTDITMS_RQ
      !vendor TYPE BAPI3008_1-VENDOR
      !return TYPE BAPIRETURN
      !lineitems TYPE zif_zfi_types=>tt_bapi3008_2.
  METHODS after_ap_acc_getopenitems
    CHANGING
      !companycode TYPE BAPI3008_1-COMP_CODE
      !keydate TYPE BAPI3008-KEY_DATE
      !noteditems TYPE BAPI3008-NTDITMS_RQ
      !vendor TYPE BAPI3008_1-VENDOR
      !return TYPE BAPIRETURN
      !lineitems TYPE zif_zfi_types=>tt_bapi3008_2.

  METHODS before_ar_acc_getkeydatebalance
    CHANGING
      !balancespgli TYPE BAPI3007-BAL_SGLIND
      !companycode TYPE BAPI3007_1-COMP_CODE
      !customer TYPE BAPI3007_1-CUSTOMER
      !keydate TYPE BAPI3007-KEY_DATE
      !noteditems TYPE BAPI3007-NTDITMS_RQ
      !return TYPE BAPIRETURN
      !keybalance TYPE zif_zfi_types=>tt_bapi3007_3.
  METHODS after_ar_acc_getkeydatebalance
    CHANGING
      !balancespgli TYPE BAPI3007-BAL_SGLIND
      !companycode TYPE BAPI3007_1-COMP_CODE
      !customer TYPE BAPI3007_1-CUSTOMER
      !keydate TYPE BAPI3007-KEY_DATE
      !noteditems TYPE BAPI3007-NTDITMS_RQ
      !return TYPE BAPIRETURN
      !keybalance TYPE zif_zfi_types=>tt_bapi3007_3.

  METHODS before_ap_acc_getkeydatebalance
    CHANGING
      !balancespgli TYPE BAPI3008-BAL_SGLIND
      !companycode TYPE BAPI3008_1-COMP_CODE
      !keydate TYPE BAPI3008-KEY_DATE
      !noteditems TYPE BAPI3008-NTDITMS_RQ
      !vendor TYPE BAPI3008_1-VENDOR
      !return TYPE BAPIRETURN
      !keybalance TYPE zif_zfi_types=>tt_bapi3008_3.
  METHODS after_ap_acc_getkeydatebalance
    CHANGING
      !balancespgli TYPE BAPI3008-BAL_SGLIND
      !companycode TYPE BAPI3008_1-COMP_CODE
      !keydate TYPE BAPI3008-KEY_DATE
      !noteditems TYPE BAPI3008-NTDITMS_RQ
      !vendor TYPE BAPI3008_1-VENDOR
      !return TYPE BAPIRETURN
      !keybalance TYPE zif_zfi_types=>tt_bapi3008_3.

  METHODS before_gl_getglaccbalance
    CHANGING
      !companycode TYPE BAPI1028_0-COMP_CODE
      !currencytype TYPE BAPI1028_5-CURR_TYPE
      !fiscalyear TYPE BAPI1028_3-FISC_YEAR
      !glacct TYPE BAPI1028_0-GL_ACCOUNT
      !account_balance TYPE BAPI1028_3
      !return TYPE BAPIRETURN.
  METHODS after_gl_getglaccbalance
    CHANGING
      !companycode TYPE BAPI1028_0-COMP_CODE
      !currencytype TYPE BAPI1028_5-CURR_TYPE
      !fiscalyear TYPE BAPI1028_3-FISC_YEAR
      !glacct TYPE BAPI1028_0-GL_ACCOUNT
      !account_balance TYPE BAPI1028_3
      !return TYPE BAPIRETURN.

  METHODS before_gl_getglaccperiodbalances
    CHANGING
      !companycode TYPE BAPI1028_0-COMP_CODE
      !currencytype TYPE BAPI1028_5-CURR_TYPE
      !fiscalyear TYPE BAPI1028_4-FISC_YEAR
      !glacct TYPE BAPI1028_0-GL_ACCOUNT
      !balance_carried_forward TYPE BAPI1028_4-BALANCE
      !return TYPE BAPIRETURN
      !account_balances TYPE zif_zfi_types=>tt_bapi1028_4.
  METHODS after_gl_getglaccperiodbalances
    CHANGING
      !companycode TYPE BAPI1028_0-COMP_CODE
      !currencytype TYPE BAPI1028_5-CURR_TYPE
      !fiscalyear TYPE BAPI1028_4-FISC_YEAR
      !glacct TYPE BAPI1028_0-GL_ACCOUNT
      !balance_carried_forward TYPE BAPI1028_4-BALANCE
      !return TYPE BAPIRETURN
      !account_balances TYPE zif_zfi_types=>tt_bapi1028_4.

ENDINTERFACE.
