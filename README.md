# Problema da Ladra - Trabalho Prático

**Disciplina:** CSI107 - Linguagens de Programação
**Instituição:** DECSI - UFOP
**Professor:** Elton M. Cardoso
**Autor:** Caio Damasceno Alves
**Matrícula:** 18.2.8076

---

## 📋 Descrição do Problema

Este programa resolve um problema de planejamento em Prolog onde uma ladra precisa roubar um tesouro localizado em um mapa de cidades. Para obter o tesouro, ela deve primeiro coletar um conjunto específico de itens, mas está limitada a roubar no máximo **K** itens antes de ser capturada.

### Características do Problema

- **Mapa:** Composto por no mínimo 4 cidades, todas acessíveis entre si
- **Itens:** Cada cidade contém itens exclusivos que podem ser roubados
- **Tesouro:** Localizado em uma cidade específica, requer um conjunto C de itens para ser obtido
- **Ladra:** Inicia em uma cidade aleatória do mapa
- **Restrição:** Pode roubar no máximo K itens antes de ser capturada

---

## 🎯 Objetivo

Implementar o predicado `solve/3(Mapa, CidadeInicial, Plano)` que determina se é possível realizar o roubo e, caso seja, produz uma lista de ações que levam ao sucesso.

---

## 🚀 Como Executar

### Requisitos
- SWI-Prolog instalado em ambiente Unix/Linux

### Instalação

**Opção 1: Descompactar o arquivo ZIP**
```bash
unzip Caio_Damasceno_Alves_18.2.8076.zip
cd <diretório_extraído>
```

**Opção 2: Clonar do repositório Git**
```bash
git clone https://github.com/CaioDamascenoAlves/TrabalhoProlog
cd <diretório_do_projeto>
```

### Execução Básica

```bash
# 1. Inicie o SWI-Prolog no diretório do projeto
swipl

# 2. Carregue o programa principal
?- [ladra].

# 3. Execute com o mapa padrão
?- jogar(cidade1).
```

### Saída Esperada

```
Solução encontrada!
Plano de ações:
  - roubar(chave)
  - mover(cidade1,cidade3)
  - roubar(lanterna)
  - mover(cidade3,cidade2)
  - roubarTesouro
```

### Execução Alternativa via Linha de Comando

Você também pode executar diretamente do terminal:

```bash
# Testar com o mapa padrão
swipl -s ladra.pl -g "jogar(cidade1), halt" -t "halt(1)"

# Executar todos os testes
swipl -s testes.pl -g "executar_todos_testes, halt" -t "halt(1)"

# Executar exemplos
swipl -s exemplos.pl -g "exemplo1, halt" -t "halt(1)"
```

---

## 📚 Predicados Principais

### `solve/3(Mapa, CidadeInicial, Plano)`

Predicado principal que resolve o problema.

**Parâmetros:**
- `Mapa`: Não utilizado (assume fatos já definidos)
- `CidadeInicial`: Átomo representando a cidade onde a ladra começa
- `Plano`: Lista de ações que levam ao roubo do tesouro

**Exemplo:**
```prolog
?- solve(_, cidade1, Plano).
Plano = [roubar(chave), mover(cidade1,cidade3), roubar(lanterna), mover(cidade3,cidade2), roubarTesouro].
```

### `jogar/1(CidadeInicial)`

Interface amigável que executa `solve/3` e exibe o resultado formatado.

**Exemplo:**
```prolog
?- jogar(cidade1).
```

### `validar_mapa/0`

Valida se o mapa atual é válido:
- Verifica se há pelo menos 4 cidades
- Verifica se todas as cidades são acessíveis entre si

**Exemplo:**
```prolog
?- validar_mapa.
true.
```

---

## 🗺️ Configuração de Mapas Customizados

### Passo a Passo

```prolog
% 1. Limpar o mapa anterior
?- limpar_mapa.

% 2. Adicionar conexões entre cidades (mínimo 4 cidades)
?- adicionar_conexao(sala1, sala2).
?- adicionar_conexao(sala2, sala3).
?- adicionar_conexao(sala3, sala4).
?- adicionar_conexao(sala4, sala1).
?- adicionar_conexao(sala1, sala3).  % atalho opcional

% 3. Adicionar itens nas cidades
?- adicionar_item(chave_dourada, sala1).
?- adicionar_item(mapa_antigo, sala2).
?- adicionar_item(lanterna, sala3).
?- adicionar_item(corda, sala4).

% 4. Definir localização do tesouro
?- definir_tesouro(sala4).

% 5. Definir itens necessários para o tesouro
?- adicionar_item_necessario(chave_dourada).
?- adicionar_item_necessario(lanterna).

% 6. Configurar limite de itens
?- configurar_limite(3).

% 7. Validar o mapa (opcional)
?- validar_mapa.

% 8. Executar
?- jogar(sala1).
```

### Predicados de Configuração

| Predicado | Descrição |
|-----------|-----------|
| `limpar_mapa/0` | Remove todos os fatos do mapa atual |
| `adicionar_conexao/2(A, B)` | Adiciona conexão bidirecional entre cidades A e B |
| `adicionar_item/2(Item, Cidade)` | Adiciona um item em uma cidade |
| `definir_tesouro/1(Cidade)` | Define a localização do tesouro |
| `adicionar_item_necessario/1(Item)` | Define um item como necessário |
| `configurar_limite/1(K)` | Define o número máximo de itens roubáveis |

---

## 🎮 Ações Disponíveis

O programa trabalha com três tipos de ações:

### 1. `mover(CidadeOrigem, CidadeDestino)`
Move a ladra entre cidades conectadas.

**Precondição:** Deve existir conexão entre as cidades

### 2. `roubar(Item)`
Rouba um item na cidade atual.

**Precondições:**
- Item deve estar na cidade atual
- Item ainda não foi coletado
- Número de itens roubados < K (limite)

### 3. `roubarTesouro`
Rouba o tesouro.

**Precondições:**
- Ladra deve estar na cidade do tesouro
- Ladra deve possuir todos os itens necessários
- Tesouro ainda não foi roubado

---

## 🧪 Exemplos e Testes

### Exemplos Prontos

Carregue o arquivo de exemplos:
```prolog
?- [exemplos].
```

Execute os exemplos:
```prolog
?- exemplo1.    % Uso básico com mapa padrão
?- exemplo2.    % Mapa personalizado (museu)
?- exemplo3.    % Mapa com múltiplos caminhos (castelo)
?- exemplo4.    % Cenário impossível
?- exemplo5.    % Uso direto do solve/3
?- exemplo6.    % Validação de mapas
?- exemplo7.    % Diferentes posições iniciais
?- todos.       % Executa todos os exemplos
```

### Testes Automatizados

Carregue e execute os testes:
```prolog
?- [testes].
?- executar_todos_testes.
```

Saída esperada:
```
================================================================================
EXECUTANDO BATERIA DE TESTES
================================================================================

=== Teste 1: Mapa Padrão ===
✓ Solução encontrada

=== Teste 2: Mapa Padrão com Limite Baixo (K=1) ===
✓ Detectou impossibilidade corretamente

=== Teste 3: Mapa Simples Customizado ===
✓ Solução encontrada

=== Teste 4: Mapa Complexo ===
✓ Solução encontrada

=== Teste 5: Mapa Inválido (poucas cidades) ===
✓ Validação detectou erro

=== Teste 6: Mapa Desconexo ===
✓ Validação detectou erro
```

---

## 🏗️ Estrutura do Estado

O estado do jogo é representado como:
```prolog
estado(CidadeAtual, ItensColetados, NumItensRoubados, TesouroRoubado)
```

**Componentes:**
- `CidadeAtual`: Átomo representando a cidade onde a ladra está
- `ItensColetados`: Lista de itens já roubados
- `NumItensRoubados`: Contador de itens (para controle do limite K)
- `TesouroRoubado`: `true` ou `false`

---

## 🔍 Algoritmo de Busca

O programa utiliza **Busca em Largura (BFS)** para encontrar o plano de ações.

### Vantagens
- Garante encontrar uma solução se ela existir
- Encontra uma das soluções mais curtas (em número de ações)
- Explora sistematicamente todas as possibilidades

### Complexidade
- **Tempo:** O(b^d) onde b é o fator de ramificação e d é a profundidade
- **Espaço:** O(b^d) - mantém todos os estados na fronteira

---

## 📁 Estrutura de Arquivos

```
.
├── ladra.pl          # Código principal do programa
├── exemplos.pl       # 7 exemplos práticos de uso
├── testes.pl         # Bateria de testes automatizados
└── README.md         # Esta documentação
```

**Descrição dos arquivos:**

- **ladra.pl**: Implementação principal com predicados solve/3, validação de mapa, ações e busca BFS
- **exemplos.pl**: 7 exemplos práticos demonstrando diferentes cenários de uso
- **testes.pl**: Bateria automatizada com 6 testes cobrindo casos válidos e inválidos
- **README.md**: Documentação completa do projeto

---

## ⚙️ Implementação

### Fatos Dinâmicos

```prolog
:- dynamic conexao/2.           % Conexões entre cidades
:- dynamic item_em_cidade/2.    % Itens presentes em cada cidade
:- dynamic tesouro_em/1.        % Localização do tesouro
:- dynamic item_necessario/1.   % Itens necessários para o tesouro
:- dynamic limite_itens/1.      % Limite máximo de itens
```

### Mapa Padrão (Exemplo)

O arquivo `ladra.pl` vem com um mapa de exemplo pré-configurado:

```prolog
% Conexões (grafo)
conexao(cidade1, cidade2).
conexao(cidade2, cidade3).
conexao(cidade3, cidade4).
conexao(cidade4, cidade1).
conexao(cidade1, cidade3).

% Itens
item_em_cidade(chave, cidade1).
item_em_cidade(mapa, cidade2).
item_em_cidade(lanterna, cidade3).
item_em_cidade(corda, cidade4).

% Tesouro e requisitos
tesouro_em(cidade2).
item_necessario(chave).
item_necessario(lanterna).

% Limite
limite_itens(3).
```

---

## 🛠️ Solução de Problemas

### Problema: "validar_mapa falha"
**Causas possíveis:**
- Menos de 4 cidades no mapa
- Cidades desconectadas (grafo não conexo)

**Solução:**
- Adicione mais cidades
- Verifique as conexões com `conectado(A, B)`

### Problema: "Não foi possível roubar o tesouro"
**Causas possíveis:**
- Limite K muito baixo
- Itens necessários não existem no mapa
- Cidade do tesouro inacessível

**Solução:**
- Aumente o limite: `configurar_limite(10)`
- Verifique os itens: `item_necessario(X)`
- Verifique acessibilidade do tesouro

### Problema: "A busca demora muito"
**Causas possíveis:**
- Mapa muito grande
- Limite K muito alto
- Muitos itens desnecessários

**Solução:**
- Simplifique o mapa
- Reduza o limite K
- Remova itens não necessários

---

## ✅ Validação e Testes

### Teste Rápido de Funcionamento

Execute este comando para verificar se tudo está funcionando:

```bash
swipl -s ladra.pl -g "jogar(cidade1), halt" -t "halt(1)"
```

Se o sistema estiver correto, você verá:
```
Solução encontrada!
Plano de ações:
  - roubar(chave)
  - mover(cidade1,cidade3)
  - roubar(lanterna)
  - mover(cidade3,cidade2)
  - roubarTesouro
```

### Executar Bateria Completa de Testes

```bash
swipl -s testes.pl -g "executar_todos_testes, halt" -t "halt(1)"
```

Todos os 6 testes devem passar:
- ✅ Teste 1: Mapa padrão com solução
- ✅ Teste 2: Detecção de cenário impossível
- ✅ Teste 3: Mapa customizado simples
- ✅ Teste 4: Mapa complexo
- ✅ Teste 5: Validação de mapa inválido
- ✅ Teste 6: Validação de mapa desconexo

### Checklist de Requisitos Implementados

- [x] Código compila e executa em ambiente Unix/Linux
- [x] Todos os arquivos contêm nome e matrícula do autor
- [x] Documentação completa e clara
- [x] Predicado `solve/3(Mapa, CidadeInicial, Plano)` implementado
- [x] Validação de mapa (mínimo 4 cidades, todas acessíveis)
- [x] Três ações implementadas: `mover`, `roubar`, `roubarTesouro`
- [x] Mapas customizados suportados
- [x] Limite K configurável pelo usuário
- [x] Interface via predicados documentados
- [x] Exemplos funcionais incluídos
- [x] Testes automatizados passando

---

## 👨‍💻 Autor

**Nome:** Caio Damasceno Alves
**Matrícula:** 18.2.8076
**Disciplina:** CSI107 - Linguagens de Programação
**Instituição:** UFOP - Universidade Federal de Ouro Preto

---

## 📄 Licença

Trabalho acadêmico desenvolvido para a disciplina CSI107.

---

## 💡 Decisões de Implementação

### Por que Busca em Largura (BFS)?

Escolhemos BFS pelos seguintes motivos:
- **Completude**: Garante encontrar uma solução se ela existir
- **Optimalidade**: Encontra uma solução com menor número de ações
- **Simplicidade**: Implementação clara e direta em Prolog

### Modelagem do Estado

O estado é representado como uma tupla com 4 elementos:
```prolog
estado(CidadeAtual, ItensColetados, NumItensRoubados, TesouroRoubado)
```

Esta modelagem permite:
- Rastrear a posição atual da ladra
- Manter histórico de itens coletados
- Controlar o limite K de itens
- Identificar quando o objetivo foi alcançado

### Validação de Mapa

A validação é feita em duas etapas:
1. **Contagem de cidades**: Verifica se há no mínimo 4 cidades
2. **Conectividade**: Usa busca em largura para verificar se todas as cidades são alcançáveis a partir de qualquer cidade inicial

## 🔗 Referências

- SWI-Prolog: https://www.swi-prolog.org/
- Busca em Largura: Inteligência Artificial - Uma Abordagem Moderna (Russell & Norvig)
- Documentação SWI-Prolog: https://www.swi-prolog.org/pldoc/doc_for?object=manual
