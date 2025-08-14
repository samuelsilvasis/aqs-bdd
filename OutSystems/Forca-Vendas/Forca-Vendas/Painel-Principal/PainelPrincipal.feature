#language: pt
#PainelPrincipal
#ForçaDeVendas


Funcionalidade: Exibir processos em andamento 
  Como um usuário do Força de Vendas WEB 
  Eu quero gerenciar os prcedimentos em andamento 
  Para ter controle das terefas


Dado esteja logado no Força de Vendas


@Cenario1
@Automatizar
@PainelPrincipal
Esquema do Cenario: Selecionar processos por períodos 
E selecionar <Empresa>
E clicar em "Força de Vendas"    
Quando selecionar <Periodo>
Entao apresenta processos do período

Exemplos:
| Empresa | Periodo   |
| MATRIZ  | Hoje      |
| MATRIZ  | Mês Atual |
| MATRIZ  | Ano Atual |



@Cenario2
@Automatizar
@PainelPrincipal
Esquema do Cenario: Visualizar processos por data 
E selecionar <Empresa>
E clicar em "Força de Vendas"  
Quando clicar "Período"
E selecionar <DataDe>
E selecionar <DataAte>
Entao apresenta processos por data

Exemplos:
| Empresa | DataDe     | DataAte    |
| MATRIZ  | 01/03/2024 | 25/03/2024 |



@Cenario3
@Automatizar
@PainelPrincipal
Esquema do Cenario: Visualizar processos por empresa
E selecionar <Empresa>
E clicar em "Força de Vendas"
E selecionar <Periodo>
Quando selecionar <FiltroEmpresa>
Entao apresenta processos filtrados

Exemplos:
| Empresa | Periodo   | FiltroEmpresa |
| MATRIZ  | Mês Atual | Ipatinga      |
| MATRIZ  | Mês Atual | Todas         |



@Cenario4
@Automatizar
@PainelPrincipal
Esquema do Cenario: Abrir processos  
E selecionar <Empresa>
E clicar em "Força de Vendas"
E selecionar <Periodo>
Quando clicar em um <Processo>  
Entao abre registros do processo

Exemplos:
| Empresa | Periodo   | Processo                 |
| MATRIZ  | Mês Atual | Prospecções a Qualificar |
| MATRIZ  | Mês Atual | Propostas conquistadas   |



@Cenario5
@Automatizar
@PainelPrincipal
Esquema do Cenario: Qualificar prospecção pelo painel
E selecionar <Empresa>
E clicar em "Força de Vendas"
E selecionar <Periodo>
E clicar em um <Processo>
E clicar "Seta" em um registro 
Quando clicar "Qualificar"
E clicar "Apenas qualificar"
Entao qualifica prospecção 
E abre cadastro da conta 

Exemplos:
| Empresa | Periodo   | Processo                 |
| MATRIZ  | Mês Atual | Prospecções a Qualificar |



@Cenario6
@Automatizar
@PainelPrincipal
Esquema do Cenario: Desqualificar prospecção pelo painel
E selecionar <Empresa>
E clicar em "Força de Vendas"
E selecionar <Periodo>
E clicar em um <Processo>
E clicar "Seta" em um registro 
Quando clicar "Desqualificar"
E preencher os dados 
E clicar "Salvar"
Entao desqualifica prospecção 

Exemplos:
| Empresa | Periodo   | Processo                 |
| MATRIZ  | Mês Atual | Prospecções a Qualificar |



@Cenario7
@Automatizar
@PainelPrincipal
Esquema do Cenario: Gerar proposta da oportunidade pelo painel
E selecionar <Empresa>
E clicar em "Força de Vendas"
E selecionar <Periodo>
E clicar em um <Processo>
E clicar "Seta" em um registro 
Quando clicar "Gerar Proposta"
Entao tela de cadastro de proposta 

Exemplos:
| Empresa | Periodo   | Processo                  |
| MATRIZ  | Mês Atual | Oportunidade sem proposta |



@Cenario8
@Automatizar
@PainelPrincipal
Esquema do Cenario: Definir perda da oportunidade pelo painel 
E selecionar <Empresa>
E clicar em "Força de Vendas"
E selecionar <Periodo>
E clicar em um <Processo>
E clicar "Seta" em um registro 
Quando clicar "Oportunidade Perdida"
E preencher os dados 
E clicar "Salvar"
Entao define oportunidade perdida
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Periodo   | Processos                 | MensagemDeSucesso                                |
| MATRIZ  | Mês Atual | Oportunidade sem proposta | "Oportunidade Perdida" concluído(a) com sucesso. |



@Cenario9
@Automatizar
@PainelPrincipal
Esquema do Cenario: Editar atividade pelo painel
E selecionar <Empresa>
E clicar em "Força de Vendas"
E selecionar <Periodo>
E clicar em um <Atividade>
Quando clicar "Editar" em um registro
E preencher os dados
E clicar "Salvar" 
Entao grava os dados 

Exemplos:
| Empresa | Periodo   | Atividade             |
| MATRIZ  | Mês Atual | agendamento de visita |



@Cenario10
@Automatizar
@PainelPrincipal
Esquema do Cenario: Visualizar contato da atividade pelo painel
E selecionar <Empresa>
E clicar em "Força de Vendas"
E selecionar <Periodo>
E clicar em um <Atividade>
Quando clicar "Ver Contatos" em um registro
Entao exibe contatos da atividade

Exemplos:
| Empresa | Periodo   | Atividade             |
| MATRIZ  | Mês Atual | agendamento de visita |



@Cenario11
@Automatizar
@PainelPrincipal
Esquema do Cenario: Visualizar últimas prospecções
E selecionar <Empresa>
E clicar em "Força de Vendas"
Quando selecionar <Periodo>
Entao exibe <Ultimas> prospecções do Periodo

Exemplos:
| Empresa | Periodo   | Ultimas |
| MATRIZ  | Mês Atual | 5       |



@Cenario12
@Automatizar
@PainelPrincipal
Esquema do Cenario: Visualizar Principais propostas em aberto
E selecionar <Empresa>
E clicar em "Força de Vendas"
Quando selecionar <Periodo>
Entao exibe propostas com maiores valores em andamento do Periodo

Exemplos:
| Empresa | Periodo   |
| MATRIZ  | Mês Atual |



@Cenario13
@Automatizar
@PainelPrincipal
Esquema do Cenario: Visualizar aniversáriantes 
E selecionar <Empresa>
E clicar em "Força de Vendas"
Quando selecionar <Periodo>
Entao exibe aniversáriantes do Periodo 

Exemplos:
| Empresa | Periodo   |
| MATRIZ  | Mês Atual |



@Cenario14
@Automatizar
@PainelPrincipal
Esquema do Cenario: Visualizar calendário  
E selecionar <Empresa>
E clicar em "Força de Vendas"
E selecionar <Periodo>
Quando clicar "Mostrar Calendário"
Entao exibe calendário das atividades

Exemplos:
| Empresa | Periodo   |
| MATRIZ  | Mês Atual |



@Cenario15
@Automatizar
@PainelPrincipal
Esquema do Cenario: Filtrar atividades no calendário  
E selecionar <Empresa>
E clicar em "Força de Vendas"
E selecionar <Periodo>
E clicar "Mostrar Calendário"
Quando clicar "Periodo"
E preencher os compos 
E clicar "Filtrar"
Entao exibe atividades no calendário 

Exemplos:
| Empresa | Periodo   |
| MATRIZ  | Mês Atual |


