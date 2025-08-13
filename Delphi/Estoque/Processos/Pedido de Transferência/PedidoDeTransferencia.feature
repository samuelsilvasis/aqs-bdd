#language: pt
#PedidoDeTransferencia
#Delphi


Funcionalidade: Cadastrar um pedido de transferência
  Como transferir produto de uma almoxarifado para outro dentro de uma mesma empresa e local
  Eu quero transferiar produtos de uma almoxarifado de origem para uma almoxarifado de destino dentro de uma mesma empresa e local
  Para transferir produtos entre almocaridados no módulo multiestoque


@Cenario1
@Automatizar
@PedidoDeTransferencia
Esquema do Cenario: Cadastrar pedido de transferência com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Estoque"
E acessar "Pedido de transferência"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@PedidoDeTransferencia
Esquema do Cenario: Cadastrar cabeçalho pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Pedido de transferência"
Quando clicar em "+Adicionar"
E selecionar aba "Dados"
E inserir <Origem>
E inserir <Destino>
E clicar em "Salvar"
Então grava dados

Exemplos:
| Origem       | Destino       |
| Teste origem | Teste destino |



@Cenario3
@Automatizar
@PedidoDeTransferencia
Esquema do Cenario: Cadastrar cabeçalho pedido de compra e cadastrar produto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Pedido de transferência"
Quando clicar em "+Adicionar"
E selecionar aba "Dados"
E inserir <Origem>
E inserir <Destino>
E clicar em "Salvar"
Então grava dados
E clicar "+Adicionar Produto"
E inserir <Produto>
E inserir <Quantidade>
E clicar em "Salvar"

Exemplos:
| Origem       | Destino       | Produto       | Quantidade |
| Teste origem | Teste destino | Produto teste | 1          |



@Cenario4
@Automatizar
@PedidoDeTransferencia
Esquema do Cenario: Gerar NF de um pedido de transferência
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Pedido de transferência"
Quando clicar em "+Adicionar"
E selecionar aba "Dados"
E preencher campos disponíveis
E clicar em "Salvar"
E preencher campos disponíveis
E clicar em "Salvar"
E clicar "Gerar Nota Fiscal"
E selecionar <TIPOES>
E selecionar <TipoDeOperacao>
Então gera nota fiscal de transferência

Exemplos:
| TipoES  | TipoDeOperacao |
| Entrada | Entrada        |



@Cenario5
@Automatizar
@PedidoDeTransferencia
Esquema do Cenario: Estornar NF de um pedido de transferência
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Pedido de transferência"
Quando clicar em "+Adicionar"
E selecionar aba "Dados"
E preencher campos disponíveis
E clicar em "Salvar"
E preencher campos disponíveis
E clicar em "Salvar"
E clicar "Estornar NF"
E emite <MensagemDeRetorno>
E clicar em "Sim"
Então estorna nota fiscal de transferência

Exemplos:
| MensagemDeRetorno                             |
| Deseja estornar nota fiscal de transferência? |



@Cenario6
@Automatizar
@PedidoDeTransferencia
Esquema do Cenario: Estornar NF de um pedido de transferência com nota emitida
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Pedido de transferência"
Quando clicar em "+Adicionar"
E selecionar aba "Dados"
E preencher campos disponíveis
E clicar em "Salvar"
E preencher campos disponíveis
E clicar em "Salvar"
E clicar "Estornar NF"
E emite <MensagemDeRetorno>
E clicar em "Sim"
Então emite <MensagemDeSucesso>

Exemplos:
| MensagemDeRetorno                             | MensagemDeSucesso                                          |
| Deseja estornar nota fiscal de transferência? | Não foi possível executar o processo. Nota fiscal emitida! |



@Cenario7
@Automatizar
@PedidoDeTransferencia
Esquema do Cenario: Pedido de transferência com validação do equipamento com conjunto em manutenção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Pedido de transferência"
Quando clicar em "+Adicionar"
E selecionar aba "Dados"
E inserir <Origem>
E inserir <Destino>
E clicar em "Salvar"
Então grava dados
E clicar "+Adicionar Produto" com conjunto
E inserir <Produto>
E inserir <Quantidade>
E clicar em "Salvar"
E emite <MensagemDeRetorno>

Exemplos:
| Origem       | Destino       | Produto       | Quantidade | MensagemDeRetorno                      |
| Teste origem | Teste destino | Produto teste | 1          | Equipamento de conjunto na manutenção. |



@Cenario8
@Automatizar
@PedidoDeTransferencia
Esquema do Cenario: Gerar NF de um pedido de transferência com validação do parâmetro geral de NF-e emitido por terceiros (Nota fiscal > Parâmetros 4)
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Pedido de transferência"
Quando clicar em "+Adicionar"
E selecionar aba "Dados"
E preencher campos disponíveis
E clicar em "Salvar"
E preencher campos disponíveis
E clicar em "Salvar"
E clicar "Gerar Nota Fiscal"
E valida parâmetro <ImportarXMLNoPedidoDeTransferenciaEValidar> em parâmetros geral, aba "Nota fiscal" e sub aba "Parâmetros 4"
E selecionar <TIPOES>
E selecionar <TipoDeOperacao>
Então gera nota fiscal de transferência

Exemplos:
| TipoES  | ImportarXMLNoPedidoDeTransferenciaEValidar | TipoDeOperacao |
| Entrada | Validar quantidade de itens/NCM            | Entrada        |