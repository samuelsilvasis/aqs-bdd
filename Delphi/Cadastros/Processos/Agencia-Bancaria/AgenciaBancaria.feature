#language: pt
#AgenciaBancaria
#Delphi


Funcionalidade: Cadastro de agência bancária para contas bancárias
  Como cadastrar agência bancária
  Eu quero gerenciar operações financeiras
  Para utilizar nos controles de operações financeiras do sistema


@Cenario1
@Automatizar
@AgenciaBancaria
Esquema do Cenario: Cadastrar agência bancária com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastos"
E acessar "Agência bancária"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@AgenciaBancaria
Esquema do Cenario: Cadastrar agência bancária com nível de acesso
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastos"
E acessar "Agência bancária"
Quando clicar em "Adicionar"
E selecionar <Banco> cadastrado
E inserir <NAgencia>
E inserir <Nome>
E preencher campos disponíveis
E clicar "Salvar"
Então grava dados
 
Exemplos:
| Banco | NAgencia | Nome            |
| 001   | 00001    | Banco do Brasil |



@Cenario3
@Automatizar
@AgenciaBancaria
Esquema do Cenario: Cadastrar agência bancária com número de agência já cadastrado
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastos"
E acessar "Agência bancária"
Quando clicar em "Adicionar"
E selecionar <Banco> cadastrado
E inserir <NAgencia>
E inserir <Nome>
E preencher campos disponíveis
E clicar "Salvar"
Então emite <MensagemDeRetorno>
 
Exemplos:
| Banco | NAgencia | Nome            | MensagemDeRetorno                             |
| 001   | 00001    | Banco do Brasil | Já existe este Nº de agência para este banco. |



@Cenario4
@Automatizar
@ContaBancaria
Esquema do Cenario: Imprimir informações de agência bancária
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastos"
E acessar "Agência bancária"
E "Pesquisar" agência bancária
Quando clicar em "Imprimir"
E selecionar <ModoDeImpressao>
E selecionar campos "MostrarColunas"
E selecionar <MarcarDesmarcarcolunas>
E clicar "Ok"
E exibe <MensagemDeRetorno>
Então exibe o resultado

Exemplos:
| MarcarDesmarcarcolunas | ModoDeImpressao   | MensagemDeRetorno                  |
| Marcar                 | Listagem Retrato  | Alguns campos não serão mostrados. |
| Desmarcar              | Listagem Paisagem | Alguns campos não serão mostrados. |
|                        | Ficha             |                                    |



@Cenario5
@Automatizar
@AgenciaBancaria
Cenario: Pesquisar agência bancária
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Agência bancária"
Quando clicar em "Pesquisar"
Então apresenta agência bancárias cadastradas no sistema



@Cenario6
@Automatizar
@AgenciaBancaria
Esquema do Cenario: Editar agência bancária com nível sem acesso
Dado acessar o sistema Sisloc com usuário AQS Sem acesso
E acessar com nível "Sem Acesso"
E acessar "Cadastros"
E acessar "Banco"
E acessar "Agência bancária"
Quando alterar campos disponíveis
E clicar em "Salvar"
Então apresenta a <MensagemDeRetorno>
 
 Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario7
@Automatizar
@AgenciaBancaria
Cenario: Alterar agência bancária
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Agência bancária"
E clicar em "Pesquisar"
E clicar no cadastro
Quando altera campos disponíveis
Então grava dados



@Cenario8
@Automatizar
@AgenciaBancaria
Esquema do Cenario: Excluir agência bancária com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Agência bancária"
E clicar em "Pesquisar"
E selecionar <NAgencia>
Quando clicar "Excluir"
E emite <MensagemDeRetorno>
Então não exclui "Agência bancária"
 
Exemplos:
| NAgencia | MensagemDeRetorno                                      |
| 001      | Usuário não tem permissão para executar esta operação. |



@Cenario9
@Automatizar
@AgenciaBancaria
Esquema do Cenario: Excluir agência bancária sem relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Agência bancária"
E clicar em "Pesquisar"
E selecionar <NAgencia>
Quando clicar "Excluir"
E emite <MensagemDeRetorno>
E clicar em "Sim"
Então exclui "Agência bancária"
 
Exemplos:
| NAgencia | MensagemDeRetorno                             |
| 001      | Confirma exclusão do(s) seguinte(s) item(ns)? |



@Cenario10
@Automatizar
@AgenciaBancaria
Esquema do Cenario: Excluir agência bancária sem relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Agência bancária"
E clicar em "Pesquisar"
E selecionar <NAgencia>
Quando clicar "Excluir"
E emite <MensagemDeRetorno>
E clicar em "Não"
Então não exclui "Agência bancária"
 
Exemplos:
| NAgencia | MensagemDeRetorno                             |
| 001      | Confirma exclusão do(s) seguinte(s) item(ns)? |



@Cenario11
@Automatizar
@AgenciaBancaria
Esquema do Cenario: Excluir agência bancária com relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Agência bancária"
E clicar em "Pesquisar"
E selecionar <NAgencia>
Quando clicar "Excluir"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
Então emite <MensagemDeRetorno2>
 
Exemplos:
| NAgencia | MensagemDeRetorno1                            | MensagemDeRetorno2                                              |
| 001      | Confirma exclusão do(s) seguinte(s) item(ns)? | Registro não pode ser excluído pois está relacionado a "Conta": |