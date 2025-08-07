CLASS zcl_fabap_jul2025_exer01_e_jbc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER01_E_JBC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Tabelas

* Estruturas

* Variáveis
    DATA o_produto1  TYPE REF TO zcl_fabap_jul2025_exer01_jbc.

    DATA v_quantidade_error TYPE string.

**********************************************************************
    CREATE OBJECT o_produto1
      EXPORTING
        i_codProduto   = '123'
        i_nomeProduto  = 'Hamburguer'
        i_precoProduto = '5.20'.



    " Método Adicionar Estoque (Sem EXCEPTIONS)
*    TRY.
*        o_produto1->adicionaestoque(
*          EXPORTING i_quantidadeProduto = 50 ).
*        out->write( 'Quantidade Adicionada' ).
*      CATCH cx_root INTO DATA(lx_adicionaestoque_error).
*        out->write( lx_adicionaestoque_error->get_text( ) ).
*    ENDTRY.

    " Método Adicionar Estoque
    CALL METHOD o_produto1->adicionaestoque
      EXPORTING
        i_quantidadeProduto      = 50
      EXCEPTIONS
        ex_adicionaestoque_error = 1
        OTHERS                   = 2.
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4
          INTO v_quantidade_error.
      out->write( v_quantidade_error ).
    ELSE.
      out->write( 'Quantidade Adicionada' ).
    ENDIF.

    " Método Remover Estoque (Sem EXCEPTIONS)
*    TRY.
*        o_produto1->removeestoque(
*          EXPORTING i_quantidadeProduto = 51 ).
*        out->write( 'Quantidade Removida' ).
*      CATCH cx_root INTO DATA(lx_removeestoque_error).
*        out->write( lx_removeestoque_error->get_text( ) ).
*    ENDTRY.

    " Método Remover Estoque
    CALL METHOD o_produto1->removeestoque
      EXPORTING
        i_quantidadeProduto    = 51
      EXCEPTIONS
        ex_removeestoque_error = 1
        OTHERS                 = 2.

    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4
          INTO v_quantidade_error.
      out->write( v_quantidade_error ).
    ELSE.
      out->write( 'Quantidade removida' ).
    ENDIF.


    CALL METHOD o_produto1->valortotalestoque.


    out->write( |{ 'Valor Total do Estoque:' } { o_produto1->valortotalestoque( ) }| ).

    out->write( |{ 'Código do Produto:'      } { o_produto1->get_codproduto( ) }| ).
    out->write( |{ 'Nome do Produto:'        } { o_produto1->get_nomeproduto( ) }| ).
    out->write( |{ 'Preço do Produto:'       } { o_produto1->get_precoProduto( ) }| ).
    out->write( |{ 'Quantidade do Produto:'  } { o_produto1->get_quantidadeProduto( ) }| ).

  ENDMETHOD.
ENDCLASS.
