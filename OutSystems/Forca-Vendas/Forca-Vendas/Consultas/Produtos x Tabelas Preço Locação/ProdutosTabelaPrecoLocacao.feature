#language: pt
#ProdutosTabelaPrecoLocacao
#ForcaDeVendasWeb


Funcionalidade: Permitir consultar os produtos de locação e suas tabelas de preços 
  Como um usuário do Força de Vendas Web
  Eu quero visualizar os preços dos produtos 
  Para consultar os preços dos equipamentos


Dado esteja logado no Força de Vendas Web com usuário funcionário


@Cenario1
@Automatizar
@ProdutosTabelaPrecoLocacao
Esquema do Cenario: Consultar grupo com suas tabelas de preço 
E selecionar "Consultas"
E selecionar "Produtos Locação x Preços"
Quando inserir <Grupo>
E inserir <Produto>
E selecionar <TabelaPreco>
E clicar em "Filtrar"
Entao apresenta os preços do produto

Exemplos:
| Grupo                  | Produto   | TabelaPreco |
| BENS/MOVEIS/UTENSILIOS | Bebedouro | AQS         |



@Cenario2
@Automatizar
@ProdutosTabelaPrecoLocacao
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
@ProdutosTabelaPrecoLocacao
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
| Grupo                  | Produto   | TabelaPreco |
| BENS/MOVEIS/UTENSILIOS | Bebedouro | AQS         |



@Cenario4
@Automatizar
@ProdutosTabelaPrecoLocacao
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
| Grupo                  | Produto   | TabelaPreco |
| BENS/MOVEIS/UTENSILIOS | Bebedouro | AQS         |



@Cenario5
@Automatizar
@ProdutosTabelaPrecoLocacao
Esquema do Cenario: Abrir franquia 
E selecionar "Consultas"
E selecionar "Composição x Equipamento"
E inserir <Grupo>
E inserir <Produto>
E selecionar <TabelaPreco>
E clicar em "Filtrar"
Quando clicar <Franquia>
Entao apresenta preços de franquia 

Exemplos:
| Grupo                  | Produto   | TabelaPreco | Franquia  |
| BENS/MOVEIS/UTENSILIOS | Bebedouro | AQS         | aqs teste |

