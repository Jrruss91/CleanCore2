CLASS lhc_SHOP DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS zzChangeStatus FOR MODIFY
      IMPORTING keys FOR ACTION shop~zzChangeStatus RESULT result.
    METHODS zzValidateItemDisc FOR VALIDATE ON SAVE
      IMPORTING keys FOR shop~zzValidateItemDisc.

ENDCLASS.

CLASS lhc_SHOP IMPLEMENTATION.

  METHOD zzChangeStatus.

    READ ENTITIES OF Z919_EXTI_ShopTP_919 IN LOCAL MODE
         ENTITY Shop
         FIELDS ( zzstatuszaa )
         WITH CORRESPONDING #( keys )
         RESULT DATA(ShStatus).

    LOOP AT ShStatus ASSIGNING FIELD-SYMBOL(<fs_status>).

      CASE <fs_status>-zzstatuszaa.
        WHEN ''.
          <fs_status>-zzstatuszaa = 'SL'.
      ENDCASE.

    ENDLOOP.

    MODIFY ENTITIES OF Z919_EXTI_ShopTP_919 IN LOCAL MODE
           ENTITY Shop
           UPDATE FIELDS ( zzstatuszaa )
           WITH CORRESPONDING #( ShStatus ).

    result = VALUE #( FOR UpStatus IN ShStatus ( %tky   = UpStatus-%tky
                                                 %param = UpStatus ) ).

  ENDMETHOD.

  METHOD zzValidateItemDisc.

    READ ENTITIES OF z919_exti_shoptp_919 IN LOCAL MODE
         ENTITY Shop
         FIELDS ( zzitemdiscountzaa )
         WITH CORRESPONDING #( keys )
         RESULT DATA(itemdis).

    LOOP AT itemdis INTO DATA(ls_itemdis).



    ENDLOOP.



  ENDMETHOD.

ENDCLASS.
