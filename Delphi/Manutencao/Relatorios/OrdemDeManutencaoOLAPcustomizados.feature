#language: pt
#OrdemDeManutencaoOLAP
#Delphi


Funcionalidade: Relatório com histórico de manutenções do feitas no equipamento
  Como um usuário do Sisloc 
  Eu quero gerar relatório das manutenções do equipamento
  Para ter controle gerencial 


@Cenario1
@Automatizar
@OrdemDeManutencaoOLAPcustomizado
Esquema do Cenario: Gerar relatório de ordem de manutenções do Equipamento OLAP com Campo Customizado
Dado esteja logado no  Sisloc com usuário com acesso a Manutenção
E selecionar <Empresa>
E selecionar "Manutenção"
E selecionar "Relatórios"
E selecionar "Relatório de Ordem de Manutenção OLAP - Campo Customizado"
Quando clicar em "Tipo de manutenção"
E selecionar <Tipo>
E clicar "Relatório"
Então gera relatório 
 
Exemplos:
| Empresa | Tipo           |
| Matriz  | Teste Tipo AQS |



@Cenario2
@Automatizar
@OrdemDeManutencaoOLAPcustomizado
Esquema do Cenario: Gerar relatório de ordem de manutenções OLAP com Campo Customizado com tipo de Ordem de Manutenção inativo
Dado esteja logado no  Sisloc com usuário com acesso a Manutenção
E selecionar <Empresa>
E selecionar "Manutenção"
E selecionar "Relatórios"
E selecionar "Relatório de Ordem de Manutenção OLAP - Campo Customizado"
E esteja com <Tipo> inativo 
Quando clicar em "Tipo de manutenção"
Então não exibe tipo para selecionar
 
Exemplos:
| Empresa | Tipo           |
| Matriz  | Teste Tipo AQS |