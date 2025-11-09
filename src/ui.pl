% ui.pl: Interface usuario
% entrada e saida de dados


% --- Exibicao do Catalogo ---

imprimir_lista_produtos([]).

% processa o primeiro item e chama a si mesmo para o resto.

imprimir_lista_produtos([produto(ID, Nome, Preco, _) | Cauda]) :-
    format('   - ID: ~w | ~w (R$ ~2f)~n', [ID, Nome, Preco]),
    imprimir_lista_produtos(Cauda).

% mostra no console os textos de ajuda das promocoes ativas.
imprimir_promocoes_ativas :-
    format('~n--- Promocoes Ativas ---~n'),
    format('   - (p1) PROMO MACA: Leve 3, Pague 2!~n'),
    format('   - (p3, p5) PROMO LIMPEZA: 5+ itens = Ganhe a Qtd de itens em %% de desconto!~n'),
    format('     (Ex: 6 itens = 6%% OFF... ate o limite de 10%%)~n'),
    format('   - (p2, p6) PROMO PADARIA: A cada 1 Pao + 1 Sonho, ganhe R$ 0,25 OFF!~n'),
    format('     (Limite de 10 combos, max R$ 2,50 de desconto)~n'),
    format('   - (frutas) PROMO FRUTAS: Gaste R$ 10+ em frutas (exceto Macas) = 10%% OFF nelas!~n').

% ponto de entrada que busca todos os produtos no kb.pl e chama os textos.

imprimir_catalogo_e_promocoes :-
    format('~n--- Catalogo de Produtos Disponiveis ---~n'),
    % findall/3: Coleta todos os fatos 'produto' em uma lista.
    findall(produto(ID, Nome, Preco, Cat),
            produto(ID, Nome, Preco, Cat),
            ListaProdutos),
    imprimir_lista_produtos(ListaProdutos),
    imprimir_promocoes_ativas.

% --- Texto principal da interface ---

coletar_observacoes :-
    format('--- Iniciando Coleta de Itens ---~n'),
    imprimir_catalogo_e_promocoes, % Exibe o catalogo e promocoes
    format('~nPor favor, adicione os produtos ao carrinho.~n'),
    adicionar_item_loop.

% Loop recursivo para adicionar itens

adicionar_item_loop :-
    format('~nDigite o ID do produto (ex: p1) ou "fim" para parar.~n> '),
    % read_line_to_string/2: le a entrada como string (evita o 'erro do ponto')
    read_line_to_string(user_input, ID_String),
    atom_string(ID, ID_String), % Converte a string "p1" para o atomo 'p1'
    
    ( ID == fim ->
        format('~n--- Coleta de itens concluida ---~n')
    ;
        validar_e_adicionar(ID),
        adicionar_item_loop % Chamada recursiva
    ).

% --- Textos para validacao quando necessario ---

% Validacao o ID do produto existe.
% O '!' (cut) impede multiplas execucoes
validar_e_adicionar(ID) :-
    produto(ID, Nome, _, _), !,
    format('Produto encontrado: ~w~n', [Nome]),
    perguntar_quantidade(ID, Nome).

% Validacao ID nao existe.
% So vai ser executado se a validacao acima falhar
validar_e_adicionar(ID) :-
    format('ERRO: ID "~w" nao encontrado no catalogo (kb.pl).~n', [ID]).

% Validacao da quantidade
perguntar_quantidade(ID, Nome) :-
    format('Digite a quantidade para "~w":~n> ', [Nome]),
    read_line_to_string(user_input, Qtd_String),
    
    % atom_number/2: Tenta converter a string para um numero.
    ( atom_number(Qtd_String, Qtd), Qtd > 0 ->
        % assert/1: Cria o fato dinamico 'carrinho/2' na memoria.
        assert(carrinho(ID, Qtd)),
        format('SUCESSO: Adicionado ~w x ~w ao carrinho.~n', [Qtd, Nome])
    ;
        % Se a conversao falhar ou Qtd <= 0, pede novamente.
        format('ERRO: Quantidade invalida. Tente novamente.~n'),
        perguntar_quantidade(ID, Nome)
    ).