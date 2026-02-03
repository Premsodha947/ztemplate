CLASS zcl_adobe_print_test DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .
  PUBLIC SECTION.
    TYPES :
      BEGIN OF struct,
        xdp_template TYPE string,
        xml_data     TYPE string,
        form_type    TYPE string,
        form_locale  TYPE string,
        tagged_pdf   TYPE string,
        embed_font   TYPE string,
      END OF struct.
    CLASS-METHODS :
      adobe
        IMPORTING
                  form_name     TYPE string
                  xml           TYPE string
        RETURNING VALUE(result) TYPE string
        RAISING   cx_static_check .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_ADOBE_PRINT_TEST IMPLEMENTATION.


  METHOD adobe .

    DATA : ev_pdf          TYPE xstring,
           ev_pages        TYPE int4,
           ev_trace_string TYPE string,
           iv_xml_data     TYPE xstring,
           xmldatax        TYPE xstring,
           ls_data_xml     TYPE xstring,
           iv_xdp_layout   TYPE xstring,
           lv_zip_data   TYPE xstring,
           iv_locale       TYPE string.

    DATA(xmldata) =  xml.
    REPLACE ALL OCCURRENCES OF '\t' IN xmldata WITH '&#9;'.
    REPLACE ALL OCCURRENCES OF '\n' IN xmldata WITH '&#10;'.
    REPLACE ALL OCCURRENCES OF '\r' IN xmldata WITH '&#13;'.
    REPLACE ALL OCCURRENCES OF '!'  IN xmldata WITH '&#33;'.
*   REPLACE ALL OCCURRENCES OF '"'  IN xmldata WITH '&#34;'.
*   REPLACE ALL OCCURRENCES OF '#'  IN xmldata WITH '&#35;'.
    REPLACE ALL OCCURRENCES OF '$'  IN xmldata WITH '&#36;'.
*   REPLACE ALL OCCURRENCES OF '%'  IN xmldata WITH '&#37;'.
    REPLACE ALL OCCURRENCES OF '&'  IN xmldata WITH '&#38;'.
*   REPLACE ALL OCCURRENCES OF |'|  IN xmldata WITH '&#39;'.
    REPLACE ALL OCCURRENCES OF '('  IN xmldata WITH '&#40;'.
    REPLACE ALL OCCURRENCES OF ')'  IN xmldata WITH '&#41;'.
    REPLACE ALL OCCURRENCES OF '*'  IN xmldata WITH '&#42;'.
    REPLACE ALL OCCURRENCES OF '+'  IN xmldata WITH '&#43;'.
*   REPLACE ALL OCCURRENCES OF ','  IN xmldata WITH '&#44;'.
*   REPLACE ALL OCCURRENCES OF '-'  IN xmldata WITH '&#45;'.
*   REPLACE ALL OCCURRENCES OF '.'  IN xmldata WITH '&#46;'.
*   REPLACE ALL OCCURRENCES OF '/'  IN xmldata WITH '&#47;'.
    REPLACE ALL OCCURRENCES OF ':'  IN xmldata WITH '&#58;'.
*   REPLACE ALL OCCURRENCES OF ';'  IN xmldata WITH '&#59;'.
*   REPLACE ALL OCCURRENCES OF '<'  IN xmldata WITH '&#60;'.
    REPLACE ALL OCCURRENCES OF '='  IN xmldata WITH '&#61;'.
*   REPLACE ALL OCCURRENCES OF '>'  IN xmldata WITH '&#62;'.
    REPLACE ALL OCCURRENCES OF '?'  IN xmldata WITH '&#63;'.
    REPLACE ALL OCCURRENCES OF '@'  IN xmldata WITH '&#64;'.
    REPLACE ALL OCCURRENCES OF '['  IN xmldata WITH '&#91;'.
*   REPLACE ALL OCCURRENCES OF '\'  IN xmldata WITH '&#92;'.
    REPLACE ALL OCCURRENCES OF ']'  IN xmldata WITH '&#93;'.
    REPLACE ALL OCCURRENCES OF '^'  IN xmldata WITH '&#94;'.
*   REPLACE ALL OCCURRENCES OF '_'  IN xmldata WITH '&#95;'.
    REPLACE ALL OCCURRENCES OF '`'  IN xmldata WITH '&#96;'.
    REPLACE ALL OCCURRENCES OF '{'  IN xmldata WITH '&#123;'.
    REPLACE ALL OCCURRENCES OF '|'  IN xmldata WITH '&#124;'.
    REPLACE ALL OCCURRENCES OF '}'  IN xmldata WITH '&#125;'.
    REPLACE ALL OCCURRENCES OF '~'  IN xmldata WITH '&#126;'.
    REPLACE ALL OCCURRENCES OF '€'  IN xmldata WITH '&#128;'.
    REPLACE ALL OCCURRENCES OF '‚'  IN xmldata WITH '&#130;'.
    REPLACE ALL OCCURRENCES OF 'ƒ'  IN xmldata WITH '&#131;'.
    REPLACE ALL OCCURRENCES OF '„'  IN xmldata WITH '&#132;'.
    REPLACE ALL OCCURRENCES OF '…'  IN xmldata WITH '&#133;'.
    REPLACE ALL OCCURRENCES OF '†'  IN xmldata WITH '&#134;'.
    REPLACE ALL OCCURRENCES OF '‡'  IN xmldata WITH '&#135;'.
    REPLACE ALL OCCURRENCES OF 'ˆ'  IN xmldata WITH '&#136;'.
    REPLACE ALL OCCURRENCES OF '‰'  IN xmldata WITH '&#137;'.
    REPLACE ALL OCCURRENCES OF 'Š'  IN xmldata WITH '&#138;'.
    REPLACE ALL OCCURRENCES OF '‹'  IN xmldata WITH '&#139;'.
    REPLACE ALL OCCURRENCES OF 'Œ'  IN xmldata WITH '&#140;'.
    REPLACE ALL OCCURRENCES OF 'Ž'  IN xmldata WITH '&#142;'.
    REPLACE ALL OCCURRENCES OF '‘'  IN xmldata WITH '&#145;'.
    REPLACE ALL OCCURRENCES OF '’'  IN xmldata WITH '&#146;'.
    REPLACE ALL OCCURRENCES OF '“'  IN xmldata WITH '&#147;'.
    REPLACE ALL OCCURRENCES OF '”'  IN xmldata WITH '&#148;'.
    REPLACE ALL OCCURRENCES OF '•'  IN xmldata WITH '&#149;'.
    REPLACE ALL OCCURRENCES OF '–'  IN xmldata WITH '&#150;'.
    REPLACE ALL OCCURRENCES OF '—'  IN xmldata WITH '&#151;'.
    REPLACE ALL OCCURRENCES OF '˜'  IN xmldata WITH '&#152;'.
    REPLACE ALL OCCURRENCES OF '™'  IN xmldata WITH '&#153;'.
    REPLACE ALL OCCURRENCES OF 'š'  IN xmldata WITH '&#154;'.
    REPLACE ALL OCCURRENCES OF '›'  IN xmldata WITH '&#155;'.
    REPLACE ALL OCCURRENCES OF 'œ'  IN xmldata WITH '&#156;'.
    REPLACE ALL OCCURRENCES OF 'ž'  IN xmldata WITH '&#158;'.
    REPLACE ALL OCCURRENCES OF 'Ÿ'  IN xmldata WITH '&#159;'.
    REPLACE ALL OCCURRENCES OF '¡'  IN xmldata WITH '&#161;'.
    REPLACE ALL OCCURRENCES OF '¢'  IN xmldata WITH '&#162;'.
    REPLACE ALL OCCURRENCES OF '£'  IN xmldata WITH '&#163;'.
    REPLACE ALL OCCURRENCES OF '¤'  IN xmldata WITH '&#164;'.
    REPLACE ALL OCCURRENCES OF '¥'  IN xmldata WITH '&#165;'.
    REPLACE ALL OCCURRENCES OF '¦'  IN xmldata WITH '&#166;'.
    REPLACE ALL OCCURRENCES OF '§'  IN xmldata WITH '&#167;'.
    REPLACE ALL OCCURRENCES OF '¨'  IN xmldata WITH '&#168;'.
    REPLACE ALL OCCURRENCES OF '©'  IN xmldata WITH '&#169;'.
    REPLACE ALL OCCURRENCES OF 'ª'  IN xmldata WITH '&#170;'.
    REPLACE ALL OCCURRENCES OF '«'  IN xmldata WITH '&#171;'.
    REPLACE ALL OCCURRENCES OF '¬'  IN xmldata WITH '&#172;'.
    REPLACE ALL OCCURRENCES OF '®'  IN xmldata WITH '&#174;'.
    REPLACE ALL OCCURRENCES OF '¯'  IN xmldata WITH '&#175;'.
    REPLACE ALL OCCURRENCES OF '°'  IN xmldata WITH '&#176;'.
    REPLACE ALL OCCURRENCES OF '±'  IN xmldata WITH '&#177;'.
    REPLACE ALL OCCURRENCES OF '²'  IN xmldata WITH '&#178;'.
    REPLACE ALL OCCURRENCES OF '³'  IN xmldata WITH '&#179;'.
    REPLACE ALL OCCURRENCES OF '´'  IN xmldata WITH '&#180;'.
    REPLACE ALL OCCURRENCES OF 'µ'  IN xmldata WITH '&#181;'.
    REPLACE ALL OCCURRENCES OF '¶'  IN xmldata WITH '&#182;'.
    REPLACE ALL OCCURRENCES OF '·'  IN xmldata WITH '&#183;'.
    REPLACE ALL OCCURRENCES OF '¸'  IN xmldata WITH '&#184;'.
    REPLACE ALL OCCURRENCES OF '¹'  IN xmldata WITH '&#185;'.
    REPLACE ALL OCCURRENCES OF 'º'  IN xmldata WITH '&#186;'.
    REPLACE ALL OCCURRENCES OF '»'  IN xmldata WITH '&#187;'.
    REPLACE ALL OCCURRENCES OF '¼'  IN xmldata WITH '&#188;'.
    REPLACE ALL OCCURRENCES OF '½'  IN xmldata WITH '&#189;'.
    REPLACE ALL OCCURRENCES OF '¾'  IN xmldata WITH '&#190;'.
    REPLACE ALL OCCURRENCES OF '¿'  IN xmldata WITH '&#191;'.
    REPLACE ALL OCCURRENCES OF 'À'  IN xmldata WITH '&#192;'.
    REPLACE ALL OCCURRENCES OF 'Á'  IN xmldata WITH '&#193;'.
    REPLACE ALL OCCURRENCES OF 'Â'  IN xmldata WITH '&#194;'.
    REPLACE ALL OCCURRENCES OF 'Ã'  IN xmldata WITH '&#195;'.
    REPLACE ALL OCCURRENCES OF 'Ä'  IN xmldata WITH '&#196;'.
    REPLACE ALL OCCURRENCES OF 'Å'  IN xmldata WITH '&#197;'.
    REPLACE ALL OCCURRENCES OF 'Æ'  IN xmldata WITH '&#198;'.
    REPLACE ALL OCCURRENCES OF 'Ç'  IN xmldata WITH '&#199;'.
    REPLACE ALL OCCURRENCES OF 'È'  IN xmldata WITH '&#200;'.
    REPLACE ALL OCCURRENCES OF 'É'  IN xmldata WITH '&#201;'.
    REPLACE ALL OCCURRENCES OF 'Ê'  IN xmldata WITH '&#202;'.
    REPLACE ALL OCCURRENCES OF 'Ë'  IN xmldata WITH '&#203;'.
    REPLACE ALL OCCURRENCES OF 'Ì'  IN xmldata WITH '&#204;'.
    REPLACE ALL OCCURRENCES OF 'Í'  IN xmldata WITH '&#205;'.
    REPLACE ALL OCCURRENCES OF 'Î'  IN xmldata WITH '&#206;'.
    REPLACE ALL OCCURRENCES OF 'Ï'  IN xmldata WITH '&#207;'.
    REPLACE ALL OCCURRENCES OF 'Ð'  IN xmldata WITH '&#208;'.
    REPLACE ALL OCCURRENCES OF 'Ñ'  IN xmldata WITH '&#209;'.
    REPLACE ALL OCCURRENCES OF 'Ò'  IN xmldata WITH '&#210;'.
    REPLACE ALL OCCURRENCES OF 'Ó'  IN xmldata WITH '&#211;'.
    REPLACE ALL OCCURRENCES OF 'Ô'  IN xmldata WITH '&#212;'.
    REPLACE ALL OCCURRENCES OF 'Õ'  IN xmldata WITH '&#213;'.
    REPLACE ALL OCCURRENCES OF 'Ö'  IN xmldata WITH '&#214;'.
    REPLACE ALL OCCURRENCES OF '×'  IN xmldata WITH '&#215;'.
    REPLACE ALL OCCURRENCES OF 'Ø'  IN xmldata WITH '&#216;'.
    REPLACE ALL OCCURRENCES OF 'Ù'  IN xmldata WITH '&#217;'.
    REPLACE ALL OCCURRENCES OF 'Ú'  IN xmldata WITH '&#218;'.
    REPLACE ALL OCCURRENCES OF 'Û'  IN xmldata WITH '&#219;'.
    REPLACE ALL OCCURRENCES OF 'Ü'  IN xmldata WITH '&#220;'.
    REPLACE ALL OCCURRENCES OF 'Ý'  IN xmldata WITH '&#221;'.
    REPLACE ALL OCCURRENCES OF 'Þ'  IN xmldata WITH '&#222;'.
    REPLACE ALL OCCURRENCES OF 'ß'  IN xmldata WITH '&#223;'.
    REPLACE ALL OCCURRENCES OF 'à'  IN xmldata WITH '&#224;'.
    REPLACE ALL OCCURRENCES OF 'á'  IN xmldata WITH '&#225;'.
    REPLACE ALL OCCURRENCES OF 'â'  IN xmldata WITH '&#226;'.
    REPLACE ALL OCCURRENCES OF 'ã'  IN xmldata WITH '&#227;'.
    REPLACE ALL OCCURRENCES OF 'ä'  IN xmldata WITH '&#228;'.
    REPLACE ALL OCCURRENCES OF 'å'  IN xmldata WITH '&#229;'.
    REPLACE ALL OCCURRENCES OF 'æ'  IN xmldata WITH '&#230;'.
    REPLACE ALL OCCURRENCES OF 'ç'  IN xmldata WITH '&#231;'.
    REPLACE ALL OCCURRENCES OF 'è'  IN xmldata WITH '&#232;'.
    REPLACE ALL OCCURRENCES OF 'é'  IN xmldata WITH '&#233;'.
    REPLACE ALL OCCURRENCES OF 'ê'  IN xmldata WITH '&#234;'.
    REPLACE ALL OCCURRENCES OF 'ë'  IN xmldata WITH '&#235;'.
    REPLACE ALL OCCURRENCES OF 'ì'  IN xmldata WITH '&#236;'.
    REPLACE ALL OCCURRENCES OF 'í'  IN xmldata WITH '&#237;'.
    REPLACE ALL OCCURRENCES OF 'î'  IN xmldata WITH '&#238;'.
    REPLACE ALL OCCURRENCES OF 'ï'  IN xmldata WITH '&#239;'.
    REPLACE ALL OCCURRENCES OF 'ð'  IN xmldata WITH '&#240;'.
    REPLACE ALL OCCURRENCES OF 'ñ'  IN xmldata WITH '&#241;'.
    REPLACE ALL OCCURRENCES OF 'ò'  IN xmldata WITH '&#242;'.
    REPLACE ALL OCCURRENCES OF 'ó'  IN xmldata WITH '&#243;'.
    REPLACE ALL OCCURRENCES OF 'ô'  IN xmldata WITH '&#244;'.
    REPLACE ALL OCCURRENCES OF 'õ'  IN xmldata WITH '&#245;'.
    REPLACE ALL OCCURRENCES OF 'ö'  IN xmldata WITH '&#246;'.
    REPLACE ALL OCCURRENCES OF '÷'  IN xmldata WITH '&#247;'.
    REPLACE ALL OCCURRENCES OF 'ø'  IN xmldata WITH '&#248;'.
    REPLACE ALL OCCURRENCES OF 'ù'  IN xmldata WITH '&#249;'.
    REPLACE ALL OCCURRENCES OF 'ú'  IN xmldata WITH '&#250;'.
    REPLACE ALL OCCURRENCES OF 'û'  IN xmldata WITH '&#251;'.
    REPLACE ALL OCCURRENCES OF 'ü'  IN xmldata WITH '&#252;'.
    REPLACE ALL OCCURRENCES OF '✓'  IN xmldata WITH 'a'.
    REPLACE ALL OCCURRENCES OF 'ý'  IN xmldata WITH '&#253;'.

    SELECT SINGLE formtemplate , attachment FROM ztemp_store_tab WHERE formtemplate = @form_name INTO @DATA(tab1) .
*    SELECT SINGLE * FROM ztemp_store_tab WHERE formtemplate = @form_name INTO @DATA(tab1) .
    TRY .
        cl_fp_ads_util=>render_pdf( EXPORTING iv_xdp_layout   = tab1-attachment     "| Adobe XDP form template
                                              iv_xml_data     = xco_cp=>string( cl_web_http_utility=>encode_base64( xmldata ) )->as_xstring( xco_cp_binary=>text_encoding->base64 )->value         "| XML data
                                              iv_locale       = 'en_US'             "| Locale for the rending: language_COUNTRY, e.g. en_US
                                    IMPORTING ev_pages        = ev_pages            "| Number of pages
                                              ev_pdf          = ev_pdf              "| PDF rendering result
                                              ev_trace_string = ev_trace_string ) . "| Trace string  )
*      CATCH cx_fp_ads_util INTO DATA(lx_fp_ads_util).

CATCH cx_fp_ads_util INTO DATA(lx_fp_ads_util).
  RAISE EXCEPTION lx_fp_ads_util.


    ENDTRY .



CL_ABAP_GZIP=>compress_binary_with_header( EXPORTING raw_in = ev_pdf
*                                                     compress_level = '6'
                                           IMPORTING gzip_out =   lv_zip_data    ).

*data(lo_zip) = NEW cl_abap_zip( ).
*
*" Add the PDF file (as SOLIX_TAB) to the ZIP archive
*lo_zip->(  = ev_pdf
*             name = 'A' ).
*data(lv_zip_data) = lo_zip->save( ).

*    result =   xco_cp=>xstring( ev_pdf )->as_string( xco_cp_binary=>text_encoding->base64 )->value .
    result =  xco_cp=>xstring( lv_zip_data )->as_string( xco_cp_binary=>text_encoding->base64 )->value .
  ENDMETHOD .
ENDCLASS.
