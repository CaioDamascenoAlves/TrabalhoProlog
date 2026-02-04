% CSI107 - Linguagens de Programação
% Trabalho Prático - Problema da Ladra
% Arquivo de Testes
% Autor: Caio Damasceno Alves
% Matrícula: 18.2.8076

% Carrega o programa principal
:- [ladra].

% ============================================================================
% TESTES COM O MAPA PADRÃO
% ============================================================================

teste_mapa_padrao :-
    writeln('=== Teste 1: Mapa Padrão ==='),
    writeln('Iniciando em cidade1...'),
    jogar(cidade1),
    nl.

teste_mapa_padrao_limite_baixo :-
    writeln('=== Teste 2: Mapa Padrão com Limite Baixo (K=1) ==='),
    configurar_limite(1),
    writeln('Iniciando em cidade1 com limite de 1 item...'),
    jogar(cidade1),
    configurar_limite(3), % Restaura o padrão
    nl.

% ============================================================================
% TESTE COM MAPA CUSTOMIZADO: MAPA SIMPLES
% ============================================================================

teste_mapa_simples :-
    writeln('=== Teste 3: Mapa Simples Customizado ==='),
    limpar_mapa,

    % Criar mapa em forma de quadrado
    adicionar_conexao(norte, sul),
    adicionar_conexao(sul, leste),
    adicionar_conexao(leste, oeste),
    adicionar_conexao(oeste, norte),

    % Adicionar itens
    adicionar_item(espada, norte),
    adicionar_item(escudo, sul),

    % Configurar tesouro
    definir_tesouro(leste),
    adicionar_item_necessario(espada),

    % Configurar limite
    configurar_limite(2),

    writeln('Iniciando em norte...'),
    jogar(norte),
    nl.

% ============================================================================
% TESTE COM MAPA CUSTOMIZADO: MAPA COMPLEXO
% ============================================================================

teste_mapa_complexo :-
    writeln('=== Teste 4: Mapa Complexo ==='),
    limpar_mapa,

    % Criar mapa mais complexo (grafo conexo)
    adicionar_conexao(a, b),
    adicionar_conexao(b, c),
    adicionar_conexao(c, d),
    adicionar_conexao(d, e),
    adicionar_conexao(e, a),
    adicionar_conexao(a, c), % Atalho
    adicionar_conexao(b, d), % Atalho

    % Adicionar vários itens
    adicionar_item(chave_vermelha, a),
    adicionar_item(chave_azul, b),
    adicionar_item(chave_verde, c),
    adicionar_item(mapa_secreto, d),
    adicionar_item(bussola, e),

    % Configurar tesouro que requer 3 itens
    definir_tesouro(c),
    adicionar_item_necessario(chave_vermelha),
    adicionar_item_necessario(chave_azul),
    adicionar_item_necessario(mapa_secreto),

    % Configurar limite
    configurar_limite(4),

    writeln('Iniciando em e...'),
    jogar(e),
    nl.

% ============================================================================
% TESTE DE VALIDAÇÃO DE MAPA
% ============================================================================

teste_validacao_mapa_invalido :-
    writeln('=== Teste 5: Mapa Inválido (poucas cidades) ==='),
    limpar_mapa,

    adicionar_conexao(x, y),
    adicionar_item(item1, x),
    definir_tesouro(y),

    (validar_mapa ->
        writeln('Erro: mapa deveria ser inválido!')
    ;
        writeln('OK: mapa inválido detectado corretamente (menos de 4 cidades)')
    ),
    nl.

teste_validacao_mapa_desconexo :-
    writeln('=== Teste 6: Mapa Desconexo ==='),
    limpar_mapa,

    % Criar duas ilhas separadas
    adicionar_conexao(a1, a2),
    adicionar_conexao(a2, a3),
    adicionar_conexao(a3, a4),

    adicionar_conexao(b1, b2),
    % b1 e b2 não conectam com a1-a4

    adicionar_item(item1, a1),
    definir_tesouro(a2),

    (validar_mapa ->
        writeln('Erro: mapa deveria ser inválido!')
    ;
        writeln('OK: mapa desconexo detectado corretamente')
    ),
    nl.

% ============================================================================
% EXECUTAR TODOS OS TESTES
% ============================================================================

executar_todos_testes :-
    writeln(''),
    writeln('================================================================================'),
    writeln('EXECUTANDO BATERIA DE TESTES'),
    writeln('================================================================================'),
    writeln(''),

    teste_mapa_padrao,
    teste_mapa_padrao_limite_baixo,
    teste_mapa_simples,
    teste_mapa_complexo,
    teste_validacao_mapa_invalido,
    teste_validacao_mapa_desconexo,

    writeln('================================================================================'),
    writeln('TODOS OS TESTES CONCLUÍDOS'),
    writeln('================================================================================'),
    writeln('').

% ============================================================================
% EXEMPLO DE USO INTERATIVO
% ============================================================================

exemplo_customizado :-
    writeln(''),
    writeln('=== Criando Mapa Customizado Passo a Passo ==='),
    writeln(''),

    writeln('1. Limpando mapa anterior...'),
    limpar_mapa,

    writeln('2. Adicionando cidades e conexões...'),
    adicionar_conexao(entrada, sala1),
    adicionar_conexao(sala1, sala2),
    adicionar_conexao(sala2, sala3),
    adicionar_conexao(sala3, tesouria),
    adicionar_conexao(entrada, sala2), % atalho
    adicionar_conexao(sala1, sala3),   % atalho

    writeln('3. Adicionando itens...'),
    adicionar_item(chave_mestra, entrada),
    adicionar_item(tochaacesa, sala1),
    adicionar_item(codigo, sala2),
    adicionar_item(amuleto, sala3),

    writeln('4. Configurando tesouro...'),
    definir_tesouro(tesouria),
    adicionar_item_necessario(chave_mestra),
    adicionar_item_necessario(codigo),

    writeln('5. Configurando limite de itens (K=3)...'),
    configurar_limite(3),

    writeln('6. Validando mapa...'),
    (validar_mapa ->
        writeln('   Mapa válido!')
    ;
        writeln('   Erro: mapa inválido!')
    ),

    writeln(''),
    writeln('7. Procurando solução...'),
    jogar(entrada),
    writeln('').

% Mensagem de ajuda
ajuda :-
    writeln(''),
    writeln('=== COMANDOS DISPONÍVEIS ==='),
    writeln(''),
    writeln('  executar_todos_testes.  - Executa todos os testes'),
    writeln('  teste_mapa_padrao.      - Testa o mapa padrão'),
    writeln('  exemplo_customizado.    - Exemplo de criação de mapa customizado'),
    writeln('  ajuda.                  - Mostra esta mensagem'),
    writeln('').

% Carrega e mostra ajuda automaticamente
:- writeln('Arquivo de testes carregado!').
:- writeln('Digite "ajuda." para ver os comandos disponíveis.').
:- writeln('').
