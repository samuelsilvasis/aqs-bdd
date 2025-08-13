#language: pt
#DisponibilidadeDeEstoque
#ForcaDeVendasWeb


Funcionalidade: Consulta o estoque do produto e mostra a disponibilidade do equipamento 
  Como um usuário do Força de Vendas Web
  Eu quero visualizar a disponibilidade dos equipamentos
  Para consultar consultar a disponibilidade do equipamento


Dado esteja logado no Força de Vendas Web com usuário funcionário


@Cenario1
@Automatizar
@DisponibilidadeDeEstoque
Esquema do Cenario: Consultar disponibilidade de estoque por grupo 
E selecionar "Consultas"
E selecionar "Disponibilidade de Estoque"
Quando selecionar <Empresa>
E selecionar <Grupo>
E inserir <PalavraChave>
E selecionar <Produto>
E selecionar <Aplicacao> 
E clicar em "Filtrar"
Entao apresenta os preços do produto

Exemplos:
| Empresa | Grupo  | PalavraChave | Produto | Aplicacao |
| Matriz  | Agrale | Anel         | Anel    | Locação   |



@Cenario2
@Automatizar
@ProdutosTabelaPrecoVenda
Esquema do Cenario: Filtrar sem informar dados 
E selecionar "Consultas"
E selecionar "Disponibilidade de Estoque"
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
E selecionar "Disponibilidade de Estoque"
E selecionar <Empresa>
E selecionar <Grupo>
E inserir <PalavraChave>
E selecionar <Produto>
E selecionar <Aplicacao> 
Quando clicar "Limpar"
Entao limpa os dados 

Exemplos:
| Empresa | Grupo  | PalavraChave | Produto | Aplicacao |
| Matriz  | Agrale | Anel         | Anel    | Locação   |



@Cenario4
@Automatizar
@ProdutosTabelaPrecoVenda
Esquema do Cenario: Visualizar disponibilidade de estoque dos produtos filtrados
E selecionar "Consultas"
E selecionar "Disponibilidade de Estoque"
E selecionar <Empresa>
E selecionar <Grupo>
E inserir <PalavraChave>
E selecionar <Produto>
E selecionar <Aplicacao>
E clicar "Filtrar"
Quando clicar "Abrir"
Entao apresenta a disponibilidade de estoque

Exemplos:
| Empresa | Grupo  | PalavraChave | Produto | Aplicacao |
| Matriz  | Agrale | Anel         | Anel    | Locação   |

