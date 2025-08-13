#language: pt
#HistoricoManutencaoEquipamento
#Delphi


Funcionalidade: Relatório com histórico de manutenções do feitas no equipamento
  Como um usuário do Sisloc 
  Eu quero gerar relatório das manutenções do equipamento
  Para ter controle gerencial 


@Cenario1
@Automatizar
@HistoricoManutencaoEquipamento
Esquema do Cenario: Gerar relatório de Histórioco de Manutenção do Equipamento
Dado esteja logado no  Sisloc com usuário com acesso a Manutenção
E selecionar <Empresa>
E selecionar "Manutenção"
E selecionar "Relatórios"
E selecionar "Histórico de manutenções por Equipamento"
Quando clicar em "Tipo de manutenção"
E selecionar <Tipo>
E clicar "Relatório"
Então gera relatório 
 
Exemplos:
| Empresa | Tipo           |
| Matriz  | Teste Tipo AQS |



@Cenario2
@Automatizar
@HistoricoManutencaoEquipamento
Esquema do Cenario: Gerar relatório de Histórioco de Manutenção do Equipamento com tipo de Ordem de Manutenção inativo
Dado esteja logado no  Sisloc com usuário com acesso a Manutenção
E selecionar <Empresa>
E selecionar "Manutenção"
E selecionar "Relatórios"
E selecionar "Histórico de manutenções por Equipamento"
E esteja com <Tipo> inativo 
Quando clicar em "Tipo de manutenção"
Então não exibe tipo para selecionar
 
Exemplos:
| Empresa | Tipo           |
| Matriz  | Teste Tipo AQS |