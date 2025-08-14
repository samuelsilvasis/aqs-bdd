#language: pt
#TipoDeVenda
#Delphi


Funcionalidade: Cadastrar tipo de venda no sistema
  Como cadastrar um tipo de venda
  Eu quero cadastrar um tipo de venda
  Para utilizar no pedido de venda


@Cenario1
@Automatizar
@TipoDeVenda
Esquema do Cenario: Cadastrar tipo de venda com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Venda"
E acessar "Tipo de venda"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@TipoDeVenda
Esquema do Cenario: Cadastrar tipo de venda no sistema
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Tipo de venda"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E preencher campo <Descricao>
E preencher campo <GeraContasAreceber>
E preencher campo <VaorUnitarioASerUtilizado>
E preencher campo <Ativo>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Descricao            | GeraContasAreceber | VaorUnitarioASerUtilizado | Ativo |
| Venda de produto     | Não                | Preço de Venda            | Sim   |
| Devolução de compras | Sim                | Preço de compra           | Não   |



@Cenario3
@Automatizar
@TipoDeVenda
Esquema do Cenario: Cadastrar tipo de venda sem preencher campos obrigatórios
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Tipo de venda"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E preencher campo <Descricao>
E preencher campo <GeraContasAreceber>
E preencher campo <VaorUnitarioASerUtilizado>
E preencher campo <Ativo>
E preencher campos disponíveis
E selecionar aba "Dados do Colaborador"
E clicar em "Salvar"
Então emite <MensagemDeRetorno>

Exemplos:
| Descricao | GeraContasAreceber | VaorUnitarioASerUtilizado | Ativo | MensagemDeRetorno                     |
|           | Não                | Preço de Venda            | Sim   | Campo "Descrição" deve ser informado. |
|           | Sim                | Preço de compra           | Não   | Campo "Descrição" deve ser informado. |



@Cenario4
@Automatizar
@TipoDeVenda
Esquema do Cenario: Cadastrar tipo de venda e cancelar edição
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Tipo de venda"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E preencher campo <Descricao>
E preencher os campos disponíveis
E clicar em "Cancelar"
E apresenta a <MensagemDeRetorno>
E clica em "SIM"
Então não grava dados

Exemplos:
| Descricao | MensagemDeRetorno                           |
| Teste AQS | Deseja cancelar a alteração deste registro? |



@Cenario5
@Automatizar
@TipoDeVenda
Esquema do Cenario: Pesquisar tipo de venda cadastrado no sistema
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Tipo de venda"
Quando clicar em "Pesquisar"
E validar <Status>
Então apresenta cadastros

Exemplos:
| Status  |
| Ativo   |
| Inativo |



@Cenario6
@Automatizar
@TipoDeVenda
Esquema do Cenario: Imprimir informações de tipo de venda
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Tipo de venda"
E "Pesquisar" cadastro
Quando clicar em "Imprimir"
E selecionar <ModoDeImpressao>
E selecionar campo "MostrarColunas"
E selecionar <MarcarDesmarcarcolunas>
E clicar "Ok"
E exibe <MensagemDeRetorno>
Então exibe o resultado

Exemplos:
| MarcarDesmarcarcolunas | ModoDeImpressao   | MensagemDeRetorno                  |
| Marcar                 | Listagem Retrato  | Alguns campos não serão mostrados. |
| Desmarcar              | Listagem Paisagem | Alguns campos não serão mostrados. |
|                        | Ficha             |                                    |



@Cenario7
@Automatizar
@TipoDeVenda
Cenario: Pesquisar tipo de venda cadastrado no sistema com a pesquisa avançada
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Tipo de venda"
E clicar em "Selecionar campos"
E selecionar campos disponíveis
E clicar "Ok"
E exibe os campos selecionados na "Pesquisa avançada"
E preencher dados nos campos exibidos
Quando clicar em "Pesquisar"
Então apresenta cadastros relacionado ao filtro



@Cenario8
@Automatizar
@TipoDeVenda
Esquema do Cenario: Editar descrição do cadastro de tipo de veda com nível sem acesso
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Venda"
E acessar "Tipo de venda"
Quando clicar em "Editar"
E altear campo "Descrição"
E clicar em "Salvar"
Então apresenta a <MensagemDeRetorno>

Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario9
@Automatizar
@TipoDeVenda
Esquema do Cenario: Alterar cadastro de tipo de venda
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Tipo de venda"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando altera campos disponíveis
Então grava dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| MensagemDeSucesso           |
| Cadastro salvo com sucesso! |



@Cenario10
@Automatizar
@TipoDeVenda
Esquema do Cenario: Alterar tipo de venda e cancelar alteração
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Tipo de venda"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E alterar <Descricao>
Quando clicar em "Cancelar"
E apresenta a <MensagemDeRetorno>
E clicar "Sim"
Então não altera dados

Exemplos:
| Descricao | MensagemDeRetorno                           |
| Teste AQS | Deseja cancelar a alteração deste registro? |



@Cenario11
@Automatizar
@TipoDeVenda
Esquema do Cenario: Alterar cadastro de tipo de venda e cancelar alteração
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Tipo de venda"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E alterar <Descricacao>
Quando clicar em "Cancelar"
E apresenta a <MensagemDeRetorno>
E clicar "Não"
Então permanecer modo edição

Exemplos:
| Descricacao | MensagemDeRetorno                           |
| Teste AQS   | Deseja cancelar a alteração deste registro? |