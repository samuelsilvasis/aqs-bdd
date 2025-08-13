#language: pt
#TipoDeLocacao
#ForcaDeVendasWeb


Funcionalidade: Visualizar períodos de faturamento utilizados na ficha de locação
  Como um usuário do ForcaDeVendas Web
  Eu quero visualizar os epríodos de faturamento disponíveis  
  Para utilizar no faturamento de locações
 

Dado Esteja logado no ForcaDeVendas Web 


@Cenario1
@Automatizar
@TipoDeLocacao
Cenario: Atualizar listagem 
E clicar em "Cadastros"
E clicar em "Tipo de Locação"
Quando clicar "Atualizar"
Entao atualiza listagem 



@Cenario2
@Manual
@TipoDeLocacao
Cenario: Filtros  
E clicar em "Cadastros"
E clicar em "Tipo de Locação"
Quando clicar "Filtros" 
E preencher os dados 
E clicar "Filtrar"
Entao exibe dados do filtros



@Cenario3
@Automatizar
@TipoDeLocacao
Esquema do Cenario: Visualizar tipo de locação
E clicar em "Cadastros"
E clicar em "Tipo de locação"
Quando clicar "Abrir"
Entao exibe dados do <TipoLocacao> 

Exemplos:
| TipoLocacao |
| 01 dia      |



@Cenario4
@Automatizar
@TipoDeLocacao
Esquema do Cenario: Alterar parâmetros do tipo de locação
E clicar em "Cadastros"
E clicar em "Tipo de locação"
Quando selecionar <TipoLocacao>
E marcar <Paramentros>
E clicar "Salvar"
Entao grava os dados 

Exemplos:
| TipoLocacao | Paramentros                 |
| 01 dia      | Multiplicar período, Diária |
| 01 dia      | Multiplicar período         |
| 01 dia      | Diária                      |