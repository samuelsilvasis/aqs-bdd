#language: pt
#ExibirAgencia
#Delphi


Funcionalidade: Exibir as agência relacionada a conta bancária
  Como exibir agência bancária relacionada a conta bancária
  Eu quero gerenciar agência bancária relacionada a conta bancária
  Para utilizar nos controles das agências bancárias


@Cenario1
@Automatizar
@Banco
Esquema do Cenario: Exibir agências relacionado ao banco
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Banco"
E clicar em "Pesquisar"
E selecionar <NBanco>
Quando clicar "Exibir Agência" no menu lateral
Então abre grid com a "Agência" relacionado
 
Exemplos:
| NBanco |
| 001    |