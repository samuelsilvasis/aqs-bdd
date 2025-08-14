#language: pt
#NaturezaFinanceiraCentroDeResultado
#Delphi


Funcionalidade: Natureza financeira X Centro de resultado
  Como cadastrar a natureza financeira com o centro de resultados
  Eu quero cadastrar natureza financeira para relacionar com o centro de resultados
  Para utilizar no relacionamento de natureza financeira com o centro de resultados


@Cenario1
@Automatizar
@NaturezaFinanceiraCentroDeResultado
Esquema do Cenario: Cadastrar natureza financeira x centro de resultado com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Natureza financeira X Centro de resultados"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@NaturezaFinanceiraCentroDeResultado
Esquema do Cenario: Cadastrar natureza financeira x centro de resultado.
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Natureza financeira X Centro de resultados"
Quando clicar em "Adicionar"
E selecionar <NaturezaFinanceira>
E preencher campo <CentroDeResultado>
E clicar em "Ok"
Então grava dados

Exemplos:
| NaturezaFinanceira | CentroDeResultado |
| 100000000          | 4                 |



@Cenario3
@Automatizar
@NaturezaFinanceiraCentroDeResultado
Esquema do Cenario: Cadastrar mais de uma natureza financeira x centro de resultado.
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Natureza financeira X Centro de resultados"
Quando clicar em "Adicionar"
E selecionar <NaturezaFinanceira>
E preencher campo <CentroDeResultado>
E clicar em "Ok"
Então grava dados

Exemplos:
| NaturezaFinanceira | CentroDeResultado |
| 100000000          | 4                 |
| 100000000          | 5                 |



@Cenario4
@Automatizar
@NaturezaFinanceiraCentroDeResultado
Esquema do Cenario: Cadastrar uma natureza financeira sem informar centro de resultado.
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Natureza financeira X Centro de resultados"
Quando clicar em "Adicionar"
E selecionar <NaturezaFinanceira>
E preencher campo <CentroDeResultado>
E clicar em "Ok"
Então emite <MensagemDeRetorno>
E não grava dados

Exemplos:
| NaturezaFinanceira | CentroDeResultado | MensagemDeRetorno                               |
| 100000000          | NULL              | Campo "Centro de resultado" deve ser informado. |



@Cenario5
@Automatizar
@NaturezaFinanceiraCentroDeResultado
Esquema do Cenario: Cadastrar mais de um centro de resultado sem informar a natureza financeira.
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Natureza financeira X Centro de resultados"
Quando clicar em "Adicionar"
E selecionar <NaturezaFinanceira>
E preencher campo <CentroDeResultado>
E clicar em "Ok"
Então emite <MensagemDeRetorno>
E não grava dados

Exemplos:
| NaturezaFinanceira | CentroDeResultado | MensagemDeRetorno                               |
| 100000000          | NULL              | Campo "Natureza financeira" deve ser informado. |



@Cenario6
@Automatizar
@NaturezaFinanceiraCentroDeResultado
Esquema do Cenario: Alterar natureza financeira x centro de resultado com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Natureza financeira X Centro de resultados"
Quando altear em "Natureza financeira"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario7
@Automatizar
@NaturezaFinanceiraCentroDeResultado
Esquema do Cenario: Alterar natureza financeira x centro de resultado.
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Natureza financeira X Centro de resultados"
Quando alterar <NaturezaFinanceira>
E clicar em "Ok"
Então grava dados

Exemplos:
| NaturezaFinanceira | CentroDeResultado |
| 101000000          | 5                 |



@Cenario8
@Automatizar
@NaturezaFinanceiraCentroDeResultado
Esquema do Cenario: Excluir natureza financeira x centro de resultado com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Natureza financeira X Centro de resultados"
E selecionar "Natureza financeira X Centro de resultados"
Quando clicar excluir
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario9
@Automatizar
@NaturezaFinanceiraCentroDeResultado
Cenario: Excluir um centro de resultado sem informar a natureza financeira.
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Natureza financeira X Centro de resultados"
E selecionar "Natureza Financeira X Centro de resultado"
Quando clicar em "Excluir"
E clicar em "Ok"
Então exclui dados