#language: pt
#Patrimonio
#ForçadeVendasWeb 


Funcionalidade: exibir informações relacionadas ao patrimônio 
  Como um usuário do Força de Vendas 
  Eu quero visualizar informações do patrimônio 
  Para facilitar atividades operacionais
 

Dado Esteja logado no Força de Vendas 


@Cenario1
@Manual
@ForçadeVendasWeb
Esquema do Cenario: Pesquisar um patrimonio 
E clicar em "Cadastros"
E clicar em "Patrimônio"
E preencher <Pesquisa> 
Quando clicar "Lupa - Pesquisar"
Entao exibe os dados

Exemplos:
| Pesquisa  |
| Betoneira |



@Cenario2
@Manual
@ForçadeVendasWeb
Cenario: Atualizar listagem  
E clicar em "Cadastros"
E clicar em "Patrimônio" 
Quando clicar "Atualizar"
Entao atualiza listagem



@Cenario3
@Manual
@ForçadeVendasWeb
Cenario: Filtros 
E clicar em "Cadastros"
E clicar em "Patrimônio"
E clciar em "Filtro"
E preencher os dados  
Quando clicar "Filtrar"
Entao exibe os dados filtrados 



@Cenario4
@Manual
@ForçadeVendasWeb
Esquema do Cenario: Sincronizar com Sisloc  
E clicar em "Cadastros"
E clicar em "Patrimônio"
Quando clicar "Atualizar/Sincornizar com Sisloc"
E preencher <IdPatrimonio>
E clicar "Ok"
Entao sincroniza com Sisloc 

Exemplos:
| IdPatrimonio |
| 7379         |



@Cenario5
@Manual
@ForçadeVendasWeb
Cenario: Visualizar  informações do patrimônio 
E clicar em "Cadastros"
E clicar em "Patrimônio"
Quando clicar "Ações"
Entao exibe dados do patrimônio 


