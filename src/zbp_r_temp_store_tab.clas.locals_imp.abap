CLASS lhc_ZR_TEMP_STORE_TAB DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zr_temp_store_tab RESULT result.

ENDCLASS.

CLASS lhc_ZR_TEMP_STORE_TAB IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

ENDCLASS.
