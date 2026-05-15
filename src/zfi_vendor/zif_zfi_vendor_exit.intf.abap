*"* ZFI — Vendor (BUS1008) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zfi_vendor constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zfi_vendor_exit PUBLIC.

  METHODS before_vendor_getdetail
    CHANGING
      !companycode TYPE BAPIVENDOR_01-COMP_CODE
      !vendorno TYPE BAPIVENDOR_01-VENDOR_NO
      !companydetail TYPE BAPIVENDOR_05
      !generaldetail TYPE BAPIVENDOR_04
      !return TYPE BAPIRET1
      !bankdetail TYPE zif_zfi_types=>tt_bapivendor_06
      !vendoribandetail TYPE zif_zfi_types=>tt_bapivendor_02.
  METHODS after_vendor_getdetail
    CHANGING
      !companycode TYPE BAPIVENDOR_01-COMP_CODE
      !vendorno TYPE BAPIVENDOR_01-VENDOR_NO
      !companydetail TYPE BAPIVENDOR_05
      !generaldetail TYPE BAPIVENDOR_04
      !return TYPE BAPIRET1
      !bankdetail TYPE zif_zfi_types=>tt_bapivendor_06
      !vendoribandetail TYPE zif_zfi_types=>tt_bapivendor_02.

  METHODS before_vendor_getlist.
  METHODS after_vendor_getlist.

  METHODS before_vendor_find
    CHANGING
      !max_cnt TYPE BAPIVENDOR_12-MAX_CNT
      !pl_hold TYPE BAPIVENDOR_12-PL_HOLD
      !return TYPE BAPIRETURN1
      !result_tab TYPE zif_zfi_types=>tt_bapivendor_11
      !selopt_tab TYPE zif_zfi_types=>tt_bapivendor_10.
  METHODS after_vendor_find
    CHANGING
      !max_cnt TYPE BAPIVENDOR_12-MAX_CNT
      !pl_hold TYPE BAPIVENDOR_12-PL_HOLD
      !return TYPE BAPIRETURN1
      !result_tab TYPE zif_zfi_types=>tt_bapivendor_11
      !selopt_tab TYPE zif_zfi_types=>tt_bapivendor_10.

  METHODS before_vendor_create
    CHANGING
      !return TYPE BAPIRET1
      !vendor TYPE BAPIVENDOR_01-VENDOR_NO
      !vendorno TYPE BAPIVENDOR_01-VENDOR_NO.
  METHODS after_vendor_create
    CHANGING
      !return TYPE BAPIRET1
      !vendor TYPE BAPIVENDOR_01-VENDOR_NO
      !vendorno TYPE BAPIVENDOR_01-VENDOR_NO.

  METHODS before_vendor_change.
  METHODS after_vendor_change.

ENDINTERFACE.
