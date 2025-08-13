#language: pt
#ControleDeEmprestimosFinanciamentos
#Delphi


Funcionalidade: Controle de empréstimos e financiamentos
  Como controlar empréstimos e financiamentos no sistema
  Eu quero cadastrar empréstimos e financiamentos pelo sistema
  Para utilizar no processo de cadastro empréstimos e financiamentos pelo sistema


@Cenario1
@Automatizar
@ControleDeEmprestimosFinanciamentos
Esquema do Cenario: Cadastrar Controle de Empréstimos/Financiamentos com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Tesouraria"
E acessar "Controle de Empréstimos/Financiamentos"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@ControleDeEmprestimosFinanciamentos
Esquema do Cenario: Cadastrar Controle de Empréstimos/Financiamentos
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Tesouraria"
E acessar "Controle de Empréstimos/Financiamentos"
Quando clicar em "+Adicionar"
E selecionar aba "Pretações"
E inserir <Empresa>
E inserir <NumeroContrato>
E inserir <Descricao>
E inserir <DataContrato>
E inserir <TipoContrato>
E inserir <Financeira>
E inserir <ContaBancaria>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| Empresa   | NumeroContrato | Descricao        | DataContrato | TipoContrato  | Financeira  | ContaBancaria |
| Matriz BH | 001            | Teste Financeira | 12/08/2024   | Financiamento | Banco teste | Itaú          |
| Matriz BH | 001            | Teste Financeira | 12/08/2024   | Empréstimo    | Banco teste | Itaú          |



@Cenario3
@Automatizar
@ControleDeEmprestimosFinanciamentos
Esquema do Cenario: Cadastrar Controle de Empréstimos/Financiamentos
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Tesouraria"
E acessar "Controle de Empréstimos/Financiamentos"
Quando clicar em "+Adicionar"
E selecionar aba "Pretações"
E inserir <Empresa>
E inserir <NumeroContrato>
E inserir <Descricao>
E inserir <DataContrato>
E inserir <TipoContrato>
E inserir <Financeira>
E inserir <ContaBancaria>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| Empresa   | NumeroContrato | Descricao        | DataContrato | TipoContrato  | Financeira  | ContaBancaria |
| Matriz BH | 001            | Teste Financeira | 12/08/2024   | Financiamento | Banco teste | Itaú          |
| Matriz BH | 001            | Teste Financeira | 12/08/2024   | Empréstimo    | Banco teste | Itaú          |