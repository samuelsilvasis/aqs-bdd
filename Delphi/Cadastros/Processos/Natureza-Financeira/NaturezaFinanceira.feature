#language: pt
#NaturezaFinanceira
#Delphi


Funcionalidade: Cadastrar natureza financeira
  Como cadastrar natureza financeira no sistema
  Eu quero cadastrar natureza financeira para gerenciamento de financeiro
  Para utilizar nas rotinas financeiras do sistema.


@Cenario1
@Automatizar
@NaturezaFinanceira
Esquema do Cenario: Cadastrar natureza financeira com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Natureza financeira"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@NaturezaFinanceira
Esquema do Cenario: Cadastrar natureza financeira
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Natureza financeira"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E selecionar <Numero>
E preencher campo <Descricao>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Numero    | Descricao | MensagemDeSucesso                      |
| 101010001 | Venda     | Natureza financeira salvo com sucesso! |



@Cenario3
@Automatizar
@NaturezaFinanceira
Esquema do Cenario: Cadastrar natureza financeira e faz alteração
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Natureza financeira"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E selecionar <Numero>
E preencher campo <Descricao>
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E apresenta a <MensagemDeSucesso1>
E alterar campos disponíveis
E clicar em "Salvar"
Então apresenta <MensagemDeSucesso2>

Exemplos:
| Numero    | Descricao | MensagemDeSucesso1                     | MensagemDeSucesso2            |
| 101010001 | Venda     | Natureza financeira salvo com sucesso! | Cadastro alterado com sucesso |



@Cenario4
@Automatizar
@NaturezaFinanceira
Esquema do Cenario: Imprimir informações da natureza financeira
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Natureza financeira"
E "Pesquisar" natureza financeira
Quando clicar em "Imprimir"
E selecionar <StatusDasNaturezas>
E clicar "Ok"
Então exibe o resultado

Exemplos:
| StatusDasNaturezas |
| Ativas             |
| Inativas           |
|                    |



@Cenario5
@Automatizar
@NaturezaFinanceira
Esquema do Cenario: Pesquisar natureza financeira através de status
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Natureza financeira"
Quando clicar em "Pesquisar"
E validar <Status>
Então apresenta natureza financeira

Exemplos:
| Status  |
| Inativo |
| Ativo   |



@Cenario6
@Automatizar
@NaturezaFinanceira
Esquema do Cenario: Editar natureza financeira com nível sem acesso
Dado acessar o sistema Sisloc com usuário AQS Sem acesso
E acessar com nível "Sem Acesso"
E acessar "Cadastros"
E acessar "Natureza financeira"
E clicar em "Pesquisar"
E selecionar "Natureza financeira"
Quando alterar campos disponíveis
E clicar em "Salvar"
Então apresenta a <MensagemDeRetorno>
 
 Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario7
@Automatizar
@NaturezaFinanceira
Esquema do Cenario: Excluir natureza financeira com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Natureza financeira"
E clicar em "Pesquisar"
Quando excluir "Natureza financeira"
E emite <MensagemDeRetorno>
Então não exclui "Natureza financeira"
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario8
@Automatizar
@NaturezaFinanceira
Esquema do Cenario: Excluir natureza financeira sem relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Natureza financeira"
E clicar em "Pesquisar"
E selecionar <ID>
Quando excluir "Natureza financeira"
E emite <MensagemDeRetorno>
E clicar "Sim"
Então exclui "Natureza financeira"
E apresenta a <MensagemDeSucesso>

Exemplos:
| ID | MensagemDeRetorno                              | MensagemDeSucesso              |
| 17 | Confirma exclusão do(s) seguinte(s) item(ns)? 17| Cadastro excluido com sucesso! |



@Cenario9
@Automatizar
@NaturezaFinanceira
Esquema do Cenario: Excluir Natureza financeira sem relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Natureza financeira"
E clicar em "Pesquisar"
E selecionar <ID>
Quando excluir "Natureza financeira"
E emite <MensagemDeRetorno>
E clicar "Não"
Então não exclui "Natureza financeira"

Exemplos:
| ID | MensagemDeRetorno                                |
| 17 | Confirma exclusão do(s) seguinte(s) item(ns)? 17 |


@Cenario10
@Automatizar
@NaturezaFinanceira
Esquema do Cenario: Excluir conta bancária com relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Natureza financeira"
E clicar em "Pesquisar"
E selecionar <ID>
Quando excluir "Natureza financeira"
E emite <MensagemDeRetorno1>
E clicar "Sim"
E emite <MensagemDeRetorno2>
Então não exclui "Natureza financeira"

Exemplos:
| ID | MensagemDeRetorno1                               | MensagemDeRetorno2                                                                                                                                                                              |
| 17 | Confirma exclusão do(s) seguinte(s) item(ns)? 17 | Natureza de operação vinculada ao rateio automático: "Teste automática". Para excluir acesse "Teste automática" em "Cadastros\Rateio automático" e retire o vínculo com a Natureza de Operação. |




@Cenario11
@Automatizar
@NaturezaFinanceira
Esquema do Cenario: Excluir conta bancária pai com relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Natureza financeira"
E clicar em "Pesquisar"
E selecionar <ID>
Quando excluir "Natureza financeira"
E emite <MensagemDeRetorno1>
E clicar "Sim"
E emite <MensagemDeRetorno2>
Então não exclui "Natureza financeira"

Exemplos:
| ID | MensagemDeRetorno1                               | MensagemDeRetorno2                                            |
| 15 | Confirma exclusão do(s) seguinte(s) item(ns)? 15 | Existe grupo para este tipo de conta. Exclusão não permitida. |



@Cenario12
@Automatizar
@NaturezaFinanceira
Esquema do Cenario: Cadastrar natureza financeira
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Conta bancária"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E selecionar <Numero>
E preencher campo <Descricao>
E preencher campos disponíveis
E clicar em "Salvar"
Então não grava dados
E apresenta a <MensagemDeRetorno>

Exemplos:
| Numero    | Descricao | MensagemDeRetorno             |
| aaaaabbbb | Venda     | Tipo da conta está incorreto. |