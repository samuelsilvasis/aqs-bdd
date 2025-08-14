#language: pt
#ManutencaoPreventiva
#Delphi


Funcionalidade: Exibe manutenções preventivas para executar 
  Como um Usuário do Sisloc 
  Eu quero controlar manutenções preventivas 
  Para gerenciar as manutenções preventivas 


@Cenario1
@Automatizar
@ManutencaoPreventiva
Esquema do Cenario: Exibir ordens de manutenção preventiva 
Dado esteja logado no Sisloc com Usuário com acesso a manutenção
E selecionar <Empresa>
E acessar "Manutenção"
E acessar "Manutenção Preventiva a Executar"
Quando clicar "Filtrar"
Então exibe ordens de manutenções preventivas com tipo de Ordem de Manutenção 

Exemplos:
| Empresa | 
| Matriz  | 
