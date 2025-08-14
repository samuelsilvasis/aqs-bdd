#language: pt
#CancelarItensMapa
#Delphi


Funcionalidade: Cancelar itens no mapa de cotação.
  Como cancelar o item de uma solicitação de compras no mapa de cotação
  Eu quero cancelar o item no mapa de cotação
  Para que o item fiquei com status de cancelado e participe do mapa de cotação.


Dado acessar o sistema Sisloc com usuário


@Cenario1
@Automatizar
@CancelarItensMapa
Cenario: Cancelar itens no mapa de cotação
E clicar em "CancelarItensMapa"
E selecionar o item a ser cancelado
Quando clicar em "Ok"
Então remove item no mapa de cotação