% explain.pl: Modulo de explicacao
%
% vai formatar e exibir a trilha de regras que foram acionadas.

% Helper recursivo para imprimir os itens do carrinho

% Caso base: lista de itens vazia.
imprimir_itens_carrinho([]).
% Caso recursivo: processa o item, busca seu nome/preco, e chama a si mesmo.
imprimir_itens_carrinho([carrinho(ID, Qtd) | Cauda]) :-
    % Busca o nome e preco no kb.pl usando o ID
    produto(ID, Nome, Preco, _),
    TotalItem is Preco * Qtd,
    format('   - ~w x ~w (R$ ~2f un.) .... R$ ~2f~n', [Qtd, Nome, Preco, TotalItem]),
    imprimir_itens_carrinho(Cauda).


explicar_calculo(Subtotal, DescontoTotal, TotalFinal) :-
    
    % --- ITENS DO CARRINHO ---
    format('~n--- ITENS DO CARRINHO ---~n'),
    % Coleta todos os fatos 'carrinho' da memoria
    findall(carrinho(ID, Qtd), carrinho(ID, Qtd), ListaItens),
    ( ListaItens == [] ->
        format('   - Carrinho vazio.~n')
    ;
        imprimir_itens_carrinho(ListaItens)
    ),

    format('~n--- BASE PARA CALCULAR ---~n'),
    % Coleta todos os fatos 'explicacao' salvos pelo rules.pl
    findall(Msg, explicacao(Msg), ListaMsgs),
    
    ( ListaMsgs == [] ->
        format('   - Nenhuma promocao foi ativada.~n')
    ;
        imprimir_explicacoes(ListaMsgs) % Chama o helper recursivo
    ),

    format('~n--- RESULTADOS ---~n'),
    format('   - Subtotal:..... R$ ~2f~n', [Subtotal]),
    format('   - Descontos:.... R$ ~2f~n', [DescontoTotal]),
    format('   - TOTAL A PAGAR:.. R$ ~2f~n', [TotalFinal]).


% --- impressao da lista de promocoes ---

% caso base: lista vazia.
imprimir_explicacoes([]).
% caso recursivo: processa o primeiro item e chama a si mesmo para o restante
imprimir_explicacoes([Cabeca | Cauda]) :-
    imprimir_detalhe(Cabeca),
    imprimir_explicacoes(Cauda).


% --- formatadores de promocoes ---

imprimir_detalhe(bogo_maca(Num, Val)) :-
    format('   - PROMO MACA: ~w item(s) gratis (Economia: R$ ~2f)~n', [Num, Val]).

imprimir_detalhe(promo_limpeza(Pct, Itens, Val)) :-
    format('   - PROMO LIMPEZA: ~w% OFF (~w itens) (Economia: R$ ~2f)~n', [Pct, Itens, Val]).

imprimir_detalhe(combo_padaria(NumCombos, Desconto)) :-
    format('   - PROMO PADARIA: ~w combo(s) Pao + Sonho (Economia: R$ ~2f)~n', [NumCombos, Desconto]).

imprimir_detalhe(promo_frutas(Subtotal, Val)) :-
    format('   - PROMO FRUTAS: 10% OFF sobre R$ ~2f (Economia: R$ ~2f)~n', [Subtotal, Val]).