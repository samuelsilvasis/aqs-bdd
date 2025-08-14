#language: pt
#Sublocacao
#Delphi


Funcionalidade: Cadastrar um equipamento sublocado
  Como cadastrar um equipamento sublocado de outra locadora
  Eu quero gerenciar equipamentos sublocados
  Para monitor equipamentos de outra locadoras que estão sublocados


@Cenario1
@Automatizar
@Sublocacao
Esquema do Cenario: Cadastrar sublocação com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Estoque"
E acessar "Sublocação"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@Sublocacao
Esquema do Cenario: Cadastrar cabeçalho sublocação
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Sublocação"
Quando clicar em "+Adicionar"
E selecionar aba "Dados"
E inserir <Sublocadora>
E inserir <Funcionario>
E inserir <Tipo>
E inserir <QTDias>
E preencher demais campos
E clicar em "Salvar"
Então grava dados

Exemplos:
| Sublocadora       | Funcionario | Tipo    | QTDias |
| Teste sublocadora | Teste AQS   | Entrada | 1      |



@Cenario3
@Automatizar
@Sublocacao
Esquema do Cenario: Cadastrar cabeçalho da sublocação e cadastrar produto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Sublocação"
Quando clicar em "+Adicionar"
E selecionar aba "Dados"
E inserir <Sublocadora>
E inserir <Funcionario>
E inserir <Tipo>
E inserir <QTDias>
E preencher demais campos
E clicar em "Salvar"
Então grava dados
E clicar "+Adicionar Produto"
E inserir <Produto>
E inserir <Quantidade>
E inserir <ValorUnitario>
E clicar em "Salvar"

Exemplos:
| Sublocadora       | Funcionario | Tipo    | QTDias | Produto | Quantidade | ValorUnitario |
| Teste sublocadora | Teste AQS   | Entrada | 1      | 1       | 1          | 10            |



@Cenario4
@Automatizar
@Sublocacao
Esquema do Cenario: Atualizar estoque de uma sublocação equipamento não patrimôniado
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Sublocação"
Quando clicar em "+Adicionar"
E preencher campos disponíveis
E clicar em "Salvar"
E preencher campos disponíveis
E clicar em "Salvar"
E clicar "Atualizar estoque"
E semite <MensagemDeRetorno>
E selecionar "Sim"
Então atualiza o estoque

Exemplos:
| Sublocadora       | Funcionario | Tipo    | QTDias | Produto | Quantidade | ValorUnitario |MensagemDeRetorno|
| Teste sublocadora | Teste AQS   | Entrada | 1      | 1       | 1          | 10            |Confirma a atualização do estoque dos equipamentos desta sublocação?|



@Cenario5
@Automatizar
@Sublocacao
Esquema do Cenario: Atualizar estoque de uma sublocação equipamento patrimôniado
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Sublocação"
Quando clicar em "+Adicionar"
E preencher campos disponíveis
E clicar em "Salvar"
E preencher campos disponíveis
E clicar em "Salvar"
E clicar "Patrimônio"
E preencher campos disponíveis
E clicar "Gravar"
E clicar "Atualizar estoque"
E semite <MensagemDeRetorno>
E selecionar "Sim"
Então atualiza o estoque

Exemplos:
| Sublocadora       | Funcionario | Tipo    | QTDias | Produto | Quantidade | ValorUnitario | MensagemDeRetorno                                                    |
| Teste sublocadora | Teste AQS   | Entrada | 1      | 1       | 1          | 10            | Confirma a atualização do estoque dos equipamentos desta sublocação? |



@Cenario6
@Automatizar
@Sublocacao
Esquema do Cenario: Gerar NF de uma sublocação
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Sublocação"
Quando clicar em "+Adicionar"
E preencher campos disponíveis
E clicar em "Salvar"
E preencher campos disponíveis
E clicar em "Salvar"
E clicar "Patrimônio"
E preencher campos disponíveis
E clicar "Gravar"
E clicar "Atualizar estoque"
E semite <MensagemDeRetorno>
E selecionar "Sim"
E atualiza o estoque
E clicar "Gerar Nota Fiscal"
E valida parâmetro <ImportarXMLEntradaDeSublocacaoEValidar> em parâmetros geral, aba "Nota fiscal" e sub aba "Parâmetros 4"
E preencher dados
Então emite a nota fiscal

Exemplos:
| Sublocadora       | Funcionario | Tipo    | QTDias | Produto | Quantidade | ValorUnitario | MensagemDeRetorno                                                    | ImportarXMLEntradaDeSublocacaoEValidar |
| Teste sublocadora | Teste AQS   | Entrada | 1      | 1       | 1          | 10            | Confirma a atualização do estoque dos equipamentos desta sublocação? | Validar quantidade de itens/NCM        |