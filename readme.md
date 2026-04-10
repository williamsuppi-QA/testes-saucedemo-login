# Testes Saucedemo – Módulo de Login

Este repositório reúne a especificação, os casos de teste, a execução e os bugs do **módulo de login** do site Saucedemo, organizado de forma semelhante ao trabalho de um QA em ambiente real.

---

## Objetivo

Validar o comportamento do login do Saucedemo cobrindo:

- Cenários de sucesso (happy path)
- Tratamento de credenciais inválidas
- Usuário bloqueado
- Validação de campos obrigatórios
- Segurança básica (campo de senha, sessão após logout)
- Cenários de borda (case‑sensitivity, espaços em branco etc.)

---

## Estrutura do projeto

```text
TESTES SAUCEDEMO/
├── 01-requisitos/
│   └── login.md
├── 02-casos-de-teste/
│   ├── login_gherkin.feature
│   └── login_qa.xlsx
└── readme.md
```

### 01-requisitos/login.md
Documento com os **requisitos do módulo de login**, incluindo:

- Requisitos funcionais (login bem‑sucedido, mensagens de erro, usuário bloqueado etc.)
- Requisitos de validação de campos obrigatórios
- Requisitos de segurança básica (campo password, comportamento após logout)
- Regras de borda assumidas para teste (case‑sensitivity, espaços em branco)

### 02-casos-de-teste/login_gherkin.feature
Arquivo com os **cenários BDD em Gherkin**, em linguagem natural:

- Contexto comum da funcionalidade de login
- Cenários de:
  - Login bem‑sucedido com usuário válido
  - Usuário bloqueado
  - Credenciais inválidas
  - Campos obrigatórios não preenchidos
  - Segurança (campo password, logout + botão Voltar)
  - Casos de borda (maiúsculas/minúsculas, espaços)
- Esquema de cenário (Scenario Outline) para múltiplos usuários

Esse arquivo é a base para automação futura (Cypress, Playwright, etc.), caso desejado.

### 02-casos-de-teste/login_qa.xlsx
Planilha única que concentra a parte operacional do QA:

- **Aba “Casos de Teste”**  
  - ID do caso (CT‑001, CT‑002, …)  
  - Módulo, funcionalidade, título  
  - Objetivo, pré‑condições, passos detalhados, dados de teste  
  - Resultado esperado e critério de aceite  
  - Prioridade, tipo de teste, status, responsável e observações  

- **Aba “Execução”**  
  - ID de execução (EXE‑001, EXE‑002, …)  
  - Ciclo/sprint, versão/build, ambiente  
  - Vínculo com o Caso ID  
  - Resultado (Passed/Failed/Blocked), status de execução  
  - Evidências, bug relacionado, tempo e comentários  

- **Aba “Bugs”**  
  - ID do bug (BUG‑001, BUG‑002, …)  
  - Módulo e origem (execução, exploratório, etc.)  
  - Vínculo com Caso ID e Execução ID  
  - Severidade, prioridade, status  
  - Resumo, passos para reproduzir, resultado atual vs esperado  
  - Evidências e data de abertura  

- **Aba “Listas”**  
  - Valores padronizados para listas suspensas:
    - Status de caso, prioridade, tipo de teste
    - Status de execução, resultado, ambientes
    - Severidade, status de bug, origem do bug

Essa planilha é a “fonte de verdade” operacional dos testes: nela ficam **documentação completa**, **execução** e **rastreabilidade de bugs**.

---

## Como navegar pelo projeto

- Para entender o **que deve ser testado**  
  → leia `01-requisitos/login.md`.

- Para ver **como os testes estão especificados e executados no dia a dia**  
  → abra `02-casos-de-teste/login_qa.xlsx` (abas Casos de Teste, Execução e Bugs).

- Para ver uma **visão BDD/Gherkin**, pensada para automação e leitura por negócio  
  → consulte `02-casos-de-teste/login_gherkin.feature`.

---

## Tecnologias e contexto

- Aplicação alvo: [saucedemo.com](https://www.saucedemo.com/) (ambiente público de demonstração)
- Foco deste repositório: **apenas o módulo de login**
- Ferramentas utilizadas:
  - Excel / planilha para casos, execução e bugs
  - Markdown para documentação de requisitos e README
  - Gherkin para cenários BDD

---

## Próximos passos (possíveis evoluções)

- Criar novos módulos de teste para:
  - Listagem de produtos (inventory)
  - Carrinho e checkout
- Implementar automação de alguns cenários do `login_gherkin.feature`
- Incluir evidências (prints/logs) referenciadas nas abas de Execução e Bugs
