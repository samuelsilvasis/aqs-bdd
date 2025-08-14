#language: pt
#CondicoesDePagamento
#Delphi


Funcionalidade: Cadastrar condição de pagamento
  Como cadastrar condições de pagamento no sistema
  Eu quero cadastrar condições de pagamento para automatizar a geração de parcelas.
  Para utilizar na rotinas de venda do sistema.


@Cenario1
@Automatizar
@CondicoesDePagamento
Esquema do Cenario: Cadastrar condição de pagamento com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Condições de pagamaneto"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@CondicoesDePagamento
Esquema do Cenario: Cadastrar condições de pagamento 
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Condições de pagamento"
Quando clicar em "Adicionar"
E preencher campo <CondicaoDePagamento>
E preencher campo <Descricao>
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados do cabeçalho
E clicar em "Adicionar registro"
E preencher campo <NDias>
E preencher campo <Porcentagem>
E clicar em "Salvar"
Então grava dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| CondicaoDePagamento | Descricao | NDias | Porcentagem | MensagemDeSucesso                         |
| A vista             | Dinheiro  | 0     | 100         | Condições de pagamento salvo com sucesso! |



@Cenario3
@Automatizar
@CondicoesDePagamento
Esquema do Cenario: Cadastrar condições de pagamento com percentual acima de 100%
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Condições de pagamento"
Quando clicar em "Adicionar"
E preencher campo <CondicaoDePagamento>
E preencher campo <Descricao>
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados do cabeçalho
E clicar em "Adicionar registro"
E preencher campo <NDias>
E preencher campo <Porcentagem>
E clicar em "Salvar"
Então grava dados
E apresenta a <MensagemDeRetorno>

Exemplos:
| CondicaoDePagamento | Descricao | NDias | Porcentagem | MensagemDeRetorno                                               |
| A vista             | Dinheiro  | 0     | 105         | A soma total das porcentagens das parcelas é diferente de 100%. |



@Cenario4
@Automatizar
@CondicoesDePagamento
Esquema do Cenario: Cadastrar condições de pagamento parcelado
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Condições de pagamento"
Quando clicar em "Adicionar"
E preencher campo <CondicaoDePagamento>
E preencher campo <Descricao>
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados do cabeçalho
E clicar em "Adicionar registro"
E preencher campo <NDias>
E preencher campo <Porcentagem>
E clicar em "Adicionar registro"
E preencher campo <NDias>
E preencher campo <Porcentagem>
E clicar em "Salvar"
E clicar em "Adicionar registro"
E preencher campo <NDias1>
E preencher campo <Porcentagem1>
E clicar em "Salvar"
Então grava dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| CondicaoDePagamento | Descricao | NDias | Porcentagem | NDias1 | Porcentagem1 | MensagemDeSucesso                         |
| Prazo               | 30 dias   | 0     | 50          | 30     | 50           | Condições de pagamento salvo com sucesso! |



@Cenario5
@Automatizar
@CondicoesDePagamento
Esquema do Cenario: Imprimir informações de condições de pagamento
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Condições de pagamento"
E "Pesquisar" condições de pagamento
Quando clicar em "Imprimir"
E selecionar <ModoDeImpressao>
E selecionar campos "MostrarColunas"
E selecionar <MarcarDesmarcarcolunas>
E clicar "Ok"
E exibe <MensagemDeRetorno>
Então exibe o resultado

Exemplos:
| MarcarDesmarcarcolunas | ModoDeImpressao   | MensagemDeRetorno                  |
| Marcar                 | Listagem Retrato  | Alguns campos não serão mostrados. |
| Desmarcar              | Listagem Paisagem | Alguns campos não serão mostrados. |
|                        | Ficha             |                                    |



@Cenario6
@Automatizar
@CondicoesDePagamento
Esquema do Cenario: Pesquisar condições de pagamento
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Condições de pagamento"
Quando clicar em "Pesquisar"
E validar <Status>
Então apresenta condições de pagamento

Exemplos:
| Status  |
| Inativo |
| Ativo   |



@Cenario7
@Automatizar
@CondicoesDePagamento
Esquema do Cenario: Editar condição de pagamenteo com nível sem acesso
Dado acessar o sistema Sisloc com usuário AQS Sem acesso
E acessar com nível "Sem Acesso"
E acessar "Cadastros"
E acessar "Condições de pagamento"
E clicar em "Pesquisar"
E selecionar "Condição de pagamenteo"
Quando alterar campos disponíveis
E clicar em "Salvar"
Então apresenta a <MensagemDeRetorno>
 
 Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario8
@Automatizar
@CondicoesDePagamento
Esquema do Cenario: Alterar condições de pagamento
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Condições de pagamento"
E clicar em "Pesquisar"
E clicar no cadastro
Quando altera campos disponíveis
Então grava dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| MensagemDeSucesso           |
| Cadastro salvo com sucesso! |



@Cenario9
@Automatizar
@CondicoesDePagamento
Esquema do Cenario: Excluir condição de pagamento com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Condições de pagamento"
E clicar em "Pesquisar"
E selecionar <ID>
Quando excluir "Condição de pagamento"
E emite <MensagemDeRetorno>
Então não exclui "Condições de pagamento"
 
Exemplos:
| ID | MensagemDeRetorno                                      |
| 1  | Usuário não tem permissão para executar esta operação. |


@Cenario10
@Automatizar
@CondicoesDePagamento
Esquema do Cenario: Excluir condições de pagamento sem relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Condições de pagamento"
E clicar em "Pesquisar"
E selecionar <ID>
Quando excluir "Condição de pagamento"
E emite <MensagemDeRetorno>
E clicar "Sim"
Então exclui "Condições de pagamento"
E apresenta a <MensagemDeSucesso>

Exemplos:
| ID | MensagemDeRetorno                                | MensagemDeSucesso              |
| 17 | Confirma exclusão do(s) seguinte(s) item(ns)? 17 | Cadastro excluido com sucesso! |



@Cenario11
@Automatizar
@CondicoesDePagamento
Esquema do Cenario: Excluir condições de pagamento sem relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Condições de pagamento"
E clicar em "Pesquisar"
E selecionar <ID>
Quando excluir "Condição de pagamento"
E emite <MensagemDeRetorno>
E clicar "Não"
Então não exclui "Condições de pagamento"

Exemplos:
| ID | MensagemDeRetorno                                |
| 17 | Confirma exclusão do(s) seguinte(s) item(ns)? 17 |



@Cenario12
@Automatizar
@CondicoesDePagamento
Esquema do Cenario: Excluir condições de pagamento com relacionamento em processo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Condições de pagamento"
E clicar em "Pesquisar"
E selecionar <ID>
Quando excluir "Condição de pagamento"
E emite <MensagemDeRetorno1>
E clicar "Sim"
Então emite <MensagemDeRetorno2>
E não exclui "Condições de pagamento"

Exemplos:
| ID | MensagemDeRetorno1                               | MensagemDeRetorno2                                                        |
| 17 | Confirma exclusão do(s) seguinte(s) item(ns)? 17 | Registro não pode ser excluído pois está relacionado a "Pedido de Venda": |