#language: pt
#Texto
#ForcaDeVendasWeb


Funcionalidade: Cadastros de textos pre-definidos para utilização em diversos pontos do sistema
  Como um usuário do Forca de Vendas Web
  Eu quero cadastrar textos para utilizar no sistema
  Para facilitar preenchimento de textos


Dado Esteja logado no ForcaDeVendas Web 


@Cenario1
@Automatizar
@Texto
Esquema do Cenario: Cadastrar texto 
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Texto"
Quando clicar "+ Novo Texto"
E preencher os dados 
E clicar "Salvar"
Entao grava os dados
E apresenta <MensagemDeRetorno>

Exemplos:
| MensagemDeRetorno              |
| Texto 'aqs' salvo com sucesso. | 



@Cenario2
@Automatizar
@Texto
Esquema do Cenario: Visualizar texto
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Texto"
Quando selecionar <Texto>
Entao exibe detalhes do texto 

Exemplos:
| Texto |
| aqs   | 



@Cenario3
@Automatizar
@Texto
Esquema do Cenario: Editar texto
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Texto"
Quando selecionar <Texto>
E editar os dados 
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Texto | MensagemDeSucesso                   |
| aqs   | Texto 'aqs' atualizado com sucesso. |



@Cenario4
@Automatizar
@Texto
Cenario: Limpar os resultados de uma pesquisa do texto
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Texto"
E pesquisar texto
Quando clicar em "Limpar resultados"
Entao limpa os resultados do filtro da pesquisa 



@Cenario5
@Manual
@Texto
Cenario: Filtrar tipo de venda
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Texto"
Quando clicar em "Filtro"
E inserir dados do filtro
E clicar em "Filtrar"
Entao apresenta o texto do filtro pesquisado



@Cenario6
@Manual
@TipoDeVenda
Esquema do Cenario: Atualizar e sincronizar dados com Sisloc e TextoAtualizar e sincronizar dados com Sisloc e Texto
E que esteja logado com usuário funcionário
E selecionar "Cadastros"
E selecionar "Texto"
Quando clicar em "Atualizar/Sincronizar com Sisloc"
E inserir <CodigoTextoSisloc>
Entao sincroniza a página com dados com Sisloc
E exibe <MensagemDeRetorno>

Exemplos:
| CodigoTextoSisloc | MensagemDeRetorno                                                                                                        |
| 51                | Texto de ID 63 foi atualizado/sincronizado com sucesso! Ultima atualização desse registro no sisloc: 23/01/2024 07:58:54 |

