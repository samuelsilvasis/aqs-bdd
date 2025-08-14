#language: pt
#OrdemDeManutencaoOLAP
#Delphi


Funcionalidade: Relatório com histórico de manutenções do feitas no equipamento
  Como um usuário do Sisloc 
  Eu quero gerar relatório das manutenções do equipamento
  Para ter controle gerencial 


@Cenario1
@Automatizar
@OrdemDeManutencaoOLAP
Esquema do Cenario: Gerar relatório de ordem de manutenções do Equipamento OLAP
Dado esteja logado no  Sisloc com usuário com acesso a Manutenção
E selecionar <Empresa>
E selecionar "Manutenção"
E selecionar "Relatórios"
E selecionar "Relatório de Ordem de Manutenção OLAP"
Quando clicar em "Tipo de manutenção"
E selecionar <Tipo>
E clicar "Relatório"
Então gera relatório 
 
Exemplos:
| Empresa | Tipo           |
| Matriz  | Teste Tipo AQS |



@Cenario2
@Automatizar
@OrdemDeManutencaoOLAP
Esquema do Cenario: Gerar relatório de ordem de manutenções OLAP do Equipamento com tipo de Ordem de Manutenção inativo
Dado esteja logado no  Sisloc com usuário com acesso a Manutenção
E selecionar <Empresa>
E selecionar "Manutenção"
E selecionar "Relatórios"
E selecionar "Relatório de Ordem de Manutenção OLAP"
E esteja com <Tipo> inativo 
Quando clicar em "Tipo de manutenção"
Então não exibe tipo para selecionar
 
Exemplos:
| Empresa | Tipo           |
| Matriz  | Teste Tipo AQS |