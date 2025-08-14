#language: pt
#ConfiguracoesDeApontamento
#Delphi


Funcionalidade: Configurar parâmetros de apontamento 
  Como um usuário do Sisloc 
  Eu quero definir as configurações de apontamento 
  Para o operário utilizar nos processos do trabalho 


Dado que esteja logado no Sisloc 


@Cenario1
@Automatizar
@ConfiguracoesDeApontamento
Cenario: Configurar parâmetros de apontamento 
E esteja com usuário administrador 
E selecionar "Opções"
E selecionar "Configurações"
E selecionar "Configuração de Apontamento"
Quando clicar em "+"
E preencher os dados 
E clicar "Salvar"
Então grava os dados



@Cenario2
@Automatizar
@ConfiguracoesDeApontamento
Cenario: Configurar parâmetros de apontamento com mínimo condicionado.
E esteja com usuário administrador 
E selecionar "Opções"
E selecionar "Configurações"
E selecionar "Configuração de Apontamento"
Quando clicar em "+"
E preencher os dados 
E clicar "Salvar"
Então grava os dados