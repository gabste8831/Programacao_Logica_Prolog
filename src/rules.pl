% rules.pl: Regras
%
% gerenciamento do calculo das promocoes

% --- REGRAS AUXILIARES ---

% soma a "Qtd" com a quantidade do item no carrinho, ou com 0.
quantidade_item(ID, Qtd) :- (carrinho(ID, Qtd) -> true ; Qtd = 0).

% Calcula a quantidade total de itens de uma categoria.
total_itens_categoria(Categoria, Total) :-
    % findall/3: Coleta todas as Qtd de itens da 'Categoria'.
    findall(Qtd, (carrinho(ID, Qtd), produto(ID, _, _, Categoria)), ListaQtd),
    sum_list(ListaQtd, Total). 

% Calcula o subtotal (preco * qtd) da categoria.
subtotal_categoria(Categoria, Subtotal) :-
    findall(PrecoItem,
            (carrinho(ID, Qtd), 
             produto(ID, _, Preco, Categoria), 
             PrecoItem is Qtd * Preco), 
            ListaPrecos),
    sum_list(ListaPrecos, Subtotal).

% Calcula o subtotal geral de tudo o que esta no carrinho
subtotal_geral(Subtotal) :-
    findall(PrecoItem, 
            (carrinho(ID, Qtd), 
             produto(ID, _, Preco, _), 
             PrecoItem is Qtd * Preco), 
            ListaPrecos),
    sum_list(ListaPrecos, Subtotal).


% --- REGRAS DAS PROMOCOES ---

% regras de negocio
% se a regra e satisfeita, ela cria um fato 'explicacao' (assert).

% 1: Promocao BOGO (Maca - p1)
promocao('PROMO MACA (Leve 3, Pague 2)', Desconto) :-
    quantidade_item(p1, Qtd), Qtd >= 3,
    produto(p1, _, Preco, _),
    NumDescontos is floor(Qtd / 3),
    Desconto is NumDescontos * Preco,
    Desconto > 0,
    assert(explicacao(bogo_maca(NumDescontos, Desconto))). % Salva a trilha

% 2: Promocao Limpeza (Progressivo com limite)
promocao('PROMO LIMPEZA PROGRESSIVA', Desconto) :-
    total_itens_categoria(limpeza, TotalItens), TotalItens >= 5,
    subtotal_categoria(limpeza, SubtotalLimpeza),
    PctDesconto is min(TotalItens, 10), % Aplica o limite de 10%
    Desconto is SubtotalLimpeza * (PctDesconto / 100),
    Desconto > 0,
    assert(explicacao(promo_limpeza(PctDesconto, TotalItens, Desconto))).

% 3: Promocao Combo Padaria (com limite)
promocao('PROMO COMBO PADARIA (Pao + Sonho)', Desconto) :-
    quantidade_item(p2, QtdPao), QtdPao > 0,
    quantidade_item(p6, QtdSonho), QtdSonho > 0,
    NumCombos is min(QtdPao, QtdSonho), % Encontra o numero de pares
    NumCombosFinal is min(NumCombos, 10), % Aplica o limite de 10 combos
    Desconto is NumCombosFinal * 0.25,
    Desconto > 0,
    assert(explicacao(combo_padaria(NumCombosFinal, Desconto))).

% 4: Promocao Frutas (excluindo Macas)
promocao('PROMO COMPRE E GANHE (Frutas)', Desconto) :-
    % findall/3 filtra para incluir apenas frutas (categoria)
    % que nao sejam 'p1' (ID \== p1).
    findall(PrecoItem,
            (carrinho(ID, Qtd),
             produto(ID, _, Preco, fruta),
             ID \== p1,  % Condicao de exclusao
             PrecoItem is Qtd * Preco),
            ListaPrecos),
    sum_list(ListaPrecos, SubtotalElegivel),

    SubtotalElegivel > 10.00, % Condicao de ativacao da regra
    Desconto is SubtotalElegivel * 0.10,
    Desconto > 0,
    assert(explicacao(promo_frutas(SubtotalElegivel, Desconto))).


% --- REGRA PRINCIPAL ---

meta_calculo(Subtotal, DescontoTotal, TotalFinal) :-
    subtotal_geral(Subtotal),
    
    % Tenta provar todas as regras 'promocao' e coleta os descontos
    findall(Valor, promocao(_, Valor), ListaDescontos),
    sum_list(ListaDescontos, DescontoTotal),
    TotalFinal is Subtotal - DescontoTotal.