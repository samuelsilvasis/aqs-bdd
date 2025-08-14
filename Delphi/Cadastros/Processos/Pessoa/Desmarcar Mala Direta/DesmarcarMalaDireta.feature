#language: pt
#DesmarcarMalaDireta
#Delphi


Funcionalidade: Desmarcar mala direta
  Como desmarcar mala direta no cadastro de pessoa
  Eu quero desmarcar a mala direta no cadastro de pessoa em massa
  Para desmarcar a mala direta do cadastro de pessoa em massa


@Cenario1
@Automatizar
@DesmarcarMalaDireta
Esquema do Cenario: Desmarcar com nível sem acesso
Dado acessar o sistema Sisloc com usuário SA
E acessar com nível "Sem Acesso"
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Desmarcar Mala Direta"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
|Usuário não tem permissão para executar esta operação.|



@Cenario2
@Automatizar
@DesmarcarMalaDireta
Esquema do Cenario: Desmarcar Mala direta no cadastro de Pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar "DesmarcarMalaDireta"
E apresenta a <MensagemDeRetorno>
E clicar em "Sim"
Então validar campo <EnviaMalaDireta> na aba Informações Adicionais
E grava dados
E emite <MensagemDeSucesso>

Exemplos:
| MensagemDeRetorno                                                                                       | EnviaMalaDireta | MensagemDeSucesso               |
| Todos as pessoas serão desmarcadas para o envio de mala direta. Esta operação é irreversivel. Confirma? | Não             | Operação executada com sucesso! |



@Cenario3
@Automatizar
@DesmarcarMalaDireta
Esquema do Cenario: Desmarcar Mala direta no cadastro de Pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar "DesmarcarMalaDireta"
E apresenta a <MensagemDeRetorno>
E clicar em "Sim"
Então validar campo <EnviaMalaDireta> na aba Informações Adicionais
E não grava dados

Exemplos:
| MensagemDeRetorno                                                                                       | EnviaMalaDireta |
| Todos as pessoas serão desmarcadas para o envio de mala direta. Esta operação é irreversivel. Confirma? | Sim             |


