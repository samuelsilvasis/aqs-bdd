#language: pt
#TabelaDePreco
#ForcaDeVendasWeb


Funcionalidade: Permitir ao usuário cadastrar uma ou mais tabelas de preço que podem ser utilizadas no pedido de venda
  Como um usuário do Força de Vendas 
  Eu quero gerenciar as tabelas de preços 
  Para que o produto tenha o preço diferenciado por tabela, cliente ou por empresa


Dado esteja logado no Força de Vendas Web


@Cenario1
@Automatizar
@TabelaDePreco
Esquema do Cenario: Visualizar uma tabela de preço cadastrada
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço"
Quando inserir <Pesquisar>
E clicar em "Lupa"
E selecionar <Tabela>
E clicar em "Editar" 
Entao apresenta tabela de preço cadastrada

Exemplos:
| Pesquisar | Tabela |
| MG        | MG     |



@Cenario2
@Automatizar
@TabelaDePreco
Cenario: Limpar os resultados de uma pesquisa da tabela de preço
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço"
Quando clicar em "Limpar resultados"
Entao limpa os resultados do filtro da pesquisa 



@Cenario3
@Manual
@TabelaDePreco
Cenario: Filtrar tabela de preço cadastrada
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço"
Quando clicar em "Filtro"
E inserir dados do filtro
E clicar em "Filtrar"
Entao apresenta o serviço do filtro pesquisado



@Cenario4
@Automatizar
@TabelaDePreco
Esquema do Cenario: Atualizar e sincronizar dados com Sisloc e Tabela de Preço
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço"
Quando clicar em "Atualizar/Sincronizar com Sisloc"
E inserir <CodigoTabelaSisloc>
Entao sincroniza a página com dados com Sisloc
E apresenta <MensageDeRetorno> 

Exemplos:
| CodigoTabelaSisloc | MensagemDeRetorno                                                                                                                           |
| 17                 | Tabela de preço (locação) de ID 17 foi atualizada/sincronizada com sucesso!Ultima atualização desse registro no sisloc: 09/11/2022 11:34:00 |



@Cenario5
@Automatizar
@TabelaDePreco
Cenario: Excluir tabela de preço
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço"
Quando clicar em "Excluir" 
E confirmar "Sim"
Entao exclui tabela de preço 



@Cenario6
@Manual
@TabelaDePreco
Cenario: Editar descrição tabela de preço
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço"
Quando clicar em "Abrir" na <Tabela>
E clicar "Editar"
E alterar "Descrição"
E clicar "Salvar"
Entao grava <Descricao>
E apresenta <MensageDeRetorno>

Exemplos:
| Tabela  | Descricao | MensagemDeRetorno           |
| A.R.G.9 | Teste     | Descrição salva com sucesso |



@Cenario7
@Manual
@TabelaDePreco
Cenario: Configurar empresa na tabela de preço
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço"
Quando clicar em "Abrir" na <Tabela>
E clicar "Configurar Empresa"
E selecionar <Empresa>
E clicar "Salvar"
Entao grava os dados

Exemplos:
| Tabela  | Empresa   |
| A.R.G.9 | Matriz BH |



@Cenario8
@Manual
@TabelaDePreco
Cenario: Configurar produto na tabela de preço
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço"
Quando clicar em "Abrir" na <Tabela>
E clicar "Configurar Produto"
E selecionar <Tipo>
E pesquisar <Item>
E alterar valores
Entao grava os dados

Exemplos:
| Tabela  | Tipo  | Item  |
| A.R.G.9 | Venda | PG100 |



@Cenario9
@Manual
@TabelaDePreco
Cenario: Mostrar valores apontamento do produto
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço"
Quando clicar em "Abrir" na <Tabela>
E clicar "Configurar Produto"
E selecionar <Tipo>
E pesquisar <Item>
E clicar "Mostrar Valores apontamento"
Entao exibe valores 

Exemplos:
| Tabela  | Tipo  | Item  |
| A.R.G.9 | Venda | PG100 |



@Cenario10
@Manual
@TabelaDePreco
Cenario: Atualizar tabela 
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço"
Quando clicar em "Abrir" na <Tabela>
E clicar "Atualizar Tabela"
E preencher os dados 
E clicar "Aplicar"
Entao grava os dados  

Exemplos:
| Tabela  |
| A.R.G.9 | 



@Cenario11
@Manual
@TabelaDePreco
Cenario: Adicionar franquia
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço"
Quando clicar em "Abrir" na <Tabela>
E clicar "+Franquia"
E preencher os dados 
E clicar "Salvar"
Entao grava os dados  
E apresenta <MensagemDeRetorno>

Exemplos:
| Tabela  | MensageDeRetorno           |
| A.R.G.9 | Franquia salva com sucesso |



@Cenario12
@Manual
@TabelaDePreco
Cenario: Alterar franquia
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço"
Quando clicar em "Abrir" na <Tabela>
E clicar "Franquia"
E clicar "Abrir"
E alterar os dados 
E clicar "Salvar"
Entao grava os dados  
E apresenta <MensagemDeRetorno>

Exemplos:
| Tabela  | MensageDeRetorno           |
| A.R.G.9 | Franquia salva com sucesso |



@Cenario13
@Automatizar
@TabelaDePreco
Cenario: Excluir franquia
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tabela de Preço"
Quando clicar em "Abrir" na <Tabela>
E clicar "Franquia"
E clicar "Excluir"
E clicar "Sim"
Entao grava os dados  
E apresenta <MensagemDeRetorno>

Exemplos:
| Tabela  | MensageDeRetorno              |
| A.R.G.9 | Franquia removida com sucesso |