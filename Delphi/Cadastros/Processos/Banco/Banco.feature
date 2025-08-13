#language: pt
#Banco
#Delphi


Funcionalidade: Cadastro de banco para contas bancárias
  Como cadastrar bancos
  Eu quero gerenciar operações financeiras
  Para utilizar nos controles de operações financeiras do sistema


@Cenario1
@Automatizar
@Banco
Esquema do Cenario: Cadastrar banco com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastos"
E acessar "Banco"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@Banco
Esquema do Cenario: Cadastrar banco com nível de acesso
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastos"
E acessar "Banco"
Quando clicar em "Adicionar"
E inserir <NBanco>
E inserir <Nome>
E preencher "Campos disponíveis"
E clicar "Salvar"
Então grava dados
 
Exemplos:
| NBanco | Nome            |
| 001    | Banco do Brasil |



@Cenario3
@Automatizar
@Banco
Esquema do Cenario: Cadastrar banco com número de banco já cadastrado
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastos"
E acessar "Banco"
Quando clicar em "Adicionar"
E inserir <NBanco>
E inserir <Nome>
E preencher "Campos disponíveis"
E clicar "Salvar"
Então emite <MensagemDeRetorno>
 
Exemplos:
| NBanco | Nome            | MensagemDeRetorno                          |
| 001    | Banco do Brasil | Já existe este número de banco cadastrado. |



@Cenario4
@Automatizar
@Banco
Cenario: Imprimir informações de banco
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastos"
E acessar "Banco"
E "Pesquisar" banco
Quando clicar em "Imprimir"
Então exibe o relatório da listagem de bancos



@Cenario5
@Automatizar
@Banco
Cenario: Pesquisar banco
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Banco"
Quando clicar em "Pesquisar"
Então apresenta os bancos cadastrados



@Cenario6
@Automatizar
@Banco
Esquema do Cenario: Editar banco com nível sem acesso
Dado acessar o sistema Sisloc com usuário AQS Sem acesso
E acessar com nível "Sem Acesso"
E acessar "Cadastros"
E acessar "Banco"
E selecionar "Banco"
Quando alterar campos disponíveis
E clicar em "Salvar"
Então apresenta a <MensagemDeRetorno>
 
 Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario7
@Automatizar
@Banco
Cenario: Alterar banco
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Banco"
E clicar em "Pesquisar"
E clicar no cadastro
Quando altera campos disponíveis
Então grava dados



@Cenario8
@Automatizar
@Banco
Esquema do Cenario: Excluir banco com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Banco"
E clicar em "Pesquisar"
E selecionar <NBanco>
Quando clicar "Excluir"
E emite <MensagemDeRetorno>
Então não exclui "Banco"
 
Exemplos:
| NBanco | MensagemDeRetorno                                      |
| 001    | Usuário não tem permissão para executar esta operação. |



@Cenario9
@Automatizar
@Banco
Esquema do Cenario: Excluir banco sem relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Banco"
E clicar em "Pesquisar"
E selecionar <NBanco>
Quando clicar "Excluir"
E emite <MensagemDeRetorno>
E clicar em "Sim"
Então exclui "Banco"
 
Exemplos:
| NBanco | MensagemDeRetorno                             |
| 001    | Confirma exclusão do(s) seguinte(s) item(ns)? |



@Cenario10
@Automatizar
@Banco
Esquema do Cenario: Excluir banco sem relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Banco"
E clicar em "Pesquisar"
E selecionar <NBanco>
Quando clicar "Excluir"
E emite <MensagemDeRetorno>
E clicar em "Não"
Então não exclui "Banco"
 
Exemplos:
| NBanco | MensagemDeRetorno                             |
| 001    | Confirma exclusão do(s) seguinte(s) item(ns)? |



@Cenario11
@Automatizar
@Banco
Esquema do Cenario: Excluir banco com relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Banco"
E clicar em "Pesquisar"
E selecionar <NBanco>
Quando clicar "Excluir"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
Então emite <MensagemDeRetorno2>
 
Exemplos:
| NBanco | MensagemDeRetorno1                            | MensagemDeRetorno2                                                         |
| 001    | Confirma exclusão do(s) seguinte(s) item(ns)? | Registro não pode ser excluído pois está relacionado a "Agência Bancária": |