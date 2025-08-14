#language: pt
#RelatorioDeAvaria
#Delphi


Funcionalidade: Exibir resultados de avaria de equipamento
  Como exibir resultado de avaria de equipamentos
  Eu quero verificar avaria de equipamentos na devolução de equipamentos locados
  Para exibir resultados de equipamentos avariados na devolução


@Cenario1
@Automatizar
@RelatorioDeAvaria
Cenario: Exibir relatório de avaria com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Locação"
E acessar "Relatórios"
Quando acessar "Relatório de Avaria"
Então não apresenta a rotina



@Cenario2
@Automatizar
@RelatorioDeAvaria
Cenario: Exibir relatório de avaria
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Relatórios"
Quando acessar "Relatório de Avaria"
E preencher campos disponíveis
E clicar "Relatório"
Então exibe resultado