#language: pt
#ContaBancaria
#Delphi


Funcionalidade: Cadastrar conta bancária
  Como cadastrar conta bancária no sistema
  Eu quero cadastrar conta bancária para o gerenciamento financeiro
  Para utilizar nas rotinas financeiras do sistema.


@Cenario1
@Automatizar
@ContaBancaria
Esquema do Cenario: Cadastrar conta bancária com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Conta bancária"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@ContaBancaria
Esquema do Cenario: Cadastrar conta bancária
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Conta bancária"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E selecionar <BancoAgencia>
E preencher campo <NConta>
E preencher campo <Nome>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| BancoAgencia | NConta | Nome            |
| 001          | 123456 | Banco do Brasil |



@Cenario3
@Automatizar
@ContaBancaria
Esquema do Cenario: Cadastrar conta bancária e alterar configuração de boletos
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Conta bancária"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E selecionar <BancoAgencia>
E preencher campo <NConta>
E preencher campo <Nome>
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E selecionar aba "Configuração Boleto"
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| BancoAgencia | NConta | Nome            |
| 001          | 123456 | Banco do Brasil |



@Cenario4
@Automatizar
@ContaBancaria
Esquema do Cenario: Cadastrar conta bancária e validação da configuração de integração bancária
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Conta bancária"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E selecionar <BancoAgencia>
E preencher campo <NConta>
E preencher campo <Nome>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E não exibe aba "Integração Bancária"

Exemplos:
| BancoAgencia | NConta | Nome            |
| 001          | 123456 | Banco do Brasil |



@Cenario5
@Automatizar
@ContaBancaria
Esquema do Cenario: Cadastrar conta bancária e validação da configuração de integração bancária
Dado acessar o sistema Sisloc com usuário Perfil
E acessar "Cadastros"
E acessar "Conta bancária"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E selecionar <BancoAgencia>
E preencher campo <NConta>
E preencher campo <Nome>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E exibe aba "Integração Bancária"

Exemplos:
| BancoAgencia | NConta | Nome            |
| 001          | 123456 | Banco do Brasil |



@Cenario6
@Automatizar
@ContaBancaria
Esquema do Cenario: Cadastrar conta bancária e configuração de integração bancária
Dado acessar o sistema Sisloc com usuário Perfil
E acessar "Cadastros"
E acessar "Conta bancária"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E selecionar <BancoAgencia>
E preencher campo <NConta>
E preencher campo <Nome>
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E selecionar aba "Integração Bancária"
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| BancoAgencia | NConta | Nome            |
| 001          | 123456 | Banco do Brasil |



@Cenario7
@Automatizar
@ContaBancaria
Esquema do Cenario: Cadastrar conta bancária e configuração de integração bancária
Dado acessar o sistema Sisloc com usuário Perfil
E acessar "Cadastros"
E acessar "Conta bancária"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E selecionar <BancoAgencia>
E preencher campo <NConta>
E preencher campo <Nome>
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E apresenta a <MensagemDeSucesso>
E selecionar aba "Integração Bancária"
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| BancoAgencia | NConta | Nome            | MensagemDeSucesso                 |
| 001          | 123456 | Banco do Brasil | Conta bancário salvo com sucesso! |



@Cenario8
@Automatizar
@ContaBancaria
Esquema do Cenario: Imprimir informações de conta bancária
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Conta bancária"
E "Pesquisar" conta bancária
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



@Cenario9
@Automatizar
@ContaBancaria
Esquema do Cenario: Pesquisar conta bancária
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Conta bancária"
Quando clicar em "Pesquisar"
E validar <Status>
Então apresenta conta bancárias

Exemplos:
| Status  |
| Inativo |
| Ativo   |



@Cenario10
@Automatizar
@ContaBancaria
Esquema do Cenario: Editar conta bancária com nível sem acesso
Dado acessar o sistema Sisloc com usuário AQS Sem acesso
E acessar com nível "Sem Acesso"
E acessar "Cadastros"
E acessar "Conta bancária"
E clicar em "Pesquisar"
E selecionar "Conta bancária"
Quando alterar campos disponíveis
E clicar em "Salvar"
Então apresenta a <MensagemDeRetorno>
 
 Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario11
@Automatizar
@ContaBancaria
Cenario: Alterar conta bancária
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Conta bancária"
E clicar em "Pesquisar"
E clicar no cadastro
Quando altera campos disponíveis
Então grava dados



@Cenario12
@Automatizar
@ContaBancaria
Esquema do Cenario: Excluir conta bancária com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Conta bancária"
E clicar em "Pesquisar"
E selecionar <ID>
Quando excluir "Conta bancária"
E emite <MensagemDeRetorno>
Então não exclui "Conta bancária"
 
Exemplos:
| ID | MensagemDeRetorno                                      |
| 1  | Usuário não tem permissão para executar esta operação. |



@Cenario13
@Automatizar
@ContaBancaria
Esquema do Cenario: Excluir conta bancária sem relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Conta bancária"
E clicar em "Pesquisar"
E selecionar <ID>
Quando excluir "Conta bancária"
E emite <MensagemDeRetorno>
E clicar "Sim"
Então exclui "Conta bancária"

Exemplos:
| ID | MensagemDeRetorno                              |
| 17 | Confirma a exclusão do registro "Conta Teste"? |



@Cenario14
@Automatizar
@ContaBancaria
Esquema do Cenario: Excluir conta bancária sem relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Conta bancária"
E clicar em "Pesquisar"
E selecionar <ID>
Quando excluir "Conta bancária"
E emite <MensagemDeRetorno>
E clicar "Não"
Então não exclui "Conta bancária"

Exemplos:
| ID | MensagemDeRetorno                              |
| 17 | Confirma a exclusão do registro "Conta Teste"? |


@Cenario15
@Automatizar
@ContaBancaria
Esquema do Cenario: Excluir conta bancária com relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Conta bancária"
E clicar em "Pesquisar"
E selecionar <ID>
Quando excluir "Conta bancária"
E emite <MensagemDeRetorno1>
E clicar "Sim"
E emite <MensagemDeRetorno2>
Então não exclui "Conta bancária"

Exemplos:
| ID | MensagemDeRetorno1                             | MensagemDeRetorno2                                                         |
| 17 | Confirma a exclusão do registro "Conta Teste"? | Registro não pode ser excluído pois está relacionado a "Tipo de Cobrança": |