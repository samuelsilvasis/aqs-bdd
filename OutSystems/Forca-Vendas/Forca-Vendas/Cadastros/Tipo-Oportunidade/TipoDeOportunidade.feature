#language: pt
#TipoDeOportunidade
#ForcaDeVendasWeb


Funcionalidade: Cadastrar o tipo de oportunidade a ser utilizado no cadastro de propostas, oportunidades e demais processos do Força de Vendas.
  Como um usuário do Forca de Vendas Web
  Eu quero cadastrar um tipo de oportunidade 
  Para utilizar no cadastros dos processos do Força de Vendas 


Dado Esteja logado no ForcaDeVendas Web 


@Cenario1
@Manual
@TipoDeOportunidade
Esquema do Cenario: Cadastrar tipo de oportunidade
E clicar em "Cadastros"
E clicar em "Tipo de Oportunidade"
Quando clicar "+ Tipo de Oportunidade"
E marcar <Status>
E preencher <Descricao>
E clicar em "Salvar"
Entao grava os dados 
E apresenta <MensagemCriacao>

Exemplos: 
| Status | Descricao | MensagemCriacao              |
| Sim    | AQS       | Atividade criada com Sucesso |
| Não    | AQS 2     | Atividade criada com Sucesso |



@Cenario2
@Automatizar
@TipoDeOportunidade
Cenario: Atualizar listagem 
E clicar em "Cadastros"
E clicar em "Tipo de Oportunidade"
Quando clicar "Atualizar"
Entao atualiza listagem 



@Cenario3
@Manual
@TipoDeOportunidade
Cenario: Filtros  
E clicar em "Cadastros"
E clicar em "Tipo de Oportunidade"
Quando filtros 
E preenhcer os dados 
E clicar "Filtrar"
Entao exibe dados do filtros



@Cenario4
@Automatizar
@TipoDeOportunidade
Esquema do Cenario: Excluir tipo de oportunidade
E clicar em "Cadastros"
E clicar em "Tipo de Oportunidade"
Quando clicar "Excluir"
E confirmar "Sim"
Entao exclui o dado   
E retorna <MensagemExclusao>

Exemplos:
| MensagemExclusao               |
| Registro excluído com sucesso! |



@Cenario5
@Manual
@TipoDeOportunidade
Esquema do Cenario: Auditoria oportunidade
E clicar em "Cadastros"
E clicar em "Tipo de Oportunidade"
Quando clicar "Auditoria"
E clicar "Ação"
Entao exibe <Alerta> 

Exemplos: 
| Alerta                                                                                                                                                                        |
| {"Id":37,"Descricao":"aqs","InsertedAt":"2024-01-22T13:58:47Z","InsertedUserId":1146,"UpdatedAt":"2024-01-22T13:58:47Z","UpdatedUserId":1146,"foOportunidadeTipoAtivoId":399} |



@Cenario6
@Manual
@TipoDeOportunidade
Esquema do Cenario: Editar tipo de oportunidade
E clicar em "Cadastros"
E clicar em "Tipo de Oportunidade"
Quando clicar "Ação"
E preenhcer os dados 
E clciar em "Salvar"
Entao grava os dados   
E retorna <MensagemDeRetorno>

Exemplos:
| MensagemDeRetorno                                     |
| Ocorrência 'Atraso na entrega' atualizada com sucesso |
