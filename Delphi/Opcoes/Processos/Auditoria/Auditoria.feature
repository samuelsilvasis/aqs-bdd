#language: pt
#Auditoria
#Delphi


Funcionalidade: Auditoria de processos
  Como registar auditoria dos processos feitos no sistema
  Eu quero registrar dados de processos criados, alterados e excluídos no sistema
  Para saber registros de processos do sistema que submeteram alguma alteração


Dado acessar o sistema Sisloc com usuário Administrador


@Cenario1
@Automatizar
@Auditoria
Cenario: Consultar auditoria
E acessar "Opções"
Quando acessar "Auditoria"
E preencher campos disponíveis
E clicar em "Consultar"
Então exibe relatório de auditoria



@Cenario2
@Automatizar
@Auditoria
Esquema do Cenario: Imprimir auditoria
E acessar "Opções"
Quando acessar "Auditoria"
E preencher campos disponíveis
E clicar em "Imprimir"
E validar <DetalhamentoDasInformacoesParaORelatorio>
Então exibe relatório de auditoria

Exemplos:
| DetalhamentoDasInformacoesParaORelatorio |
| Nível 1                                  |
| Nível 2                                  |
| Nível 3                                  |
| Nível 4                                  |



@Cenario3
@Automatizar
@Auditoria
Cenario: Login auditoria
E acessar "Opções"
Quando acessar "Auditoria"
E preencher campos disponíveis
E clicar em "Login"
Então exibe relatório de usuário que fizeram login/logout



@Cenario4
@Automatizar
@Auditoria
Cenario: Fechar auditoria
E acessar "Opções"
Quando acessar "Auditoria"
E preencher campos disponíveis
E clicar em "Fechar"
Então fecha auditoria



@Cenario5
@Automatizar
@Auditoria
Esquema do Cenario: Consultar auditoria com data final maior que a data inicial
E acessar "Opções"
Quando acessar "Auditoria"
E preencher <DataInicio>
E preencher <DataFim>
E preencher campos disponíveis
E clicar em "Consultar"
Então exibe <MensagemDeRetorno>

Exemplos:
| DataInicio | DataFim    | MensagemDeRetorno                 |
| 01/04/2024 | 01/03/2024 | Data final maior que data inicial |