% CSI107 - Linguagens de Programação
% Trabalho Prático - Problema da Ladra
% Exemplos de Uso Prático
% Autor: Caio Damasceno Alves
% Matrícula: 18.2.8076

% Carrega o programa principal
:- [ladra].

% ============================================================================
% EXEMPLO 1: USO BÁSICO COM MAPA PADRÃO
% ============================================================================

exemplo1 :-
    writeln(''),
    writeln('===================================='),
    writeln('EXEMPLO 1: Uso Básico'),
    writeln('===================================='),
    writeln(''),
    writeln('Usando o mapa padrão definido no código...'),
    writeln('Cidade inicial: cidade1'),
    writeln(''),
    jogar(cidade1),
    writeln('').

% ============================================================================
% EXEMPLO 2: CRIAR UM MAPA PERSONALIZADO
% ============================================================================

exemplo2 :-
    writeln(''),
    writeln('===================================='),
    writeln('EXEMPLO 2: Mapa Personalizado'),
    writeln('===================================='),
    writeln(''),

    % Limpa o mapa anterior
    limpar_mapa,

    % Cenário: Museu com 4 salas
    writeln('Criando mapa do museu...'),
    adicionar_conexao(entrada, sala_egipcia),
    adicionar_conexao(sala_egipcia, sala_grega),
    adicionar_conexao(sala_grega, sala_romana),
    adicionar_conexao(sala_romana, entrada),
    adicionar_conexao(entrada, sala_grega), % atalho

    % Adicionar artefatos
    writeln('Distribuindo artefatos...'),
    adicionar_item(hieroglifo, sala_egipcia),
    adicionar_item(vaso_grego, sala_grega),
    adicionar_item(moeda_romana, sala_romana),
    adicionar_item(mapa_antigo, entrada),

    % Configurar o tesouro
    writeln('Definindo localização do tesouro...'),
    definir_tesouro(sala_grega),
    adicionar_item_necessario(hieroglifo),
    adicionar_item_necessario(mapa_antigo),

    % Configurar limite
    configurar_limite(3),

    writeln(''),
    writeln('Iniciando missão na entrada do museu...'),
    writeln(''),
    jogar(entrada),
    writeln('').

% ============================================================================
% EXEMPLO 3: MAPA COM MÚLTIPLOS CAMINHOS
% ============================================================================

exemplo3 :-
    writeln(''),
    writeln('===================================='),
    writeln('EXEMPLO 3: Múltiplos Caminhos'),
    writeln('===================================='),
    writeln(''),

    limpar_mapa,

    % Cenário: Castelo com múltiplos caminhos
    writeln('Criando mapa do castelo...'),
    adicionar_conexao(portao, corredor_norte),
    adicionar_conexao(portao, corredor_sul),
    adicionar_conexao(corredor_norte, torre_leste),
    adicionar_conexao(corredor_sul, torre_leste),
    adicionar_conexao(corredor_norte, salao_principal),
    adicionar_conexao(corredor_sul, salao_principal),
    adicionar_conexao(torre_leste, salao_principal),

    % Itens
    adicionar_item(chave_dourada, portao),
    adicionar_item(pergaminho, corredor_norte),
    adicionar_item(cristal, torre_leste),
    adicionar_item(anel, corredor_sul),

    % Tesouro no salão principal
    definir_tesouro(salao_principal),
    adicionar_item_necessario(chave_dourada),
    adicionar_item_necessario(cristal),

    configurar_limite(3),

    writeln(''),
    writeln('Iniciando no portão do castelo...'),
    writeln(''),
    jogar(portao),
    writeln('').

% ============================================================================
% EXEMPLO 4: CENÁRIO IMPOSSÍVEL
% ============================================================================

exemplo4 :-
    writeln(''),
    writeln('===================================='),
    writeln('EXEMPLO 4: Cenário Impossível'),
    writeln('===================================='),
    writeln(''),

    limpar_mapa,

    writeln('Criando cenário onde é impossível roubar o tesouro...'),

    adicionar_conexao(a, b),
    adicionar_conexao(b, c),
    adicionar_conexao(c, d),
    adicionar_conexao(d, a),

    % Muitos itens necessários mas limite muito baixo
    adicionar_item(item1, a),
    adicionar_item(item2, b),
    adicionar_item(item3, c),
    adicionar_item(item4, d),

    definir_tesouro(a),
    adicionar_item_necessario(item1),
    adicionar_item_necessario(item2),
    adicionar_item_necessario(item3),

    % Limite permite apenas 2 itens, mas precisamos de 3
    configurar_limite(2),

    writeln('Limite de itens: 2'),
    writeln('Itens necessários: 3'),
    writeln(''),
    writeln('Tentando resolver...'),
    writeln(''),
    jogar(a),
    writeln('').

% ============================================================================
% EXEMPLO 5: TESTANDO SOLVE/3 DIRETAMENTE
% ============================================================================

exemplo5 :-
    writeln(''),
    writeln('===================================='),
    writeln('EXEMPLO 5: Usando solve/3'),
    writeln('===================================='),
    writeln(''),

    limpar_mapa,

    % Criar mapa simples
    adicionar_conexao(inicio, meio),
    adicionar_conexao(meio, fim),
    adicionar_conexao(fim, inicio),
    adicionar_conexao(inicio, fim), % atalho

    adicionar_item(chave, inicio),
    adicionar_item(senha, meio),

    definir_tesouro(fim),
    adicionar_item_necessario(chave),

    configurar_limite(2),

    writeln('Chamando solve/3 diretamente...'),

    (solve(_, inicio, Plano) ->
        writeln('Solução encontrada!'),
        writeln('Plano retornado:'),
        write('  '), writeln(Plano)
    ;
        writeln('Nenhuma solução encontrada.')
    ),
    writeln('').

% ============================================================================
% EXEMPLO 6: VALIDAÇÃO DE MAPAS
% ============================================================================

exemplo6 :-
    writeln(''),
    writeln('===================================='),
    writeln('EXEMPLO 6: Validação de Mapas'),
    writeln('===================================='),
    writeln(''),

    writeln('Testando mapa válido...'),
    limpar_mapa,
    adicionar_conexao(a, b),
    adicionar_conexao(b, c),
    adicionar_conexao(c, d),
    adicionar_conexao(d, a),

    (validar_mapa ->
        writeln('  OK: Mapa válido!')
    ;
        writeln('  ERRO: Mapa inválido!')
    ),
    writeln(''),

    writeln('Testando mapa com poucas cidades...'),
    limpar_mapa,
    adicionar_conexao(x, y),
    adicionar_conexao(y, z),

    (validar_mapa ->
        writeln('  ERRO: Deveria ter detectado erro!')
    ;
        writeln('  OK: Detectou que tem menos de 4 cidades!')
    ),
    writeln(''),

    writeln('Testando mapa desconexo...'),
    limpar_mapa,
    adicionar_conexao(a, b),
    adicionar_conexao(c, d),
    adicionar_conexao(e, f),
    adicionar_conexao(f, g),

    (validar_mapa ->
        writeln('  ERRO: Deveria ter detectado desconexão!')
    ;
        writeln('  OK: Detectou que o mapa está desconexo!')
    ),
    writeln('').

% ============================================================================
% EXEMPLO 7: DIFERENTES POSIÇÕES INICIAIS
% ============================================================================

exemplo7 :-
    writeln(''),
    writeln('===================================='),
    writeln('EXEMPLO 7: Diferentes Posições'),
    writeln('===================================='),
    writeln(''),

    limpar_mapa,

    % Criar mapa circular
    adicionar_conexao(p1, p2),
    adicionar_conexao(p2, p3),
    adicionar_conexao(p3, p4),
    adicionar_conexao(p4, p1),

    adicionar_item(gema, p1),
    adicionar_item(coroa, p3),

    definir_tesouro(p2),
    adicionar_item_necessario(gema),

    configurar_limite(2),

    writeln('Tentando de diferentes posições iniciais:'),
    writeln(''),

    writeln('1. Iniciando em p1:'),
    jogar(p1),
    writeln(''),

    writeln('2. Iniciando em p3:'),
    jogar(p3),
    writeln(''),

    writeln('3. Iniciando em p4:'),
    jogar(p4),
    writeln('').

% ============================================================================
% MENU INTERATIVO
% ============================================================================

menu :-
    writeln(''),
    writeln('========================================'),
    writeln('EXEMPLOS DE USO - PROBLEMA DA LADRA'),
    writeln('========================================'),
    writeln(''),
    writeln('Digite o comando desejado:'),
    writeln(''),
    writeln('  exemplo1.  - Uso básico com mapa padrão'),
    writeln('  exemplo2.  - Criar mapa personalizado (museu)'),
    writeln('  exemplo3.  - Mapa com múltiplos caminhos (castelo)'),
    writeln('  exemplo4.  - Cenário impossível'),
    writeln('  exemplo5.  - Usar solve/3 diretamente'),
    writeln('  exemplo6.  - Validação de mapas'),
    writeln('  exemplo7.  - Diferentes posições iniciais'),
    writeln(''),
    writeln('  todos.     - Executar todos os exemplos'),
    writeln('  menu.      - Mostrar este menu'),
    writeln(''),
    writeln('========================================'),
    writeln('').

todos :-
    exemplo1,
    exemplo2,
    exemplo3,
    exemplo4,
    exemplo5,
    exemplo6,
    exemplo7,
    writeln(''),
    writeln('========================================'),
    writeln('TODOS OS EXEMPLOS EXECUTADOS!'),
    writeln('========================================'),
    writeln('').

% Mostra o menu ao carregar
:- menu.
