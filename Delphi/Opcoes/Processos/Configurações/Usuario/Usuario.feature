#language: pt
#Usuario
#Delphi


Funcionalidade: Cadastrar usuário do sistema
  Como cadastrar usuário para acessar o sistema
  Eu quero cadastrar usuário para utilizar o sistema
  Para utilizar as rotinas do sistema


@Cenario1
@Automatizar
@Usuario
Esquema do Cenario: Cadastrar usuário com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Opções"
E acessar "Configurações"
E acessar "Usuário"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |


@Cenario2
@Automatizar
@Usuario
Esquema do Cenario: Cadastrar usuário no sistema
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Opções"
E acessar "Configurações"
E acessar "Usuário"
Quando clicar em "Adicionar"
E preencher campos disponíveis
E apresenta a <MensagemDeSucesso>
E clicar em "Salvar"
Então grava dados

Exemplos:
| MensagemDeSucesso           |
| Cadastro salvo com sucesso. |



@Cenario3
@Automatizar
@Usuario
Esquema do Cenario: Cadastrar usuário no sistema e inserir nível de acesso
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Opções"
E acessar "Configurações"
E acessar "Usuário"
Quando clicar em "Adicionar"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E apresenta a <MensagemDeSucesso>
E clicar "Adicionar Níveis"
E inserir <Nivel>
E clicar "Ok"
Então salva nível no cadastro de usuário

Exemplos:
| MensagemDeSucesso           | Nivel         |
| Cadastro salvo com sucesso. | Administrador |



@Cenario4
@Automatizar
@Usuario
Esquema do Cenario: Cadastrar usuário no sistema e configurar limite de acréscimo e desconto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Opções"
E acessar "Configurações"
E acessar "Usuário"
Quando clicar em "Adicionar"
E preencher campos disponíveis
E clicar em "Salvar"
E apresenta a <MensagemDeSucesso>
E grava dados
E selecionar aba "Limites/Acréscimo/Desconto"
E alterar "Limite"
E clicar "Salvar"
Então salva nível no cadastro de usuário

Exemplos:
| MensagemDeSucesso           |
| Cadastro salvo com sucesso. |