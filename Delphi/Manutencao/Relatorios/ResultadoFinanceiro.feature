#language: pt
#ResultadoFinanceiro
#Delphi


Funcionalidade: Relatório do resultado financeiro de manutenções do feitas no equipamento
  Como um usuário do Sisloc 
  Eu quero gerar relatório do resultado financeiro das manutenções do equipamento
  Para ter controle gerencial 


@Cenario1
@Automatizar
@ResultadoFinanceiro
Esquema do Cenario: Gerar relatório de Resultado Financeiro
Dado esteja logado no  Sisloc com usuário com acesso a Manutenção
E selecionar <Empresa>
E selecionar "Manutenção"
E selecionar "Relatórios"
E selecionar "Resultado Financeiro"
Quando clicar em "Tipo de manutenção"
E selecionar <Tipo>
E clicar "Relatório"
Então gera relatório 
 
Exemplos:
| Empresa | Tipo           |
| Matriz  | Teste Tipo AQS |



@Cenario2
@Automatizar
@ResultadoFinanceiro
Esquema do Cenario: Gerar relatório de Resultado Financeiro com tipo de Ordem de Manutenção inativo
Dado esteja logado no  Sisloc com usuário com acesso a Manutenção
E selecionar <Empresa>
E selecionar "Manutenção"
E selecionar "Relatórios"
E selecionar "Resultado Financeiro"
E esteja com <Tipo> inativo 
Quando clicar em "Tipo de manutenção"
Então não exibe tipo para selecionar
 
Exemplos:
| Empresa | Tipo           |
| Matriz  | Teste Tipo AQS |