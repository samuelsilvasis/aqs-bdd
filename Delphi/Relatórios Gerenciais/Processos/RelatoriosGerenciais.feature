#language: pt
#RelatoriosGerenciais
#Delphi


Funcionalidade: Gerar relatórios 
  Como um usuário do Sisloc 
  Eu quero gerara relatório dos processos do Sistema 
  Para utilizar no gerenciamento 


@Cenario01
@Manual
@RelatoriosGerenciais
Esquema do Cenario: Monitorar atividades 
Dado que esteja logado no Sisloc com usuário com acesso a relatórios 
E acessar "Relatórios Gerenciais"
E acessar "Pedido de venda"
E selecionar "Processos"
Quando clicar "Monitorar Atividades - Rotas"
Então  exibe atividade
E exibe <StatusAtividade>
E exibe <RetornoIntegracao>
E exibe <Origem>
E exibe <Numero>
E exibe <Cliente>
E exibe <Enedereco>

Exemplos:
| StatusAtividade | RetornoIntegracao                          | Origem | Numero | Cliente | Enedereco      |
| Verde           | OK                                         | REM    | 123    | AQS     | teste endereço |
| Vermelho        | Erro na criação da atividade "Retorno API" | OM     | 123    | AQS     | teste endereço |



@Cenario02
@Manual
@RelatoriosGerenciais
Esquema do Cenario: Estornar programação 
Dado que esteja logado no Sisloc com usuário com acesso a relatórios 
E acessar "Relatórios Gerenciais"
E acessar "Pedido de venda"
E selecionar "Processos"
E esteja com registro criado
Quando clicar "Estornar Programação" na <Origem>
Então  exclui regsitro da tela Monitorar Atividades

Exemplos:
| Origem |
| OM     |



@Cenario03
@Manual
@RelatoriosGerenciais
Esquema do Cenario: Visualizar Rota
Dado que esteja logado no Sisloc com usuário com acesso a relatórios 
E acessar "Relatórios Gerenciais"
E acessar "Pedido de venda"
E selecionar "Processos"
E clicar "Monitorar Atividades - Rotas"
E clicar no registro
Quando clicar "Visualizar Rota"
Então  exibe atividade
E exibe <StatusAtividade>
E exibe <StatusRota>
E exibe <Executor>
E exibe <DataPrevistaInicio>
E exibe <DataPrevistaFim>

Exemplos:
| StatusAtividade | StatusRota | Rota      | Executor | DataPrevistaInicio | DataPrevistaFim |
| Pendente        | Prevista   | teste aqs | aqs      | 07/05/2024         | 07/05/2024      |

