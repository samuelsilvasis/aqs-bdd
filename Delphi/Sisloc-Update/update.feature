#language: pt
#Update
#Delphi


Funcionalidade: Atualizar base do cliente 
  Como um usuário do Sisloc 
  Eu quero atualizar a base de dados 
  Para manter a base de dados atualizada 


@Cenario1
@Update 
Esquema do Cenario: Cadastrar agência bancária com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastos"
E acessar "Agência bancária"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |
