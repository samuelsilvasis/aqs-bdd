#language: pt
#RelatorioPDeServicosExtras
#Delphi


Funcionalidade: Visualizar os serviços extras
  Como listar os serviços extras realizados
  Eu quero listar os serviços extras realizados
  Para utilizar para fazer o gerenciamento dos serviços extras prestado pela empresa


@Cenario1
@Automatizar
@RelatorioPDeServicosExtras
Cenario: Visualizar serviço extra sem nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Locação"
E acessar "Relatório"
Quando acessar "Relatório de Serviço Extra"
Então não exibe opção



@Cenario2
@Automatizar
@RelatorioPDeServicosExtras
Cenario: Visualizar serviço extra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Relatório"
Quando acessar "Relatório de Serviço Extra"
E preencher demais campos
E clicar "Relatório"
Então exibe relatório



@Cenario3
@Automatizar
@RelatorioPDeServicosExtras
Esquema do Cenario: Visualizar serviço extra com data base
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Relatório"
Quando acessar "Relatório de Serviço Extra"
E preencher <BaseInicio>
E preencher <BaseFim>
E preencher demais campos
E clicar "Relatório"
Então exibe relatório

Exemplos:
| BaseInicio | BaseFim     |
| 01/01/2024 | 08/05/20254 |
| 01/05/2024 |             |



@Cenario4
@Automatizar
@RelatorioPDeServicosExtras
Esquema do Cenario: Visualizar serviço extra com data base de data fim maior que data início
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Relatório"
Quando acessar "Relatório de Serviço Extra"
E preencher <BaseInicio>
E preencher <BaseFim>
E preencher demais campos
E clicar "Relatório"
Então exibe <MensagemDeRetorno>

Exemplos:
| BaseInicio | BaseFim     | MensagemDeRetorno                                          |
| 23/09/2024 | 03/05/20254 | "Base" não pode ter a data final menor que a data inicial. |