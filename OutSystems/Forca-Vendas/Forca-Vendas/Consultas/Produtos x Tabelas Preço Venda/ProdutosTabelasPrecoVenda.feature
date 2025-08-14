#language: pt
#ProdutosTabelaPrecoVenda
#ForcaDeVendasWeb


Funcionalidade: Permitir consultar os produtos de locação e suas tabelas de preços 
  Como um usuário do Força de Vendas Web
  Eu quero visualizar os preços dos produtos 
  Para consultar os preços dos equipamentos


Dado esteja logado no Força de Vendas Web com usuário funcionário


@Cenario1
@Automatizar
@ProdutosTabelaPrecoVenda
Esquema do Cenario: Consultar grupo com suas tabelas de preço de venda
E selecionar "Consultas"
E selecionar "Produtos Locação x Preços"
Quando inserir <Grupo>
E inserir <Produto>
E selecionar <TabelaPreco>
E clicar em "Filtrar"
Entao apresenta os preços do produto

Exemplos:
| Grupo                   | Produto                      | TabelaPreco   |
| Acabadora de Superficie | Acabadora de concreto PG100G | Tabela Padrão |



@Cenario2
@Automatizar
@ProdutosTabelaPrecoVenda
Esquema do Cenario: Filtrar sem informar dados 
E selecionar "Consultas"
E selecionar "Produtos Locação x Preços"
Quando clicar em "Filtrar"
Entao apresenta <MensagemDeRetorno>

Exemplos:
| MensagemDeRetorno                                                                   |
| "Produto" ou "Grupo": Pelo menos um dos campos deve ser informado antes de filtrar! |



@Cenario3
@Automatizar
@ProdutosTabelaPrecoVenda
Cenario: Limpar Filtro de produto 
E selecionar "Consultas"
E selecionar "Composição x Equipamento"
E inserir <Grupo>
E inserir <Produto>
E selecionar <TabelaPreco>
E clicar em "Filtrar"
Quando clicar "Limpar"
Entao limpa os dados 

Exemplos:
| Grupo                   | Produto                      | TabelaPreco   |
| Acabadora de Superficie | Acabadora de concreto PG100G | Tabela Padrão |



@Cenario4
@Automatizar
@ProdutosTabelaPrecoVenda
Esquema do Cenario: Mostrar valores de apontamento dos produtos 
E selecionar "Consultas"
E selecionar "Composição x Equipamento"
E inserir <Grupo>
E inserir <Produto>
E selecionar <TabelaPreco>
E clicar em "Filtrar"
Quando clicar "Mostrar valores Apontamento" 
Entao apresenta preços de apontamento

Exemplos:
| Grupo                   | Produto                      | TabelaPreco   |
| Acabadora de Superficie | Acabadora de concreto PG100G | Tabela Padrão |



@Cenario5
@Automatizar
@ProdutosTabelaPrecoVenda
Esquema do Cenario: Pesquisar produtos filtrados
E selecionar "Consultas"
E selecionar "Composição x Equipamento"
E inserir <Grupo>
E inserir <Produto>
E selecionar <TabelaPreco>
E clicar em "Filtrar"
Quando preencher <Franquia>
E clicar pesquisar 
Entao apresenta preços da pesquisa 

Exemplos:
| Grupo                   | Produto                      | TabelaPreco   |
| Acabadora de Superficie | Acabadora de concreto PG100G | Tabela Padrão |
