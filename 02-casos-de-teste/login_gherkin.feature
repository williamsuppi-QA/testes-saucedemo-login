# language: pt
# Módulo:    Login
# Projeto:   Testes Saucedemo
# Versão:    1.0
# Data:      2026-04-09
# Autor:     William

Funcionalidade: Login no Saucedemo
  Para acessar a área de produtos
  Como um usuário do sistema
  Eu quero realizar login com minhas credenciais

  Contexto:
    Dado que acesso a página de login do Saucedemo

  # ─────────────────────────────────────────────────────────────
  # HAPPY PATH
  # Requisito: R02
  # ─────────────────────────────────────────────────────────────

  # CT-001
  Cenário: Login bem-sucedido com usuário padrão válido
    Quando informo "standard_user" no campo Username
    E informo "secret_sauce" no campo Password
    E clico no botão Login
    Então devo ser redirecionado para a página de produtos
    E a URL deve conter "/inventory.html"

  # ─────────────────────────────────────────────────────────────
  # USUÁRIO BLOQUEADO
  # Requisito: R04
  # ─────────────────────────────────────────────────────────────

  # CT-002
  Cenário: Tentativa de login com usuário bloqueado
    Quando informo "locked_out_user" no campo Username
    E informo "secret_sauce" no campo Password
    E clico no botão Login
    Então devo ver a mensagem de erro "Epic sadface: Sorry, this user has been locked out."
    E não devo ser redirecionado para a página de produtos

  # ─────────────────────────────────────────────────────────────
  # CREDENCIAIS INVÁLIDAS
  # Requisito: R03
  # ─────────────────────────────────────────────────────────────

  # CT-003
  Cenário: Login com senha incorreta
    Quando informo "standard_user" no campo Username
    E informo "senha_errada" no campo Password
    E clico no botão Login
    Então devo ver a mensagem de erro "Epic sadface: Username and password do not match any user in this service"
    E não devo ser autenticado

  # CT-004
  Cenário: Login com usuário inexistente
    Quando informo "usuario_invalido" no campo Username
    E informo "secret_sauce" no campo Password
    E clico no botão Login
    Então devo ver a mensagem de erro "Epic sadface: Username and password do not match any user in this service"
    E devo permanecer na tela de login

  # ─────────────────────────────────────────────────────────────
  # CAMPOS OBRIGATÓRIOS
  # Requisito: R05
  # ─────────────────────────────────────────────────────────────

  # CT-005
  Cenário: Tentativa de login com ambos os campos vazios
    Quando deixo o campo Username em branco
    E deixo o campo Password em branco
    E clico no botão Login
    Então devo ver a mensagem de erro "Epic sadface: Username is required"

  # CT-006
  Cenário: Tentativa de login sem preencher Username
    Quando deixo o campo Username em branco
    E informo "secret_sauce" no campo Password
    E clico no botão Login
    Então devo ver a mensagem de erro "Epic sadface: Username is required"

  # CT-007
  Cenário: Tentativa de login sem preencher Password
    Quando informo "standard_user" no campo Username
    E deixo o campo Password em branco
    E clico no botão Login
    Então devo ver a mensagem de erro "Epic sadface: Password is required"

  # ─────────────────────────────────────────────────────────────
  # SEGURANÇA BÁSICA
  # Requisito: R06
  # ─────────────────────────────────────────────────────────────

  # CT-008
  Cenário: Campo Password deve ocultar os caracteres digitados
    Quando digito qualquer texto no campo Password
    Então os caracteres digitados não devem ser exibidos em texto puro
    E o campo deve ser do tipo "password"

  # CT-009
  Cenário: Usuário não deve acessar área logada após logout usando o botão Voltar
    Dado que realizei login com "standard_user" e "secret_sauce"
    E realizei logout pelo menu lateral
    Quando clico no botão Voltar do navegador
    Então não devo visualizar a página de produtos
    E devo ser redirecionado para a tela de login

  # ─────────────────────────────────────────────────────────────
  # PERFORMANCE
  # Requisito: R02
  # ─────────────────────────────────────────────────────────────

  # CT-010
  Cenário: Login com performance_glitch_user
    Quando informo "performance_glitch_user" no campo Username
    E informo "secret_sauce" no campo Password
    E clico no botão Login
    Então devo ser redirecionado para a página de produtos
    E a URL deve conter "/inventory.html"

  # ─────────────────────────────────────────────────────────────
  # CASOS DE BORDA
  # Requisito: R07
  # ─────────────────────────────────────────────────────────────

  # CT-011
  Cenário: Login com Username em letras maiúsculas
    Quando informo "Standard_User" no campo Username
    E informo "secret_sauce" no campo Password
    E clico no botão Login
    Então devo ver uma mensagem de erro indicando credenciais inválidas
    E não devo ser autenticado

  # CT-012
  Cenário: Login com espaços no início e fim do Username
    Quando informo " standard_user " no campo Username
    E informo "secret_sauce" no campo Password
    E clico no botão Login
    Então devo ver uma mensagem de erro indicando credenciais inválidas
    Ou o sistema deve realizar trim e autenticar corretamente

  # ─────────────────────────────────────────────────────────────
  # ESQUEMA DE CENÁRIO — múltiplos usuários
  # Requisito: R02, R03, R04
  # ─────────────────────────────────────────────────────────────

  Esquema do Cenário: Verificar comportamento de login para diferentes tipos de usuário
    Quando informo "<usuario>" no campo Username
    E informo "<senha>" no campo Password
    E clico no botão Login
    Então o resultado do login deve ser "<resultado>"

    Exemplos:
      | usuario                  | senha         | resultado                                        |
      | standard_user            | secret_sauce  | redirecionado para a página de produtos          |
      | locked_out_user          | secret_sauce  | mensagem de usuário bloqueado exibida            |
      | performance_glitch_user  | secret_sauce  | redirecionado para a página de produtos          |
      | standard_user            | senha_errada  | mensagem de credenciais inválidas exibida        |
      | usuario_invalido         | secret_sauce  | mensagem de credenciais inválidas exibida        |