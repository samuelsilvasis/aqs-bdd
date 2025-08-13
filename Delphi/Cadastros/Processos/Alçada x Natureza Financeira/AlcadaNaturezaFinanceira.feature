#language: pt
#AlcadaNaturezaFinanceira
#Delphi


Funcionalidade: Cadastro de alçada com natureza financeira
  Como cadastrar alçada relacionada a natureza financeira
  Eu quero relacionar alçada com natureza financeira
  Para utilizar durante a classificação financeira dos títulos de CAP gerados do pedido de compra


@Cenario1
@Automatizar
@AlcadaNaturezaFinanceira
Esquema do Cenario: Cadastrar alçada e natureza financeira com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Tesouraria"
E acessar "Classificação Financeira"
E acessar "Alçada X Natureza financeira"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@AlcadaNaturezaFinanceira
Esquema do Cenario: Cadastrar alçada e natureza financeira
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Tesouraria"
E acessar "Classificação Financeira"
E acessar "Alçada X Natureza financeira"
Quando clicar em "Adicionar"
E selecionar <Alcada>
E selecionar <NaturezaFinanceira>
E clicar "Ok"
Então grava dados
 
Exemplos:
| Alcada                 | NaturezaFinanceira |
| Compra produto/serviço | 1.00.00.0000       |



@Cenario3
@Automatizar
@AlcadaNaturezaFinanceira
Esquema do Cenario: Excluir alçada e natureza financeira
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Tesouraria"
E acessar "Classificação Financeira"
E acessar "Alçada X Natureza financeira"
E selecionar <Alcada>
E selecionar <NaturezaFinanceira>
Quando clicar em "Excluir"
E clicar "Ok"
Então grava dados
 
Exemplos:
| Alcada                 | NaturezaFinanceira |
| Compra produto/serviço | 1.00.00.0000       |



@Cenario4
@Automatizar
@AlcadaNaturezaFinanceira
Esquema do Cenario: Inserir alçada sem a natureza financeira
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Tesouraria"
E acessar "Classificação Financeira"
E acessar "Alçada X Natureza financeira"
Quando clicar em "Adicionar"
E selecionar <Alcada>
E selecionar <NaturezaFinanceira>
E clicar "Ok"
Então emite <MensagemDeRetorno>
 
Exemplos:
| Alcada                 | NaturezaFinanceira | MensagemDeRetorno                               |
| Compra produto/serviço |                    | Campo "Natureza financeira" deve ser informado. |



@Cenario5
@Automatizar
@AlcadaNaturezaFinanceira
Esquema do Cenario: Inserir natureza financeira sem a natureza financeira
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Tesouraria"
E acessar "Classificação Financeira"
E acessar "Alçada X Natureza financeira"
Quando clicar em "Adicionar"
E selecionar <Alcada>
E selecionar <NaturezaFinanceira>
E clicar "Ok"
Então emite <MensagemDeRetorno>
 
Exemplos:
| Alcada | NaturezaFinanceira | MensagemDeRetorno                 |
|        | 1.00.00.0000       | Campo Alçada" deve ser informado. |



@Cenario6
@Automatizar
@AlcadaNaturezaFinanceira
Esquema do Cenario: Inserir duas alçadas e duas natureza financeira iguais
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Tesouraria"
E acessar "Classificação Financeira"
E acessar "Alçada X Natureza financeira"
Quando clicar em "Adicionar"
E selecionar <Alcada>
E selecionar <NaturezaFinanceira>
E clicar "Ok"
Então emite <MensagemDeRetorno>
 
Exemplos:
| Alcada                 | NaturezaFinanceira | MensagemDeRetorno                                        |
| Compra produto/serviço | 1.00.00.0000       |                                                          |
| Compra produto/serviço | 1.00.00.0000       | "Alçada,Natureza financeira" com valores já cadastrados. |



@Cenario7
@Automatizar
@AlcadaNaturezaFinanceira
Esquema do Cenario: Adicionar alçada e natureza financeira cancelando a tela
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Tesouraria"
E acessar "Classificação Financeira"
E acessar "Alçada X Natureza financeira"
Quando clicar em "Adicionar"
E selecionar <Alcada>
E selecionar <NaturezaFinanceira>
E clicar "Cancelar"
Então fecha a tela e não salva os dados
 
Exemplos:
| Alcada                 | NaturezaFinanceira |
| Compra produto/serviço | 1.00.00.0000       |



@Cenario8
@Automatizar
@AlcadaNaturezaFinanceira
Esquema do Cenario: Excluir alçada e natureza financeira cancelando a tela
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Tesouraria"
E acessar "Classificação Financeira"
E acessar "Alçada X Natureza financeira"
E selecionar <Alcada>
E selecionar <NaturezaFinanceira>
Quando clicar em "Excluir"
E clicar "Cancelar"
Então fecha a tela e não salva os dados
 
Exemplos:
| Alcada                 | NaturezaFinanceira |
| Compra produto/serviço | 1.00.00.0000       |