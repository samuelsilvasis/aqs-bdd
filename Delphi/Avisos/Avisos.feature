#language: pt
#Avisos
#Delphi


Funcionalidade: Aviso de notificação 
  Como notificar o usuário de avisos na rotina do sistema.
  Eu quero notificar e avisar usuário de rotinas no sistema.
  Para utilizar e avisar usuários de rotinas que estão com alguma notificação


@Cenario1
@Automatizar
@Avisos
Esquema do Cenario: Aviso de rotinas com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Avisos"
Quando clicar na Notificação
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@Avisos
Esquema do Cenario: Aviso de desbloquear cliente adimplente
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Avisos"
Quando clicar em "Contas a Receber/Bloqueio de contas a Receber"
E exibe clientes adimplente bloqueado
E selecionar <Desbloquear>
E clicar "Ok"
Então desbloqueia usuário
 
Exemplos:
| Desbloquear |
| 01          |
| 02          |



@Cenario3
@Automatizar
@Avisos
Cenario: Aviso de desbloquear cliente inadimplente
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Avisos"
Quando clicar em "Contas a Receber/Bloqueio de contas a Receber"
Então não exibe clientes adimplente bloqueado