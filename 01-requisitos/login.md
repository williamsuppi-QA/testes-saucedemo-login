# Requisitos – Módulo de Login

**Projeto:** Testes Saucedemo  
**Módulo:** Login  
**Versão:** 1.0  
**Data:** 2026-04-09  
**Autor:** William  

---

## Contexto

O Saucedemo é uma aplicação web de demonstração para prática de testes de software.
O módulo de login é o ponto de entrada do sistema, sendo responsável por autenticar
os usuários antes de permitir acesso à área de produtos.

Usuários disponíveis no ambiente de teste:

| Username                 | Comportamento esperado                                      |
|--------------------------|-------------------------------------------------------------|
| standard_user            | Login normal, acesso completo                               |
| locked_out_user          | Usuário bloqueado, não deve conseguir logar                 |
| problem_user             | Login funciona, comportamento com bugs visuais pós-login    |
| performance_glitch_user  | Login funciona, mas com atraso perceptível                  |
| error_user               | Login funciona, erros em ações pós-login                    |
| visual_user              | Login funciona, problemas visuais pós-login                 |

> Senha de todos os usuários: `secret_sauce`

---

## Requisitos funcionais

### R01 – Acesso à tela de login

**R01.1** – A página inicial deve exibir um campo para Username.  
**R01.2** – A página inicial deve exibir um campo para Password.  
**R01.3** – Deve haver um botão "Login" visível e clicável.  
**R01.4** – Os campos devem aceitar entrada de texto.

---

### R02 – Login bem-sucedido

**R02.1** – Um usuário válido com senha correta deve ser autenticado com sucesso.  
**R02.2** – Após login bem-sucedido, o usuário deve ser redirecionado para `/inventory.html`.  
**R02.3** – A URL deve mudar para `/inventory.html` após autenticação.

---

### R03 – Login malsucedido

**R03.1** – Credenciais inválidas devem impedir o acesso ao sistema.  
**R03.2** – O sistema deve exibir mensagem de erro clara e visível em caso de falha.  
**R03.3** – O usuário não deve ser redirecionado para `/inventory.html` em caso de falha.

Mensagem esperada para credenciais inválidas:
> `Epic sadface: Username and password do not match any user in this service`

---

### R04 – Usuário bloqueado

**R04.1** – O usuário `locked_out_user` não deve conseguir acessar o sistema.  
**R04.2** – O sistema deve exibir mensagem informando que o usuário está bloqueado.

Mensagem esperada para usuário bloqueado:
> `Epic sadface: Sorry, this user has been locked out.`

---

### R05 – Campos obrigatórios

**R05.1** – O campo Username é obrigatório.  
**R05.2** – O campo Password é obrigatório.  
**R05.3** – Tentar logar sem Username deve exibir:
> `Epic sadface: Username is required`

**R05.4** – Tentar logar sem Password deve exibir:
> `Epic sadface: Password is required`

**R05.5** – Tentar logar com ambos os campos vazios deve exibir:
> `Epic sadface: Username is required`

---

### R06 – Segurança básica

**R06.1** – O campo Password deve ocultar os caracteres digitados (tipo `password`).  
**R06.2** – Após realizar logout, o usuário não deve conseguir acessar `/inventory.html`
usando o botão "Voltar" do navegador sem novo login.

---

### R07 – Regras de borda (hipóteses de teste)

> Estes pontos não são explicitamente documentados pelo sistema,
> mas foram levantados como hipóteses para cobertura de borda.

**R07.1** – O Username deve ser tratado como case-sensitive (diferencia maiúsculas de minúsculas).  
**R07.2** – Espaços em branco antes e depois do Username não devem ser aceitos
como credencial válida, a menos que o sistema realize trim de forma documentada.

---

## Rastreabilidade

Tabela de vínculo entre requisitos e casos de teste documentados
na planilha `02-casos-de-teste/login_qa.xlsx`.

| Requisito | Descrição resumida                        | Caso(s) de Teste relacionado(s) |
|-----------|-------------------------------------------|---------------------------------|
| R01       | Acesso à tela de login                    | CT-001 ao CT-012 (pré-condição) |
| R02       | Login bem-sucedido                        | CT-001, CT-010                  |
| R03       | Login malsucedido (credenciais inválidas) | CT-003, CT-004                  |
| R04       | Usuário bloqueado                         | CT-002                          |
| R05       | Campos obrigatórios                       | CT-005, CT-006, CT-007          |
| R06       | Segurança básica                          | CT-008, CT-009                  |
| R07       | Regras de borda                           | CT-011, CT-012                  |