#language: pt
#ParametrosDeApontamento
#Delphi


Funcionalidade: Configurar parâmetros de apontamento 
  Como um usuário do Sisloc 
  Eu quero definir o parâmetro de apontamento 
  Para gerar o contrato com equipamento 


Dado que esteja logado no Sisloc 


@Cenario1
@Automatizar
@ParametrosDeApontamento
Cenario: Configurar parâmetro de apontamento 
E esteja com usuário administrador 
E selecionar "Locação"
E selecionar "Parâmetros de Apontamento"
Quando clicar em "+"
E preencher os dados
E clicar "Salvar"
Então grava os dados 
