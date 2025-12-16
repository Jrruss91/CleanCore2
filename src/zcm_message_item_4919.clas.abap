CLASS zcm_message_item_4919 DEFINITION
  PUBLIC
  INHERITING FROM cx_static_check
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_t100_dyn_msg.
    INTERFACES if_t100_message.
    INTERFACES if_abap_behv_message.


    CONSTANTS gc_msgid TYPE symsgid VALUE 'ZMC_MESSAG_ITEM_4919'.

    CONSTANTS:
      BEGIN OF invalid_discount,
        msgid TYPE symsgid VALUE 'ZMC_MESSAG_ITEM_4919',
        msgno TYPE symsgno VALUE '001',
        attr1 TYPE scx_attrname VALUE '',
        attr2 TYPE scx_attrname VALUE '',
        attr3 TYPE scx_attrname VALUE '',
        attr4 TYPE scx_attrname VALUE '',
      END OF invalid_discount.


    "! <p class="shorttext synchronized" lang="en"></p>
    "!
    "! @parameter textid | <p class="shorttext synchronized" lang="en"></p>
    "! @parameter attr1 | <p class="shorttext synchronized" lang="en"></p>
    "! @parameter previous | <p class="shorttext synchronized" lang="en"></p>
    METHODS constructor
      IMPORTING
        textid   TYPE scx_t100key OPTIONAL
        attr1    TYPE string OPTIONAL
        attr2    TYPE string OPTIONAL
        attr3    TYPE string OPTIONAL
        attr4    TYPE string OPTIONAL
        previous LIKE previous OPTIONAL
        severity TYPE if_abap_behv_message=>t_severity OPTIONAL.


  PROTECTED SECTION.
  PRIVATE SECTION.

    DATA: mv_attr1 TYPE string,
          mv_attr2 TYPE string,
          mv_attr3 TYPE string,
          mv_attr4 TYPE string.


ENDCLASS.



CLASS zcm_message_item_4919 IMPLEMENTATION.


  METHOD constructor ##ADT_SUPPRESS_GENERATION.

    super->constructor( previous = previous ).

    me->mv_attr1 = attr1.

    if_abap_behv_message~m_severity = severity.

    CLEAR: me->textid.

    IF textid IS INITIAL.
      if_t100_message~t100key = if_t100_message=>default_textid.
    ELSE.
*      ls_textid = textid.
*      if_t100_message~t100key = lv_textid.

    ENDIF.

  ENDMETHOD.

ENDCLASS.
