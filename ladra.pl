% CSI107 - Linguagens de Programação
% Trabalho Prático - Problema da Ladra
% Autor: Caio Damasceno Alves
% Matrícula: 18.2.8076

% Diretivas
:- discontiguous executar_acao/3.
:- dynamic conexao/2.
:- dynamic item_em_cidade/2.
:- dynamic tesouro_em/1.
:- dynamic item_necessario/1.
:- dynamic limite_itens/1.

% ============================================================================
% FATOS DO MAPA (Exemplo)
% ============================================================================

% Conexões entre cidades (grafo bidirecional)
% conexao(CidadeA, CidadeB).
conexao(cidade1, cidade2).
conexao(cidade2, cidade3).
conexao(cidade3, cidade4).
conexao(cidade4, cidade1).
conexao(cidade1, cidade3).

% Itens presentes em cada cidade
% item_em_cidade(Item, Cidade).
item_em_cidade(chave, cidade1).
item_em_cidade(mapa, cidade2).
item_em_cidade(lanterna, cidade3).
item_em_cidade(corda, cidade4).

% Localização do tesouro
% tesouro_em(Cidade).
tesouro_em(cidade2).

% Itens necessários para roubar o tesouro
% item_necessario(Item).
item_necessario(chave).
item_necessario(lanterna).

% Limite máximo de itens que podem ser roubados
% limite_itens(K).
limite_itens(3).

% ============================================================================
% PREDICADOS AUXILIARES
% ============================================================================

% Verifica se existe conexão entre duas cidades (bidirecional)
conectado(A, B) :- conexao(A, B).
conectado(A, B) :- conexao(B, A).

% Lista todas as cidades do mapa
cidade(C) :- conexao(C, _).
cidade(C) :- conexao(_, C).
cidade(C) :- tesouro_em(C).
cidade(C) :- item_em_cidade(_, C).

% Remove duplicatas de uma lista
remover_duplicatas([], []).
remover_duplicatas([H|T], Result) :-
    member(H, T),
    !,
    remover_duplicatas(T, Result).
remover_duplicatas([H|T], [H|Result]) :-
    remover_duplicatas(T, Result).

% Obtém todas as cidades únicas
todas_cidades(Cidades) :-
    findall(C, cidade(C), ListaCidades),
    remover_duplicatas(ListaCidades, Cidades).

% ============================================================================
% VALIDAÇÃO DO MAPA
% ============================================================================

% Verifica se todas as cidades são acessíveis a partir de uma cidade inicial
cidades_acessiveis(Inicio, Acessiveis) :-
    cidades_acessiveis_aux([Inicio], [Inicio], Acessiveis).

cidades_acessiveis_aux([], Visitadas, Visitadas).
cidades_acessiveis_aux([Atual|Resto], Visitadas, Acessiveis) :-
    findall(Vizinho,
            (conectado(Atual, Vizinho), \+ member(Vizinho, Visitadas)),
            Vizinhos),
    append(Vizinhos, Resto, NovaFronteira),
    append(Visitadas, Vizinhos, NovasVisitadas),
    cidades_acessiveis_aux(NovaFronteira, NovasVisitadas, Acessiveis).

% Valida se o mapa é válido (todas as cidades são acessíveis)
validar_mapa :-
    todas_cidades(TodasCidades),
    length(TodasCidades, N),
    N >= 4,
    !,
    TodasCidades = [Primeira|_],
    cidades_acessiveis(Primeira, Acessiveis),
    length(Acessiveis, M),
    N =:= M.

% ============================================================================
% REPRESENTAÇÃO DO ESTADO
% ============================================================================

% Estado do jogo:
% estado(CidadeAtual, ItensColetados, NumItensRoubados, TesouroRoubado)

% Estado inicial
estado_inicial(CidadeInicial, estado(CidadeInicial, [], 0, false)).

% Estado final (tesouro roubado)
estado_final(estado(_, _, _, true)).

% ============================================================================
% AÇÕES POSSÍVEIS
% ============================================================================

% Ação: mover(CidadeOrigem, CidadeDestino)
% Precondição: existe conexão entre as cidades e a ladra está na origem
pode_mover(estado(CidadeAtual, _, _, _), CidadeDestino) :-
    conectado(CidadeAtual, CidadeDestino).

% Executa a ação de mover
executar_acao(mover(De, Para),
              estado(De, Itens, NumItens, Tesouro),
              estado(Para, Itens, NumItens, Tesouro)) :-
    pode_mover(estado(De, Itens, NumItens, Tesouro), Para).

% Ação: roubar(Item)
% Precondição: item está na cidade atual, ladra não coletou ainda,
%              e não ultrapassou o limite K
pode_roubar(estado(CidadeAtual, ItensColetados, NumItens, _), Item) :-
    item_em_cidade(Item, CidadeAtual),
    \+ member(Item, ItensColetados),
    limite_itens(K),
    NumItens < K.

% Executa a ação de roubar item
executar_acao(roubar(Item),
              estado(Cidade, Itens, NumItens, Tesouro),
              estado(Cidade, [Item|Itens], NovoNumItens, Tesouro)) :-
    pode_roubar(estado(Cidade, Itens, NumItens, Tesouro), Item),
    NovoNumItens is NumItens + 1.

% Ação: roubarTesouro
% Precondição: ladra está na cidade do tesouro e possui todos os itens necessários
pode_roubar_tesouro(estado(CidadeAtual, ItensColetados, _, false)) :-
    tesouro_em(CidadeAtual),
    todos_itens_necessarios_coletados(ItensColetados).

todos_itens_necessarios_coletados(ItensColetados) :-
    findall(Item, item_necessario(Item), ItensNecessarios),
    todos_presentes(ItensNecessarios, ItensColetados).

todos_presentes([], _).
todos_presentes([H|T], Lista) :-
    member(H, Lista),
    todos_presentes(T, Lista).

% Executa a ação de roubar tesouro
executar_acao(roubarTesouro,
              estado(Cidade, Itens, NumItens, false),
              estado(Cidade, Itens, NumItens, true)) :-
    pode_roubar_tesouro(estado(Cidade, Itens, NumItens, false)).

% ============================================================================
% BUSCA EM LARGURA (BFS) PARA ENCONTRAR SOLUÇÃO
% ============================================================================

% solve/3: Predicado principal
% solve(Mapa, CidadeInicial, Plano)
% Por simplicidade, o Mapa não é usado (assume-se que já está definido como fatos)
solve(_, CidadeInicial, Plano) :-
    validar_mapa,
    estado_inicial(CidadeInicial, EstadoInicial),
    busca_largura([[EstadoInicial]], [], Caminho),
    extrair_plano(Caminho, PlanoReverso),
    reverse(PlanoReverso, Plano).

% Busca em largura
busca_largura([[Estado|Caminho]|_], _, [Estado|Caminho]) :-
    estado_final(Estado).

busca_largura([[Estado|Caminho]|Resto], Visitados, Solucao) :-
    findall([NovoEstado, Estado|Caminho],
            (executar_acao(_, Estado, NovoEstado),
             \+ member(NovoEstado, Visitados)),
            Sucessores),
    append(Resto, Sucessores, NovaFila),
    busca_largura(NovaFila, [Estado|Visitados], Solucao).

% Extrai o plano de ações a partir do caminho de estados
extrair_plano([_], []).
extrair_plano([EstadoFinal, EstadoAnterior|Resto], [Acao|Acoes]) :-
    executar_acao(Acao, EstadoAnterior, EstadoFinal),
    extrair_plano([EstadoAnterior|Resto], Acoes).

% ============================================================================
% PREDICADOS DE INTERFACE
% ============================================================================

% Configura o limite de itens
configurar_limite(K) :-
    retractall(limite_itens(_)),
    assert(limite_itens(K)).

% Limpa o mapa atual
limpar_mapa :-
    retractall(conexao(_, _)),
    retractall(item_em_cidade(_, _)),
    retractall(tesouro_em(_)),
    retractall(item_necessario(_)).

% Adiciona conexão entre cidades
adicionar_conexao(A, B) :-
    assert(conexao(A, B)).

% Adiciona item em cidade
adicionar_item(Item, Cidade) :-
    assert(item_em_cidade(Item, Cidade)).

% Define localização do tesouro
definir_tesouro(Cidade) :-
    retractall(tesouro_em(_)),
    assert(tesouro_em(Cidade)).

% Adiciona item necessário para o tesouro
adicionar_item_necessario(Item) :-
    assert(item_necessario(Item)).

% Executa o jogo e mostra o plano
jogar(CidadeInicial) :-
    solve(_, CidadeInicial, Plano),
    !,
    write('Solução encontrada!'), nl,
    write('Plano de ações: '), nl,
    mostrar_plano(Plano).

jogar(_) :-
    write('Não foi possível roubar o tesouro com as restrições atuais.'), nl.

mostrar_plano([]).
mostrar_plano([Acao|Resto]) :-
    write('  - '), write(Acao), nl,
    mostrar_plano(Resto).

% ============================================================================
% EXEMPLOS DE USO
% ============================================================================

% Exemplo 1: Usar o mapa padrão
% ?- jogar(cidade1).

% Exemplo 2: Configurar um mapa customizado
% ?- limpar_mapa.
% ?- adicionar_conexao(a, b).
% ?- adicionar_conexao(b, c).
% ?- adicionar_conexao(c, d).
% ?- adicionar_conexao(d, a).
% ?- adicionar_item(chave, a).
% ?- adicionar_item(mapa, b).
% ?- definir_tesouro(c).
% ?- adicionar_item_necessario(chave).
% ?- configurar_limite(2).
% ?- jogar(a).
