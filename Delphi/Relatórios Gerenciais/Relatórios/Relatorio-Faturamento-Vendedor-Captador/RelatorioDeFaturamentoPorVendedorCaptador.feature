#language: pt
#RelatorioDeFaturamentoPorVendedorCaptador
#Delphi


Funcionalidade: Exibir resultados do relatório de faturamento por vendedor e captador
  Como exibir resultado de faturamento por vendedor ou captador
  Eu quero verificar faturamento por vendedor ou captador.
  Para exibir o resultado de faturamento


@Cenario1
@Automatizar
@RelatorioDeFaturamentoPorVendedorCaptador
Cenario: Exibir relatório de movimentação De Faturamento Por Vendedor/Captador com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Relatórios Gerenciais"
Quando acessar "Relatório de Faturamento por Vendedor/Captador"
Então não apresenta a rotina



@Cenario2
@Automatizar
@RelatorioDeFaturamentoPorVendedorCaptador
Esquema do Cenario: Exibir relatório de movimentação De Faturamento Por Vendedor/Captador com Administrador
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Relatórios Gerenciais"
Quando acessar "Relatório de Faturamento por Vendedor/Captador"
E preencher campos disponíveis
E preencher <DataIncio>
E preencher <DataFim>
E clicar "Relatório"
Então exibe resultado

Exemplos:
| DataIncio  | DataFim    |
| 01/04/2024 | 18/04/2024 |



@Cenario3
@Automatizar
@RelatorioDeFaturamentoPorVendedorCaptador
Esquema do Cenario: Exibir relatório de movimentação De Faturamento Por Vendedor/Captador com validação de data
E acessar "Relatórios Gerenciais"
Quando acessar "Relatório de Faturamento por Vendedor/Captador"
E preencher campos disponíveis
E preencher <DataIncio>
E preencher <DataFim>
E clicar "Relatório"
Então exibe <MensagemDeRetorno>

Exemplos:
| DataIncio  | DataFim    | MensagemDeRetorno                                                |
| 01/04/2024 | 18/04/2023 | "Requisição" não pode ter a data final menor que a data inicial. |



@Cenario4
@Automatizar
@RelatorioDeFaturamentoPorVendedorCaptador
Esquema do Cenario: Exibir relatório de movimentação De Faturamento Por Vendedor/Captador com listagem de CAR de devolução de compra
E acessar "Relatórios Gerenciais"
Quando acessar "Relatório de Faturamento por Vendedor/Captador"
E preencher campos disponíveis
E preencher <DataIncio>
E preencher <DataFim>
E marcar opção <ListarCarsDeDevolucaoDeCompras>
E clicar "Relatório"
Então exibe relatório

Exemplos:
| DataIncio  | DataFim    | ListarCarsDeDevolucaoDeCompras |
| 01/04/2024 | 18/04/2024 | Sim                            |