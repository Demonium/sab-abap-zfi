*"* ZFI — Vendor (BUS1008) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zfi_vendor PUBLIC.

  "! Wraps BAPI_VENDOR_GETDETAIL.
  METHODS vendor_getdetail
    IMPORTING
      !companycode TYPE BAPIVENDOR_01-COMP_CODE OPTIONAL
      !vendorno TYPE BAPIVENDOR_01-VENDOR_NO
    EXPORTING
      !companydetail TYPE BAPIVENDOR_05
      !generaldetail TYPE BAPIVENDOR_04
      !return TYPE BAPIRET1
    CHANGING
      !bankdetail TYPE zif_zfi_types=>tt_bapivendor_06
      !vendoribandetail TYPE zif_zfi_types=>tt_bapivendor_02
    RAISING zcx_zfi_error.

  "! Wraps BAPI_VENDOR_GETLIST.
  "! No introspection JSON yet — stub signature.
  METHODS vendor_getlist RAISING zcx_zfi_error.

  "! Wraps BAPI_VENDOR_FIND.
  METHODS vendor_find
    IMPORTING
      !max_cnt TYPE BAPIVENDOR_12-MAX_CNT OPTIONAL
      !pl_hold TYPE BAPIVENDOR_12-PL_HOLD OPTIONAL
    EXPORTING
      !return TYPE BAPIRETURN1
    CHANGING
      !result_tab TYPE zif_zfi_types=>tt_bapivendor_11
      !selopt_tab TYPE zif_zfi_types=>tt_bapivendor_10
    RAISING zcx_zfi_error.

  "! Wraps BAPI_VENDOR_CREATE.
  METHODS vendor_create
    EXPORTING
      !return TYPE BAPIRET1
      !vendor TYPE BAPIVENDOR_01-VENDOR_NO
      !vendorno TYPE BAPIVENDOR_01-VENDOR_NO
    RAISING zcx_zfi_error.

  "! Wraps BAPI_VENDOR_CHANGE.
  "! No introspection JSON yet — stub signature.
  METHODS vendor_change RAISING zcx_zfi_error.

ENDINTERFACE.
