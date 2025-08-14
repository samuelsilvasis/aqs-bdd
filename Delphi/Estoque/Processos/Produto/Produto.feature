#language: pt
#Produto
#Delphi


Funcionalidade: Cadastrar um produto
  Como cadastrar um produto no Sisloc
  Eu quero cadastrar um produto no Sisloc
  Para utilizar o cadastro do produto nas demais rotinas do sistema


@Cenario1
@Automatizar
@Produto
Esquema do Cenario: Cadastrar Produto com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Estoque"
E acessar "Produto"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@Produto
Esquema do Cenario: Cadastrar Produto no sistema de imobilizado ou estoque
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E preencher campo <Descricao>
E preencher campo <Grupo>
E preencher campo <Unidade>
E preencher campo <NCM>
E preencher campo <Origem>
E preencher campo <FabricacaoPropria>
E preencher campo <TipoItem>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Descricao           | Grupo      | Unidade | NCM         | Origem   | FabricacaoPropria | TipoItem                  |
| Produto Imobilizado | Elétricos  | UN      | 31114785236 | Nacional | Não               | Ativo Imobilizado         |
| Produto estoque     | Acessórios | UN      | 31114785236 | Nacional | Não               | Material de uso e consumo |



@Cenario3
@Automatizar
@Produto
Esquema do Cenario: Cadastrar pessoa sem preencher campos obrigatórios
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E preencher campo <Descricao>
E preencher campo <Grupo>
E preencher campo <Unidade>
E preencher campo <NCM>
E preencher campo <Origem>
E preencher campo <FabricacaoPropria>
E preencher campo <TipoItem>
E preencher campos disponíveis
E clicar em "Salvar"
Então emite <MensagemDeRetorno>

Exemplos:
| Descricao | Grupo      | Unidade | NCM         | Origem   | FabricacaoPropria | TipoItem                  | MensagemDeRetorno                     |
|           | Elétricos  | UN      | 31114785236 | Nacional | Não               | Ativo Imobilizado         | Campo "Descrição" deve ser informado. |
|           | Acessórios | UN      | 31114785236 | Nacional | Não               | Material de uso e consumo | Campo "Descrição" deve ser informado. |



@Cenario4
@Automatizar
@Produto
Esquema do Cenario: Cadastrar produto e cancelar
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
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
@Produto
Esquema do Cenario: Pesquisar produto cadastrado no sistema
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
Quando clicar em "Pesquisar"
E validar <Status>
Então apresenta cadastros

Exemplos:
| Status  |
| Ativo   |
| Inativo |



@Cenario6
@Automatizar
@Produto
Esquema do Cenario: Imprimir informações de cadastro de produto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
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
@Produto
Cenario: Pesquisar produto cadastrado no sistema com a pesquisa avançada
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
E clicar em "Selecionar campos"
E selecionar campos disponíveis
E clicar "Ok"
E exibe os campos selecionados na "Pesquisa avançada"
E preencher dados nos campos exibidos
Quando clicar em "Pesquisar"
Então apresenta cadastros relacionado ao filtro



@Cenario8
@Automatizar
@Produto
Esquema do Cenario: Salvar filtro de pesquisa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
E selecionar pesquisa avançada
Quando clicar "Salvar"
E inserir <NomeDoFiltro>
E clicar em "Ok"
Então salva a pesquisa inserida

Exemplos:
| NomeDoFiltro | MensagemDeRetorno                    |
| Teste        | Confirma exclusão do filtro "Teste"? |



@Cenario9
@Automatizar
@Produto
Esquema do Cenario: Carregar filtro de pesquisa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
Quando clicar "Carregar"
E clicar <NomeDoFiltro>
Então exibe resultado da pesquisa salva

Exemplos:
| NomeDoFiltro | MensagemDeRetorno                    |
| Teste        | Confirma exclusão do filtro "Teste"? |



@Cenario10
@Automatizar
@Produto
Esquema do Cenario: Remover filtro de pesquisa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
E clicar em "Carregar"
E clicar <NomeDoFiltro>
Quando clicar "Remover"
E exibe <MensagemDeRetorno>
E clicar "Sim"
Então exclui pesquisa salva

Exemplos:
| NomeDoFiltro | MensagemDeRetorno                    |
| Teste        | Confirma exclusão do filtro "Teste"? |



@Cenario11
@Automatizar
@Produto
Esquema do Cenario: Remover filtro de pesquisa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
E clicar em "Carregar"
E clicar <NomeDoFiltro>
Quando clicar "Remover"
E exibe <MensagemDeRetorno>
E clicar "Não"
Então não exclui pesquisa salva

Exemplos:
| NomeDoFiltro | MensagemDeRetorno                    |
| Teste        | Confirma exclusão do filtro "Teste"? |



@Cenario12
@Automatizar
@Produto
Esquema do Cenario: Editar descrição do cadastro de produto com nível sem acesso
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Estoque"
E acessar "Produto"
Quando clicar em "Editar"
E altear campo "Descrição"
E clicar em "Salvar"
Então apresenta a <MensagemDeRetorno>

Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario13
@Automatizar
@Produto
Esquema do Cenario: Alterar cadastro de produto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando altera campos disponíveis
Então grava dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| MensagemDeSucesso           |
| Cadastro salvo com sucesso! |



@Cenario14
@Automatizar
@Produto
Esquema do Cenario: Alterar cadastro de produto e cancelar alteração
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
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



@Cenario15
@Automatizar
@Produto
Esquema do Cenario: Alterar cadastro de produto e cancelar alteração
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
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



@Cenario16
@Automatizar
@Produto
Esquema do Cenario: Anotações no cadastro de produto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Anotações"
Quando clicar em "Adicionar"
E selecionar <Status>
E preencher campo <Assunto>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Status           | Asunto                 | MensagemDeSucesso                     |
| Anotações        | Teste anotações        | Cadastro de Pessoa salvo com sucesso! |
| Lembrete         | Teste lembrete         | Cadastro de Pessoa salvo com sucesso! |
| Pendência aberta | Teste pendência aberta | Cadastro de Pessoa salvo com sucesso! |



@Cenario17
@Automatizar
@Produto
Esquema do Cenario: Anotações no cadastro de produto sem informar campos obrigatório
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Anotações"
Quando clicar em "Adicionar"
E selecionar <Status>
E não preencher campo <Assunto>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E apresenta a <MensagemDeRetorno>

Exemplos:
| Status   | Asunto | MensagemDeRetorno                   |
| Lembrete |        | Campo "Assunto" deve ser informado. |



@Cenario18
@Automatizar
@Produto
Cenario: Contato nas anotações no cadastro de produto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Anotações"
Quando clicar em "Adicionar"
E clicar "Contato"
Então exibe contato da pessoa



@Cenario19
@Automatizar
@Produto
Esquema do Cenario: Anexos nas anotações no cadastro de produto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Anotações"
E clicar em "Adicionar"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E apresenta a <MensagemDeSucesso>
Quando clicar "Adicionar Anexo"
E selecionar o arquivo
Então grava anexo

Exemplos:
| MensagemDeSucesso                     |
| Cadastro de Pessoa salvo com sucesso! |



@Cenario20
@Automatizar
@Produto
Esquema do Cenario: Remover anexos nas anotações no cadastro de produto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Anotações"
E selecionar anotação
Quando clicar "Remover Anexo"
E emite <MensagemDeRetorno>
E clicar em "Sim"
Então remove anexo
E emite <MensagemDeSucesso>

Exemplos:
| MensagemDeRetorno                         | MensagemDeSucesso            |
| Confirma a exclusão do anexo selecionado? | Anexos removido com sucesso! |



@Cenario21
@Automatizar
@Produto
Esquema do Cenario: Remover anexos nas anotações no cadastro de produto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
E clicar em "Pesquisar"
E clicar no cadastro
E clicar em "Anotações"
E selecionar anotação
Quando clicar "Remover Anexo"
E emite <MensagemDeRetorno>
E clicar em "Não"
Então não remove anexo

Exemplos:
| MensagemDeRetorno                         |
| Confirma a exclusão do anexo selecionado? |



@Cenario22
@Automatizar
@Produto
Cenario: Marcador nas anotações no cadastro de produto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Anotações"
E selecionar anotação
Quando clicar "Marcador"
E associar o marcador
E clicar em "Aplicar alterações"
Então insere marcador



@Cenario23
@Automatizar
@Produto
Cenario: Remover marcador nas anotações no cadastro de produto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Anotações"
E selecionar anotação
E clicar no marcador
Quando "Desassociar"
Então remove marcador


@Cenario24
@Automatizar
@Produto
Esquema do Cenario: Excluir anotações no cadastro de produto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Anotações"
Quando clicar em "Excluir"
E apresenta a <MensagemDeRetorno>
E clicar em "Sim"
Então exclui anotação
E emite <MensagemDeSucesso>

Exemplos:
| MensagemDeRetorno                                                        | MensagemDeSucesso             |
| Confirma a exclusão do registro "Anotações 3418-07/03/2024 07:50-Teste"? | Anotação excluída com sucesso |



@Cenario25
@Automatizar
@Produto
Esquema do Cenario: Anotações no cadastro de produto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Anotações"
Quando clicar em "Excluir"
E apresenta a <MensagemDeRetorno>
E clicar em "Não"
Então não exclui anotação

Exemplos:
| MensagemDeRetorno                                                        |
| Confirma a exclusão do registro "Anotações 3418-07/03/2024 07:50-Teste"? |



@Cenario26
@Automatizar
@Produto
Cenario: Marcador no cadastro de produto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar "Marcador"
E associar o marcador
E clicar em "Aplicar alterações"
Então insere marcador



@Cenario27
@Automatizar
@Produto
Cenario: Remover marcador no cadastro de produto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Produto"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar no marcador
Quando "Desassociar"
Então remove marcador