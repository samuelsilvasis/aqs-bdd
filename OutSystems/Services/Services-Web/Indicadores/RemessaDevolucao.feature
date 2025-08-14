#language: pt
#RemessaDevolucao 
#ServicesWeb


Funcionalidade: Visualizar remessas e devoluções realizadas pelo Services 
  Como um usuário do Services Web
  Eu quero visuaslizar indicadores referente as remessas e devoluções
  Para analisar informações do processo de remessa e devoluções


Dado Esteja logado no Services Web 


@Cenario1
@Automatizar
@RemessaDevolucao 
Esquema do Cenario: Selecionar processos por períodos 
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar em "Remessas e Devoluções"
E selecionar <Aba>
Quando selecionar <Periodo>
Entao apresenta processos do período

Exemplos:
| Empresa | Aba       | Periodo   |
| MATRIZ  | Remessa   | Hoje      |
| MATRIZ  | Devolucao | Mês Atual |
| MATRIZ  | Remessa   | Ano Atual |



@Cenario2
@Automatizar
@RemessaDevolucao 
Esquema do Cenario: Visualizar processos por data 
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar em "Remessas e Devoluções" 
E selecionar <Aba>
Quando clicar "Período"
E selecionar <DataDe>
E selecionar <DataAte>
Entao apresenta processos por data

Exemplos:
| Empresa | Aba        | DataDe     | DataAte    |
| MATRIZ  | Remessa    | 01/03/2024 | 25/03/2024 |
| MATRIZ  | Devoluções | 01/03/2024 | 25/03/2024 |



@Cenario3
@Automatizar
@RemessaDevolucao
Esquema do Cenario: Filtrar indicadores 
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar em "Remessas e Devoluções"
E selecionar <Aba>
Quando clicar "Filtro Avançado"
E preencher os dados
E clicar em "Filtrar"
Entao apresenta indicador 

Exemplos:
| Empresa | Aba        |
| MATRIZ  | Remessa    |
| MATRIZ  | Devoluções |



@Cenario4
@Automatizar
@RemessaDevolucao
Esquema do Cenario: Detalhes indicadores 
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar em "Remessas e Devoluções"
E selecionar <Aba>
Quando clicar "Detalhes"
Entao apresenta detalhes das remessas 

Exemplos:
| Empresa | Aba        |
| MATRIZ  | Remessa    |
| MATRIZ  | Devoluções |



@Cenario5
@Automatizar
@RemessaDevolucao
Esquema do Cenario: Exportar indicadores para excel 
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar em "Remessas e Devoluções"
E selecionar <Aba>
E clicar "Detalhes"
Quando clicar em "Exportar"
E clicar "Exportar Aquivos"
Entao arquivo é gerado 

Exemplos:
| Empresa | Aba        |
| MATRIZ  | Remessa    |
| MATRIZ  | Devoluções |



@Cenario6
@Automatizar
@RemessaDevolucao
Esquema do Cenario: Visualizar produto 
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar em "Remessas e Devoluções"
E selecionar <Aba>
E clicar "Detalhes"
Quando clicar em "Equipamento"
Entao apresenta produto

Exemplos:
| Empresa | Aba        |
| MATRIZ  | Remessa    |
| MATRIZ  | Devoluções |



@Cenario7
@Automatizar
@RemessaDevolucao
Esquema do Cenario: Concluídas com ocorrências 
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar em "Remessas e Devoluções"
E selecionar <Aba>
Quando clicar em "Remessa(s) Com Ocorrência"
Entao destaca dados de ocorrência 

Exemplos:
| Empresa | Aba        |
| MATRIZ  | Remessa    |
| MATRIZ  | Devoluções |



@Cenario8
@Automatizar
@RemessaDevolucao
Esquema do Cenario: Concluídas sem ocorrências
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar em "Remessas e Devoluções"
E selecionar <Aba>
Quando clicar em "Remessa(s) Sem Ocorrência"
Entao destaca dados de ocorrência 

Exemplos:
| Empresa | Aba        |
| MATRIZ  | Remessa    |
| MATRIZ  | Devoluções |



@Cenario9
@Automatizar
@RemessaDevolucao
Esquema do Cenario: Concluídas expandir grafico 
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar em "Remessas e Devoluções"
E selecionar <Aba>
Quando clicar "Expandir" em "Remessas Concluídas" 
Entao expande gráfico 

Exemplos:
| Empresa | Aba        |
| MATRIZ  | Remessa    |
| MATRIZ  | Devoluções |



@Cenario10
@Automatizar
@RemessaDevolucao
Esquema do Cenario: Motivo de Ocorrência de Concluídas
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar em "Remessas e Devoluções"
E selecionar <Aba>
Quando clicar <Motivo> em "Remessas Concluídas" 
Entao destaca motivo no gráfico

Exemplos:
| Empresa | Aba        | Motivo         |
| MATRIZ  | Remessa    | Sem Ocorrência |
| MATRIZ  | Devoluções | Sem Ocorrência |



@Cenario11
@Automatizar
@RemessaDevolucao
Esquema do Cenario: Expandir Motivo de Ocorrência de Concluídas
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar em "Remessas e Devoluções"
E selecionar <Aba>
Quando clicar "Expandir" em "Motivo de Ocorrência de Concluídas" 
Entao Expande gráfico

Exemplos:
| Empresa | Aba        |
| MATRIZ  | Remessa    |
| MATRIZ  | Devoluções |



