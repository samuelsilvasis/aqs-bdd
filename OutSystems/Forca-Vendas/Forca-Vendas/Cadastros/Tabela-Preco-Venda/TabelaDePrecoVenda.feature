#language: pt
#TabelaDePrecoVenda
#ForcaDeVendasWeb


Funcionalidade: Permitir ao usuário cadastrar uma ou mais tabelas de preço que podem ser utilizadas no pedido de venda
  Como um usuário do Força de Vendas 
  Eu quero gerenciar as tabelas de preços 
  Para que o produto tenha o preço diferenciado por tabela, cliente ou por empresa


Dado esteja logado no Força de Vendas Web


@Cenario1
@Automatizar
@TabelaDePrecoVenda
Esquema do Cenario: Visualizar uma tabela de preço cadastrada
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço(Venda)"
Quando inserir <Pesquisar>
E clicar em "Lupa"
E selecionar <Tabela>
Entao apresenta tabela de preço cadastrada

Exemplos:
| Pesquisar     | Tabela        |
| Tabela Padrão | Tabela Padrão |



@Cenario2
@Automatizar
@TabelaDePrecoVenda
Cenario: Limpar os resultados de uma pesquisa da tabela de preço de venda
Cenario: Limpar os resultados de uma pesquisa da tabela de preço de venda
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço?(Venda)"
Quando clicar em "Limpar resultados"
Entao limpa os resultados do filtro da pesquisa 



@Cenario3
@Manual
@TabelaDePrecoVenda
Cenario: Filtrar tabela de preço cadastrada
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço(Venda)"
Quando clicar em "Filtro"
E inserir dados do filtro
E clicar em "Filtrar"
Entao apresenta o serviço do filtro pesquisado



@Cenario4
@Manual
@TabelaDePrecoVenda
Esquema do Cenario: Atualizar e sincronizar dados com Sisloc e Tabela de Preço
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço(Venda)"
Quando clicar em "Atualizar/Sincronizar com Sisloc"
E inserir <CodigoTabelaSisloc>
Entao sincroniza a página com dados com Sisloc
E exibe <MensagemDeRetorno>

Exemplos:
| CodigoServicoSisloc | MensagemDeRetorno                                                                                                                          |
| 7                   | Tabela de preço (venda)  de ID 7 foi atualizada/sincronizada com sucesso! Ultima atualização desse registro no sisloc: 17/01/2024 18:01:13 |



@Cenario5
@Manual
@TabelaDePrecoVenda
Esquema do Cenario: Visualizar empresa da tabela
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço(Venda)"
Quando inserir <Pesquisar>
E clicar em "Lupa"
E selecionar <Tabela> 
E selecionar aba "Empresa"
Entao apresenta empresas vinculadas à tabela

Exemplos:
| Pesquisar     | Tabela        |
| Tabela Padrão | Tabela Padrão |



@Cenario6
@Manual
@TabelaDePrecoVenda
Esquema do Cenario: Visualizar produtos da tabela
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço(Venda)"
Quando inserir <Pesquisar>
E clicar em "Lupa"
E selecionar <Tabela> 
E selecionar aba "Produtos"
Entao apresenta produtos vinculadas à tabela

Exemplos:
| Pesquisar     | Tabela        |
| Tabela Padrão | Tabela Padrão |



@Cenario7
@Manual
@TabelaDePrecoVenda
Esquema do Cenario: Pesquisar produtos dentro da tabela de preço 
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço(Venda)"
Quando inserir <Pesquisar>
E clicar em "Lupa"
E selecionar <Tabela> 
E selecionar aba "Produtos"
E inserir <PesquisaProduto> 
E clicar em "Lupa"
Entao apresenta produtos vinculadas à tabela

Exemplos:
| Pesquisar     | Tabela        | PesquisaProduto |
| Tabela Padrão | Tabela Padrão | pg100           |



@Cenario8
@Automatizar
@TabelaDePrecoVenda
Esquema do Cenario: Limpar pesquisa produtos dentro da tabela de preço 
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço(Venda)"
Quando inserir <Pesquisar>
E clicar em "Lupa"
E selecionar <Tabela> 
E selecionar aba "Produtos"
E inserir <PesquisaProduto> 
E clicar em "Lupa"
E clicar "Atualizar"
Entao limpa pesquisa de produtos vinculadas à tabela

Exemplos:
| Pesquisar     | Tabela        | PesquisaProduto |
| Tabela Padrão | Tabela Padrão | pg100           |



@Cenario9
@Automatizar
@TabelaDePrecoVenda
Esquema do Cenario: Sincronizar produtos dentro da tabela de preço com Sisloc
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço(Venda)"
Quando inserir <Pesquisar>
E clicar em "Lupa"
E selecionar <Tabela> 
E selecionar aba "Produtos"
E clicar em "Sincronizar Sisloc"
E preencher <ID>
E clicar "Ok"
Entao sincroniza produto com Sisloc
E apresenta <MensagemDeRetorno>

Exemplos: 
| Pesquisar     | Tabela        | ID | MensagemDeRetorno                                                                                                                                        |
| Tabela Padrão | Tabela Padrão | 10 | Produto de ID 10 dessa tabela de preço (venda) foi atualizado/sincronizado com sucesso! Ultima atualização desse registro no sisloc: 09/11/2022 11:37:32 |



@Cenario10
@Automatizar
@TabelaDePrecoVenda
Esquema do Cenario: Visualizar acessos
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço(Venda)"
Quando inserir <Pesquisar>
E clicar em "Lupa"
E selecionar <Tabela> 
E clicar "Visualizar Acessos
Entao exibe Empresas com acesso à tabela

Exemplos:
| Pesquisar     | Tabela        | 
| Tabela Padrão | Tabela Padrão | 
