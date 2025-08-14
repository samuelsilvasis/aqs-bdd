#language: pt
#CadastroDeNaturezaFinanceira
#Delphi


Funcionalidade: Classificação de Natureza Financeira
  Como cadastrar classificações de natureza financeira
  Eu quero cadastrar classificação de natureza financeira para classificação de títulos financeiros
  Para utilizar na classificação de natureza financeira


@Cenario1
@Automatizar
@ClassificacaoDeNaturezaFinanceira
Esquema do Cenario: Cadastrar classificação de natureza financeira com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Classificação de natureza financeira"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@ClassificacaoDeNaturezaFinanceira
Esquema do Cenario: Cadastrar classificação de natureza financeira
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Classificação de natureza financeira"
Quando clicar em "Adicionar"
E preencher <Descricao>
E preencher campo <Tipo>
E clicar em "Ok"
Então grava dados e exibe <MensagemDeSucesso>

Exemplos:
| Descricao | Tipo    | <MensagemDeSucesso>            |
| Receita   | Crédito | Cadastro realizado com sucesso |
| Despesa   | Débito  | Cadastro realizado com sucesso |



@Cenario3
@Automatizar
@ClassificacaoDeNaturezaFinanceira
Esquema do Cenario: Cadastrar classificação de natureza financeira sem informar descrição
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Classificação de natureza financeira"
Quando clicar em "Adicionar"
E preencher <Descricao>
E preencher campo <Tipo>
E clicar em "Ok"
Então emite <MensagemDeRetorno>

Exemplos:
| Descricao | Tipo    | MensagemDeRetorno                     |
|           | Crédito | Campo "Descrição" deve ser informado. |



@Cenario4
@Automatizar
@ClassificacaoDeNaturezaFinanceira
Esquema do Cenario: Cadastrar classificação de natureza financeira sem informar tipo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Classificação de natureza financeira"
Quando clicar em "Adicionar"
E preencher <Descricao>
E preencher campo <Tipo>
E clicar em "Ok"
Então emite <MensagemDeRetorno>

Exemplos:
| Descricao | Tipo | MensagemDeRetorno                |
| Receita   |      | Campo "Tipo" deve ser informado. |



@Cenario6
@Automatizar
@ClassificacaoDeNaturezaFinanceira
Esquema do Cenario: Alterar classificação de natureza financeira com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Classificação de natureza financeira"
E clicar em "Pesquisar"
E clicar "Natureza financeira"
Quando alterar "Natureza financeira"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario7
@Automatizar
@ClassificacaoDeNaturezaFinanceira
Esquema do Cenario: Alterar classificação de natureza financeira
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Classificação de natureza financeira"
Quando clicar em "Pesquisar"
E exibir "Natureza financeira"
E clicar <ID>
E alterar campo <Tipo>
E clicar em "Ok"
Então grava dados e exibe <MensagemDeSucesso>

Exemplos:
| ID | Tipo    | MensagemDeSucesso             |
| 1  | Crédito | Cadastro alterado com sucesso |



@Cenario8
@Automatizar
@ClassificacaoDeNaturezaFinanceira
Esquema do Cenario: Excluir cadastro natureza financeira com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Classificação de natureza financeira"
Quando clicar em "Pesquisar"
E exibir "Natureza financeira"
E selecionar "Natureza financeira"
Quando clicar excluir
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario9
@Automatizar
@ClassificacaoDeNaturezaFinanceira
Esquema do Cenario: Excluir cadastro natureza financeira
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Classificação de natureza financeira"
Quando clicar em "Pesquisar"
E exibir "Natureza financeira"
E clicar <ID>
Quando clicar excluir
Então exibe <MensagemDeRetorno>
E clicar "Sim" e exibe <MensagemDeSucesso>
 
Exemplos:
| ID | MensagemDeRetorno                                                               | MensagemDeSucesso                         |
| 1  | Confirma a exclusão do registro "Classificação de Naturezas Financeiras Teste"? | Natureza financeira excluída com sucesso! |



@Cenario10
@Automatizar
@ClassificacaoDeNaturezaFinanceira
Esquema do Cenario: Excluir cadastro natureza financeira
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Classificação de natureza financeira"
Quando clicar em "Pesquisar"
E exibir "Natureza financeira"
E clicar <ID>
Quando clicar excluir
Então exibe <MensagemDeRetorno>
E clicar "Não" e não exclui a natureza financeira
 
Exemplos:
| ID | MensagemDeRetorno                                                               |
| 1  | Confirma a exclusão do registro "Classificação de Naturezas Financeiras Teste"? |



@Cenario11
@Automatizar
@ClassificacaoDeNaturezaFinanceira
Esquema do Cenario: Excluir cadastro natureza financeira com relacionamento
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Classificação de natureza financeira"
Quando clicar em "Pesquisar"
E exibir "Natureza financeira"
E clicar <ID>
Quando clicar excluir
E exibe <MensagemDeRetorno>
E clicar "Sim"
Então exibe <MensagemDeSucesso>
 
Exemplos:
| ID | MensagemDeRetorno                                                               | MensagemDeSucesso                                                             |
| 1  | Confirma a exclusão do registro "Classificação de Naturezas Financeiras Teste"? | Registro não pode ser excluído pois está relacionado a "Natureza Financeira": |




@Cenario12
@Automatizar
@ContaBancaria
Esquema do Cenario: Pesquisar natureza financeira
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Classificação de natureza financeira"
Quando clicar em "Pesquisar"
E validar <Status>
E validar <Tipo>
Então apresenta natureza financeira

Exemplos:
| Status  | Tipo    |
| Inativo | Crédito |
| Ativo   | Débito  |



@Cenario13
@Automatizar
@ContaBancaria
Esquema do Cenario: Imprimir informações de natureza financeira
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Classificação de natureza financeira"
E "Pesquisar" natureza financeira
Quando clicar em "Imprimir"
E selecionar <ModoDeImpressao>
E selecionar campos "MostrarColunas"
E selecionar <MarcarDesmarcarcolunas>
E clicar "Ok"
E exibe <MensagemDeRetorno>
Então exibe o resultado

Exemplos:
| MarcarDesmarcarcolunas | ModoDeImpressao   |
| Marcar                 | Listagem Retrato  |
| Desmarcar              | Listagem Paisagem |
|                        | Ficha             |