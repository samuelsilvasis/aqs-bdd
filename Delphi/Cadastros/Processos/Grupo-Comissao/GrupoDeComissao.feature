#language: pt
#GrupoDeComissao
#Delphi


Funcionalidade: Cadastro de grupos de comissões
  Como cadastrar grupos de comissões
  Eu quero gerenciar comissão dos vendedores
  Para utilizar no controle de comissão dos vendedores


@Cenario1
@Automatizar
@GrupoDeComissao
Esquema do Cenario: Cadastrar grupo de comissão com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastos"
E acessar "Grupo de comissão"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@GrupoDeComissao
Esquema do Cenario: Cadastrar grupo de comissão com nível de acesso
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastos"
E acessar "Grupo de comissão"
Quando clicar em "Adicionar"
E inserir <Nome>
E preencher "Campos disponíveis"
E clicar "Salvar"
Então grava dados
 
Exemplos:
| Nome        |
| Comissão 01 |



@Cenario3
@Automatizar
@GrupoDeComissao
Esquema do Cenario: Cadastrar comissão com o mesmo nome da comissão cadastrado
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastos"
E acessar "Grupo de comissão"
Quando clicar em "Adicionar"
E inserir <NBanco>
E preencher "Campos disponíveis"
E clicar "Salvar"
Então emite <MensagemDeRetorno>
 
Exemplos:
| Nome        | MensagemDeRetorno           |
| Comissão 01 | Campo "Nome" já cadastrado. |



@Cenario4
@Automatizar
@GrupoDeComissao
Esquema do Cenario: Imprimir informações de comissão
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastos"
E acessar "Grupo de comissão"
E "Pesquisar" comissão
Quando clicar em "Imprimir"
E exibe <ModoDeImpressao>
E selecionar "<Mostrar Coluna>"
E clicar "Ok"
Então exibe o relatório da listagem de comissão

Exemplos:
| ModoDeImpressao   |
| Listagem Retrato  |
| Listagem Paisagem |
| Ficha             |


@Cenario5
@Automatizar
@GrupoDeComissao
Cenario: Pesquisar comissão
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Grupo de comissão"
Quando clicar em "Pesquisar"
Então apresenta os comissões cadastradas



@Cenario6
@Automatizar
@GrupoDeComissao
Esquema do Cenario: Editar comissão com nível sem acesso
Dado acessar o sistema Sisloc com usuário AQS Sem acesso
E acessar com nível "Sem Acesso"
E acessar "Cadastros"
E acessar "Grupo de comissão"
E selecionar "Comissão"
Quando alterar campos disponíveis
E clicar em "Salvar"
Então apresenta a <MensagemDeRetorno>
 
 Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario7
@Automatizar
@GrupoDeComissao
Cenario: Alterar comissão
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Grupo de comissão"
E clicar em "Pesquisar"
E clicar no cadastro
Quando altera campos disponíveis
Então grava dados



@Cenario8
@Automatizar
@GrupoDeComissao
Esquema do Cenario: Excluir grupo de comissão com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Grupo de comissão"
E clicar em "Pesquisar"
E selecionar <Nome>
Quando clicar "Excluir"
E emite <MensagemDeRetorno>
Então não exclui "Comissão"
 
Exemplos:
| Nome         | MensagemDeRetorno                                      |
| Coomissão 01 | Usuário não tem permissão para executar esta operação. |



@Cenario9
@Automatizar
@GrupoDeComissao
Esquema do Cenario: Excluir comissão sem relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Grupo de comissão"
E clicar em "Pesquisar"
E selecionar <Nome>
Quando clicar "Excluir"
E emite <MensagemDeRetorno>
E clicar em "Sim"
Então exclui "Comissão"
 
Exemplos:
| Nome         | MensagemDeRetorno                             |
| Coomissão 01 | Confirma exclusão do(s) seguinte(s) item(ns)? |



@Cenario10
@Automatizar
@GrupoDeComissao
Esquema do Cenario: Excluir comissão sem relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Grupo de comissão"
E clicar em "Pesquisar"
E selecionar <Nome>
Quando clicar "Excluir"
E emite <MensagemDeRetorno>
E clicar em "Não"
Então não exclui "Comissão"
 
Exemplos:
| Nome         | MensagemDeRetorno                             |
| Coomissão 01 | Confirma exclusão do(s) seguinte(s) item(ns)? |



@Cenario11
@Automatizar
@GrupoDeComissao
Esquema do Cenario: Excluir banco com relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Grupo de comissão"
E clicar em "Pesquisar"
E selecionar <Nome>
Quando clicar "Excluir"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
Então emite <MensagemDeRetorno2>
 
Exemplos:
| Nome        | MensagemDeRetorno1                            | MensagemDeRetorno2                                                         |
| Comissão 01 | Confirma exclusão do(s) seguinte(s) item(ns)? | Registro não pode ser excluído pois está relacionado a "Agência Bancária": |