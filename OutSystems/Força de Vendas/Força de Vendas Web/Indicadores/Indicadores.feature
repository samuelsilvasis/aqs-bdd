#language: pt
#Indicadores
#ForçaDeVendas


Funcionalidade: Exibir indicadores do Força de Vendas Web
  Como um usuário do Força de Vendas WEB 
  Eu quero visualizar o os dados obtidos pela empresa 
  Para gerenciar melhor os processos


Dado esteja logado no Força de Vendas


@Cenario1
@Automatizar
@IndicadorMapa
Esquema do Cenario: Filtrar empresa no mapa
E clicar em "Indicadores"
Quando clicar "Mapa"
E selecionar <Empresa>
E clicar "Filtrar"
Entao apresenta mapa com dados filtrados 

Exemplos:
| Empresa | 
| MATRIZ  | 



@Cenario2
@Automatizar
@IndicadorMapa
Esquema do Cenario: Filtrar Prospecção no mapa 
E clicar em "Indicadores"
E clicar "Mapa"
E selecionar <Empresa>
Quando selecionar "Prospecção"
E selecionar <Status> 
E selecionar <Responsavel> 
E selecionar <MotivoPerda>
E preencher os dados
E <Configurar> "Exibir somente endereço padrão"
E clicar "Filtrar"
Entao apresenta mapa com dados filtrados 

Exemplos:
| Empresa | Status         | Responsavel | MotivoPerda        | configurar |
| Matriz  | Desqualificada | Admin       | Satisfeito com ERP | Marcado    |



@Cenario3
@Automatizar
@IndicadorMapa
Esquema do Cenario: Filtrar Conta no mapa 
E clicar em "Indicadores"
E clicar "Mapa"
E selecionar <Empresa>
Quando selecionar"Conta"
E selecionar <Classificacao>
E selecionar <VendedorConta> 
E <Configurar> "Exibir somente endereço padrão"
E clicar "Filtrar"
Entao apresenta mapa com dados filtrados 

Exemplos:
| Empresa | Classificacao | VendedorConta | configurar |
| Matriz  | A             | Admin         | Marcado    |



@Cenario4
@Automatizar
@IndicadorMapa
Esquema do Cenario: Filtrar Oportunidade/Proposta no mapa 
E clicar em "Indicadores"
E clicar "Mapa"
E selecionar <Empresa>
Quando selecionar "Oportunidade/Proposta"
E selecionar <VendedorOportunidade>
E selecionar <Status> 
E selecionar <PropostaTipo> 
E selecionar <MotivoPerda>
E preencher os dados
E clicar "Filtrar"
Entao apresenta mapa com dados filtrados 

Exemplos:
| Empresa | VendedorOportunidade | Status      | PropostaTipo | MotivoPerda        |
| Matriz  | Admin                | Perdida     | Locação      | Satisfeito com ERP |
| Matriz  | Admin                | Conquistada | Venda        | -                  |



@Cenario5
@Automatizar
@IndicadorMapa
Esquema do Cenario: Visualizar marcadores no mapa 
E clicar em "Indicadores"
E clicar "Mapa"
E selecionar <Empresa>
E esteja <Processo> filtrado 
Quando clicar <Ponto> no mapa 
Entao apresenta dados do processo 

Exemplos:
| Empresa | Processo              | Ponto        |
| Matriz  | Oportunidade/Proposta | Proposta aqs |



@Cenario6
@Automatizar
@IndicadorMapa
Esquema do Cenario: Fltrar varios processos no mapa 
E clicar em "Indicadores"
E clicar "Mapa"
E selecionar <Empresa>
Quando selecionar <Parametro>
E clicar "Filtrar"
Entao apresenta dados dos parâmetros selecioandos   

Exemplos:
| Empresa | Parametro                         |
| Matriz  | Prospecção, Oportunidade/Proposta |
| Matriz  | Conta, Oportunidade/Proposta      |



@Cenario7
@Automatizar
@IndicadorMapa
Esquema do Cenario: Não filtrar processo no mapa 
E clicar em "Indicadores"
E clicar "Mapa"
E selecionar <Empresa>
Quando não selecionar <Parametro>
E clicar "Filtrar"
Entao não apresenta dados do parâmetro desmarcado 

Exemplos:
| Empresa | Parametro  |
| Matriz  | Prospecção |



@Cenario8
@Automatizar
@Indicador
Esquema do Cenario: Visualizar indicador filtrando por período
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar <Opcao>
Quando clicar <FiltroPeriodo>
Entao apresenta os indicadores de acordo com o filtro

Exemplos:
| Empresa | Opcao          | FiltroPeriodo |
| Matriz  | Painel - Geral | Semana Atual  |



@Cenario9
@Automatizar
@Indicador
Esquema do Cenario: Voltar filtro padrão  
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar <Opcao>
E clicar em "Visão Geral"
Quando clicar <FiltroPeriodo>
E clicar "Voltar Filtro Padrão"
Entao retorna indicadores para o filtro padrão 

Exemplos:
| Empresa | Opcao          | FiltroPeriodo |
| Matriz  | Painel - Geral | Semana Atual  |



@Cenario10
@Automatizar
@Indicador
Esquema do Cenario: Filtro avançado do indicador   
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar <Opcao>
Quando clicar "Filtro"
E selecionar <Empresas>
E selecionar <Vendedores>
E selecionar <Resposaveis>
E clicar "Filtrar"
Entao apresenta indicadores de acordo com o filtro  

Exemplos:
| Empresa | Opcao  | Empresas           | Vendedores | Responsavel |
| Matriz  | Painel | BHLOCADORA, MATRIZ | Todos      | Toso        |



@Cenario11
@Automatizar
@Indicador
Esquema do Cenario: Exportar PDF
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar <Opcao>
Quando clicar "PDF"
Entao exibe PDF 

Exemplos:
| Empresa | Opcao  |
| Matriz  | Painel |



@Cenario12
@Automatizar
@Indicador
Esquema do Cenario: Ver detalhes do indicador 
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar <Opcao>
Quando clicar "Ver Detalhes" no <Indicador> 
Entao exibe detalhes do gráfico

Exemplos:
| Empresa | Opcao  | Indicador          |
| Matriz  | Painel | Propostas Perdidas |



@Cenario13
@Automatizar
@Indicador
Esquema do Cenario: Ver indicador com escala por valor 
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar <Opcao>
Quando clicar "Valor Financeiro" no <Indicador> 
Entao exibe valores em escala financeira 

Exemplos:
| Empresa | Opcao  | Indicador           |
| Matriz  | Painel | Propostas Aprovadas |



@Cenario14
@Automatizar
@Indicador
Esquema do Cenario: Ver indicador com escala por quantidade 
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar <Opcao>
Quando clicar "Ver Quantidade" no <Indicador> 
Entao exibe valores por quantidade 

Exemplos:
| Empresa | Opcao  | Indicador          |
| Matriz  | Painel | Propostas Perdidas |



@Cenario15
@Automatizar
@Indicador
Esquema do Cenario: Exportar excel
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar <Opcao>
Quando clicar "Ver Detalhes" no <Indicador>
E clicar "Exportar Planilha"
Entao exporta dados em para planilha

Exemplos:
| Empresa | Opcao  | Indicador          |
| Matriz  | Painel | Propostas Perdidas |



@Cenario16
@Automatizar
@Indicador
Esquema do Cenario: Criar Funil 
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar "Funil"
Quando clicar "Customizar Funil"
E selecionar <Exibicao>
E selecionar <Origem>
E selecionar <Status>
E clicar "Adicionar"
Entao grava os dados 
E exibe <MensagemDeSucesso>

Exemplos:
| Empresa | Exibicao   | Origem   | Status     | MensagemDeSucesso            |
| Matriz  | Quantidade | Proposta | Elaboração | Funil cadastrado com sucesso |



@Cenario17
@Automatizar
@Indicador
Esquema do Cenario: Editar Funil
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar "Funil"
Quando clicar "Editar Funil"
E alterar os dados 
E clicar em "Concluir"
Entao grava os dados 
E exibe <MensagemDeSucesso>

Exemplos:
| Empresa | MensagemDeSucesso       |
| Matriz  | Funil salvo com sucesso |



@Cenario18
@Automatizar
@Indicador
Esquema do Cenario: Excluir Funil
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar "Funil"
Quando clicar "Excluir Funil" 
E clicar "Sim"
Entao exlcui os indicador
E exibe <MensagemDeSucesso>

Exemplos:
| Empresa | MensagemDeSucesso          |
| Matriz  | Funil excluido com sucesso |



@Cenario19
@Automatizar
@Indicador
Esquema do Cenario: Exportar funil para excel
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar "Funil"
Quando clicar "Exportar planilha" 
Entao exporta os dados do indicador para planilha
E exibe <MensagemDeSucesso>

Exemplos:
| Empresa | MensagemDeSucesso          |
| Matriz  | Funil excluido com sucesso |



@Cenario20
@Automatizar
@Indicador
Esquema do Cenario: Resumo vendedores
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar "Funil"
Quando clicar "Resumo Vendedores" 
Entao exibe dados dos vendedores 

Exemplos:
| Empresa |
| Matriz  | 



@Cenario21
@Automatizar
@Indicador
Esquema do Cenario: Visualizar as vendas pelo funil de vendedores 
E selecionar <Empresa>
E clicar em "Indicadores"
E clicar "Funil"
Quando clicar "Funil Vendedores"
E clicar nas opções nos <vendedores>  
Entao exibe dados dos vendedores 

Exemplos:
| Empresa | Vendedores |
| Matriz  | Admin      |