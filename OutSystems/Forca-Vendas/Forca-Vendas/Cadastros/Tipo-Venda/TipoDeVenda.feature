#language: pt
#TipoDeVenda
#ForcaDeVendasWeb


Funcionalidade: Realiza uma verificação diretamente nos tipos de venda cadastrados no sisloc e os lista
  Como um usuário do Forca de Vendas Web
  Eu quero visualizar os tipos de venda disponíveis no Sisloc 
  Para utilizar nos processos do Força de Vendas


Dado Esteja logado no ForcaDeVendas Web 


@Cenario1
@Automatizar
@TipoDeVenda
Esquema do Cenario: Visualizar um tipo de venda 
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tipo de Venda"
Quando clicar abrir <TipoDeVenda>
Entao apresenta tipo de venda 

Exemplos:
| TipoDeVenda                 |
| 1.202 - Devolução de Compra | 



@Cenario2
@Automatizar
@TipoDeVenda
Cenario: Limpar os resultados de uma pesquisa do serviço
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tipo de Venda"
E pesquisar tipo de venda
Quando clicar em "Limpar resultados"
Entao limpa os resultados do filtro da pesquisa 



@Cenario3
@Manual
@TipoDeVenda
Cenario: Filtrar tipo de venda
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tipo de Venda"
Quando clicar em "Filtro"
E inserir dados do filtro
E clicar em "Filtrar"
Entao apresenta o serviço do filtro pesquisado



@Cenario4
@Manual
@TipoDeVenda
Esquema do Cenario: Atualizar e sincronizar dados com Sisloc e Tipo de Venda
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Tipo de Venda"
Quando clicar em "Atualizar/Sincronizar com Sisloc"
E inserir <CodigoTipoSisloc>
Entao sincroniza a página com dados com Sisloc
E exibe <MensagemDeRetorno>

Exemplos:
| CodigoTipoSisloc | MensagemDeRetorno                                                                                                                |
| 51               | Tipo de venda de ID 51 foi atualizada/sincronizada com sucesso! Ultima atualização desse registro no sisloc: 09/11/2022 11:34:46 |



