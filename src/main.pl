% main.pl: Ponto de entrada principal
% exe


% --- 1. carregamento dos modulos ---
% puxa todos os arquivos do projeto
:- ['kb.pl', 'rules.pl', 'ui.pl', 'explain.pl'].

% --- 2. inicio ---
start :-
    banner,
    menu.

% --- 3. menu inicial ---
banner :-
    format('~n=== Sistema de Calculo de Promocoes ===~n'),
    format('Desenvolvido por: Gabriel Steffens (@gabste8831) & Lucas Weigel (@Lucas1063)~n~n').

% loop principal do menu
menu :-
    format('--- Menu principal ---~n'),
    format('1) Executar calculos promocoes~n'),
    format('2) Sair~n> '),
    read_line_to_string(user_input, OptString),
    
    % validacao da entrada
    ( atom_number(OptString, Opt) ->
        % Se a conversao para numero funcionar...
        processar_menu(Opt)
    ;
        % else...
        format('~nOpcao invalida. Tente novamente.~n~n'),
        menu % Chama o menu recursivamente
    ).

% Processa o dado inserido
% caso de execução
processar_menu(1) :-
    run_case, % Executa o fluxo principal
    cleanup,  % Limpa a memoria
    menu.     % Volta ao menu (loop recursivo)

% caso de saída
processar_menu(2) :-
    format('~nSaindo...~n'). % Encerra a recursao

% outro numero qualquer não presente
processar_menu(_) :-
    format('~nOpcao invalida (deve ser 1 ou 2). Tente novamente.~n~n'),
    menu.


% --- 4. fluxo de execucao ---
% definição da ordem de execucao da aplicação
run_case :-
    format('~n--- Iniciando novo calculo ---~n'),
    coletar_observacoes, % 1. Coleta os fatos (ui.pl)
    
    % 2. validacao do rules.pl
    ( meta_calculo(Subtotal, DescontoTotal, TotalFinal) ->
        % 3. se sim, exibe as trilhas
        explicar_calculo(Subtotal, DescontoTotal, TotalFinal)
    ; 
        % 4. se falhar
        format('~nERRO: Nao foi possivel calcular o resultado.~n')
    ).

% --- 5. Limpeza de memória ---
% limpar os fatos dinamicos entre as execucoes... dados variaveis, descartaveis
cleanup :-
    % retractall/1: Apaga todos os fatos que batem com o template.
    retractall(carrinho(_, _)),
    retractall(explicacao(_)),
    format('~n--- Memoria limpa ---~n~n').