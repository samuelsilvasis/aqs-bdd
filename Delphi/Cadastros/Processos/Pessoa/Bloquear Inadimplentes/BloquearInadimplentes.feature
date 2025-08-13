#language: pt
#BloquearInadimplentes
#Delphi


Funcionalidade: Bloquear inadimplentes
  Como bloquear clientes inadimplentes de acordo com a configuração de dias por empresa
  Eu quero bloquear clientes inadimplentes em massa
  Para bloquear clientes inadimplentes em massa com determinado dias para o bloqueio


@Cenario1
@Automatizar
@BloquearInadimplentes
Esquema do Cenario: Bloquear inadimplentes com nível sem acesso
Dado acessar o sistema Sisloc com usuário SA
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Bloquear Inadimplentes"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
|Usuário não tem permissão para executar esta operação.|



@Cenario2
@Automatizar
@BloquearInadimplentesParâmetroSemDiasInformado
#Parâmentro para informar o “Dias de bloquear clientes inadimplentes fica no cadastro de "Empresa" na aba "9 - Parâmetros por Empresa"
Esquema do Cenário: Bloquear clientes inadimplentes de acordo com a configuração de dias por empresa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em <BloquearInadimplentes>
Então valida parâmetro <DiasBloqClientesInadimplentes>
Então apresenta a <MensagemDeSucesso>
E não altera clientes

Exemplos:
| DiasBloqClientesInadimplentes | Mensagem de sucesso                                                                                                                               |
| NULL                          | Não foi possível realizar o bloqueio dos clientes. O parâmetro "Quantidade de dias para bloqueio de clientes inadimplentes" não está configurado. |



@Cenario3
@Automatizar
@BloquearInadimplentesParâmetroComDiasInformado
#Parâmentro para informar o “Dias de bloquear clientes inadimplentes fica no cadastro de "Empresa" na aba "9 - Parâmetros por Empresa"
Esquema do Cenário: Bloquear clientes inadimplentes de acordo com a configuração de dias por empresa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em <BloquearInadimplentes>
Então valida parâmetro <DiasBloqClientesInadimplentes>
Então apresenta a <MensagemDeRetorno>
E clicar "Não"
E não altera status cliente "Bloqueado"

Exemplos:
| DiasBloqClientesInadimplentes | MensagemDeRetorno                                      |
| 4                             | Deseja executar o bloqueio dos clientes inadimplentes? |



@Cenario4
@Automatizar
@BloquearInadimplentesParâmetroComDiasInformado
#Parâmentro para informar o “Dias de bloquear clientes inadimplentes fica no cadastro de "Empresa" na aba "9 - Parâmetros por Empresa"
Esquema do Cenário: Bloquear clientes inadimplentes de acordo com a configuração de dias por empresa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em <BloquearInadimplentes>
Então valida parâmetro <DiasBloqClientesInadimplentes>
Então apresenta a <MensagemDeRetorno>
E clicar "Sim"
Então altera status cliente "Bloqueado"
E exibe <MensagemDeSucesso>

Exemplos:
| DiasBloqClientesInadimplentes | MensagemDeRetorno                                      | MensagemDeSucesso      |
| 4                             | Deseja executar o bloqueio dos clientes inadimplentes? | Clientes bloqueados: X |



@Cenario5
@Automatizar
@BloquearInadimplentesParâmetroComDiasInformado
#Parâmentro para informar o “Dias de bloquear clientes inadimplentes fica no cadastro de "Empresa" na aba "9 - Parâmetros por Empresa"
Esquema do Cenário: Bloquear clientes inadimplentes de acordo com a configuração de dias por empresa em apenas uma empresa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em <BloquearInadimplentes>
Então valida parâmetro <DiasBloqClientesInadimplentes>
Então apresenta a <MensagemDeRetorno>
E clicar "Sim"
Então altera status cliente "Bloqueado"
E exibe <MensagemDeSucesso>

Exemplos:
| DiasBloqClientesInadimplentes | MensagemDeRetorno                                                                                                                                                                  | MensagemDeSucesso                                          |
| 4                             | Deseja executar o bloqueio dos clientes inadimplentes? A(s) seguinte(s) empresa(s) não possui(em) cadastrado o parametro para bloqueio de clientes: -BHLOCADORA -IPATINGA -LOC. MG | Clientes bloqueados: X missão para executar esta operação. |


