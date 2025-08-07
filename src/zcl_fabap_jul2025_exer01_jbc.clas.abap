CLASS zcl_fabap_jul2025_exer01_jbc DEFINITION
                      PUBLIC
                      FINAL
                      CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        i_codProduto   TYPE string
        i_nomeProduto  TYPE string
        i_precoProduto TYPE decfloat16.

    METHODS adicionaEstoque
      IMPORTING  i_quantidadeProduto TYPE i
      EXCEPTIONS ex_adicionaestoque_error.

    METHODS removeEstoque
      IMPORTING  i_quantidadeProduto        TYPE i
      RETURNING  VALUE(r_quantidadeProduto) TYPE i
      EXCEPTIONS ex_removeestoque_error.

    METHODS valorTotalEstoque
      RETURNING VALUE(r_quantidadeTotal) TYPE decfloat16.

    " Getters
    METHODS get_codProduto
      RETURNING VALUE(r_codProduto) TYPE string.

    METHODS get_nomeProduto
      RETURNING VALUE(r_nomeProduto) TYPE string.

    METHODS get_precoProduto
      RETURNING VALUE(r_precoProduto) TYPE decfloat16.

    METHODS get_quantidadeProduto
      RETURNING VALUE(r_quantidadeProduto) TYPE i.

  PROTECTED SECTION.
  PRIVATE SECTION.
    DATA v_codProduto TYPE string.
    DATA v_nomeProduto TYPE string.
    DATA v_precoProduto TYPE decfloat16.
    DATA v_quantidadeProduto TYPE i.
ENDCLASS.



CLASS ZCL_FABAP_JUL2025_EXER01_JBC IMPLEMENTATION.


  METHOD adicionaestoque.
    IF i_quantidadeProduto > 0.
      v_quantidadeProduto += i_quantidadeProduto.
    ELSE.
      "A quantidade a adicionar tem de ser maior que 0.
      MESSAGE s002(zfabap_jul2025_jbc)

      DISPLAY LIKE 'E'
      RAISING ex_adicionaestoque_error.
    ENDIF.

  ENDMETHOD.


  METHOD constructor.
    v_codProduto = i_codProduto.
    v_nomeProduto = i_nomeProduto.
    v_precoProduto = i_precoProduto.
    v_quantidadeProduto = 0.

  ENDMETHOD.


  METHOD get_codproduto.
    r_codProduto = v_codProduto.
  ENDMETHOD.


  METHOD get_nomeproduto.
    r_nomeProduto = v_nomeProduto.
  ENDMETHOD.


  METHOD get_precoproduto.
    r_precoProduto = v_precoProduto.
  ENDMETHOD.


  METHOD get_quantidadeproduto.
    r_quantidadeProduto = v_quantidadeProduto.
  ENDMETHOD.


  METHOD removeestoque.
    IF i_quantidadeProduto > 0.
      IF v_quantidadeProduto > i_quantidadeProduto.
        v_quantidadeProduto -= i_quantidadeProduto.
      ELSE.
        "Não existe estoque suficiente no produto.
        MESSAGE s001(zfabap_jul2025_jbc)

        DISPLAY LIKE 'E'
        RAISING ex_removeestoque_error.
      ENDIF.
    ELSE.
      "O estoque a remover tem de ser maior que 0.
      MESSAGE s003(zfabap_jul2025_jbc)

      DISPLAY LIKE 'E'
      RAISING ex_removeestoque_error.
    ENDIF.

  ENDMETHOD.


  METHOD valortotalestoque.
    r_quantidadeTotal = v_precoProduto * v_quantidadeProduto.
  ENDMETHOD.
ENDCLASS.
