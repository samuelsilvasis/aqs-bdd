#language: pt
#DesempenhoTecnicoDetalhado
#Delphi


Funcionalidade: Relatório do desempenho técnico na execução da manutenção
  Como um usuário do Sisloc 
  Eu quero gerar relatório do desempenho tecnico na manutenção
  Para ter controle gerencial 


@Cenario1
@Automatizar
@DesempenhoTecnicoDetalhado
Esquema do Cenario: Gerar relatório do desempenho técnico na manutenção 
Dado esteja logado no  Sisloc com usuário com acesso a Manutenção
E selecionar <Empresa>
E selecionar "Manutenção"
E selecionar "Relatórios"
E selecionar "Desempenho Técnico Detalhado"
Quando selecionar <Origem>
E clicar "Relatório"
Então gera relatório 
 
Exemplos:
| Empresa | Origem     |
| Matriz  | Manutenção |
