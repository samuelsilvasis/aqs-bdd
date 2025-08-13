#language: pt
#FaturasAGerarCaçamba
#Delphi


Funcionalidade: Gerar faturas na locação de caçamba
  Como gerar faturas de ordem de serviços de caçamba
  Eu quero gerenciar as faturas de ordem de serviço de caçamba
  Para geração de notas e financeiro da ordem de serviço de caçamba


@Cenario1
@Automatizar
@FaturasAGerarCaçamba
Esquema do Cenario: Efeutar o faturamento de uma ordem de caçamba sem acesso ao nível de acesso
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Locação de caçambas"
E acessar "Faturas a Gerar"
Quando selecionar em <OS>
E clicar "Faturar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| OS     | MensagemDeRetorno                                      |
| 446613 | Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@FaturasAGerarCaçamba
Esquema do Cenario: Efeutar o faturamento de uma ordem de caçamba
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação de caçambas"
E acessar "Faturas a Gerar"
Quando selecionar em <OS>
E clicar "Faturar"
E apresenta demonstrativo de faturamento
E apresenta <MensagemDeRetorno>
E clicar em "Sim"
Então gerar "Nota Fiscal"

Exemplos:
| OS     | MensagemDeRetorno             |
| 446613 | Confirma a geração da fatura? |



@Cenario3
@Automatizar
@FaturasAGerarCaçamba
Esquema do Cenario: Efeutar o faturamento de uma ordem de caçamba
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação de caçambas"
E acessar "Faturas a Gerar"
Quando selecionar em <OS>
E clicar "Faturar"
E apresenta demonstrativo de faturamento
E apresenta <MensagemDeRetorno>
E clicar em "Não"
Então não gerar "Nota Fiscal"

Exemplos:
| OS     | MensagemDeRetorno             |
| 446613 | Confirma a geração da fatura? |



@Cenario4
@Automatizar
@FaturasAGerarCaçamba
Esquema do Cenario: Efeutar o faturamento de uma ordem de caçamba de clientes diferente
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação de caçambas"
E acessar "Faturas a Gerar"
Quando selecionar em <OS>
E clicar "Faturar"
E apresenta demonstrativo de faturamento para cada cliente
E apresenta <MensagemDeRetorno>
E clicar em "Sim"
Então gerar "Nota Fiscal" para clientes separados

Exemplos:
| OS     | MensagemDeRetorno             |
| 446613 | Confirma a geração da fatura? |
| 446614 | Confirma a geração da fatura? |