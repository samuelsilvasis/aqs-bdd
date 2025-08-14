#language: pt
#Projeto
#Delphi


Funcionalidade: Cadastro de projetos para que seja possível determinar receita/despesas das atividades
  Como cadastrar projetos
  Eu quero determinar receita/despesas das atividades
  Para utilizar nas atividades no qual seja possível determinar receita/despesas


@Cenario1
@Automatizar
@Projeto
Esquema do Cenario: Cadastrar projetos com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Tesouraria"
E acessar "Classificação financeira"
E acessar "Projetos"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@Projeto
Esquema do Cenario: Cadastrar projeto com nível de acesso
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Tesouraria"
E acessar "Classificação financeira"
E acessar "Projetos"
Quando clicar em "Adicionar"
E inserir <Descricao>
E inserir <Data>
E inserir <LimiteReceita>
E inserir <LimiteDespesa>
E clicar "Salvar"
Então grava dados
 
Exemplos:
| Descricao | Data       | LimiteReceita | LimiteDespesa |
| Teste AQS | 20/06/2024 | 10000         | 10000         |



@Cenario3
@Automatizar
@Projeto
Cenario: Cadastrar projeto automaticamente através do parâmetro Habilitar O Processo Projeto Automático
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Tesouraria"
E acessar "Classificação financeira"
E acessar "Projetos"
Quando clicar em "Pesquisar"
Então exibe projetos com número da ficha de locação e nome do cliente