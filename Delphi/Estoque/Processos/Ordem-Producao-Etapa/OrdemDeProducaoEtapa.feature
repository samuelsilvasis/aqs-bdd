#language: pt
#OrdemDeProducaoEtapa
#Delphi


Funcionalidade: Cadastrar uma etapa da ordem de produção
  Como uma rotina para cadastrar as etapas da ordem de produção
  Eu quero verificar etapa da ordem de produção
  Para gerenciar em qual etapa se encontra minha ordem de produção


@Cenario1
@Automatizar
@OrdemDeProducaoEtapa
Esquema do Cenario: Cadastrar etapa ordem de produção com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Estoque"
E acessar "Ordem de produção - etapa"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@OrdemDeProducaoEtapa
Esquema do Cenario: Cadastrar etapa de ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção - etapa"
Quando clicar em "+Adicionar"
E selecionar aba "Dados"
E inserir <Etapa>
E clicar em "Salvar"
Então grava dados

Exemplos:
| Etapa |
| Teste |



@Cenario3
@Automatizar
@OrdemDeProducaoEtapa
Esquema do Cenario: Pesquisar etapa de ordem de produção no sistema
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção - etapa"
Quando clicar em "+Pesquisar"
E validar <Status>
Então apresenta cadastros

Exemplos:
| Status  |
| Ativo   |
| Inativo |



@Cenario4
@Automatizar
@OrdemDeProducaoEtapa
Esquema do Cenario: Excluir etapas da ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção - etapa"
E clicar "Pesquisar"
E selecionar <Etapa>
Quando clicar em "+Excluir"
Então exclui etapa da ordem de produção

Exemplos:
| Etapa |
| Teste |



@Cenario5
@Automatizar
@OrdemDeProducaoEtapa
Esquema do Cenario: Imprimir informações de cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção - etapa"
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



@Cenario6
@Automatizar
@OrdemDeProducaoEtapa
Cenario: Pesquisar pessoa cadastrada no sistema com a pesquisa avançada
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção - etapa"
E clicar em "Selecionar campos"
E selecionar campos disponíveis
E clicar "Ok"
E exibe os campos selecionados na "Pesquisa avançada"
E preencher dados nos campos exibidos
Quando clicar em "Pesquisar"
Então apresenta cadastros relacionado ao filtro



@Cenario7
@Automatizar
@OrdemDeProducaoEtapa
Esquema do Cenario: Editar etapa de ordem de produção com nível de acesso
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Estoque"
E acessar "Ordem de produção - etapa"
E clicar "Pesquisar"
E acessar ordem de produção
Quando "Editar" campos
Então apresenta a <MensagemDeRetorno>

Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |