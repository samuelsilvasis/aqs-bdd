#language: pt
#Nivel
#Delphi


Funcionalidade: Configurar nivel de acesso 
  Como um usuário do Sisloc 
  Eu quero o nivel de acesso dos usuários 
  Para ter controle dos módulos do sistema  


Dado que esteja logado no Sisloc 


@Cenario1
@Automatizar
@Nivel 
Esquema do Cenario: Configurar nivel  
E esteja com usuário administrador 
E selecionar "Opções"
E selecionar "Configurações"
E selecionar "Nivel"
E clicar em "+"
E preencher os dados
E clicar "Salvar"
Quando clicar "Configurar"
E selecionar opções no <Formulario>
E <Configurar> o <Processo>
E clicar "Ok"
Então grava os dados 

Exemplos:
| Formulario                | Configurar | Processo                           |
| Parâmetros de Apontamento | Marcado    | Alterar parâmetro Tipo Faturamento |