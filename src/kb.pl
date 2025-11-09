% kb.pl: Base de conhecimento (Knowledge Base)
%
% Define os fatos estaticos do sistema (catalogo).

% Catalogo de produtos
% formato: produto(ID, Nome, Preco, Categoria).
produto(p1, 'Maca (Unidade)', 1.50, fruta).
produto(p2, 'Pao Frances (Unidade)', 0.50, padaria).
produto(p3, 'Detergente (500ml)', 5.00, limpeza).
produto(p4, 'Banana (Duzia)', 4.00, fruta).
produto(p5, 'Agua Sanitaria (1L)', 7.00, limpeza).
produto(p6, 'Sonho (Unidade)', 3.50, padaria).


% Declaracao dos fatos dinamicos
% Informa ao Prolog que carrinho/2 e explicacao/1 serao criados e apagados em tempo de execucao
:- dynamic carrinho/2.
:- dynamic explicacao/1.