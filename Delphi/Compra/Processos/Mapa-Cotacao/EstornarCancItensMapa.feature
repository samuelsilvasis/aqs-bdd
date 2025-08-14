#language: pt
#EstornarCanc.ItensMapa
#Delphi


Funcionalidade: Estornar o cancelamento de itens no mapa de cotação.
  Como estonar o item cancelado de uma solicitação de compras no mapa de cotação
  Eu quero estornar o item cancelado no mapa de cotação
  Para que o item participe do mapa de cotação.


Dado acessar o sistema Sisloc com usuário


@Cenario1
@Automatizar
@CancelarItensMapa
Cenario: Cancelar itens no mapa de cotação
E clicar em "EstornarCancItensMapa"
E selecionar o item a ser cancelado
Quando clicar em "Ok"
Então insere item no mapa de cotação