#language: pt
#ExibirContas
#Delphi


Funcionalidade: Exibir as contas bancárias relacionada a agência
  Como exibir as contas bancárias relacionada a agência
  Eu quero visualizar as contas bancárias relacionada a agência
  Para utilizar nos controles das contas bancárias relacionada a agência


@Cenario1
@Automatizar
@ExibirContas
Esquema do Cenario: Exibir contas relacionado ao banco
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Agência bancária"
E clicar em "Pesquisar"
E selecionar <NAgencia>
Quando clicar "Exibir Contas" no menu lateral
Então abre grid com a "Conta" relacionado
 
Exemplos:
| NAgencia |
| 001    |