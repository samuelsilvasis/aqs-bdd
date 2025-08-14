#language: pt
#PedidoDeVenda
#Delphi


Funcionalidade: Cadastrar pedido de vendas no sistema
  Como cadastrar um pedido de venda no sistema
  Eu quero vender produtos através do sistema
  Para utilizar no meu controle de estoque e financeiro de produtos vendidos


@Cenario1
@Automatizar
@PedidoDeVenda
Esquema do Cenario: Cadastrar pedido de venda com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Venda"
E acessar "Pedido de venda"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@PedidoDeVenda
Esquema do Cenario: Cadastrar pedido de venda no sistema
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Pedido de venda"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Cliente>
E preencher campo <TipoDeVenda>
E preencher campo <Transportadora>
E preencher campo <Vendedor>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| Cliente | TipoDeVenda | Transportadora | Vendedor |
| 1       | 1.202       | 7              | 2        |



@Cenario3
@Automatizar
@PedidoDeVenda
Esquema do Cenario: Cadastrar pedido de venda e inserir produto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Pedido de venda"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Cliente>
E preencher campo <TipoDeVenda>
E preencher campo <Transportadora>
E preencher campo <Vendedor>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E selecionar aba "Produtos"
E clicar "Adicionar"
E inserir <Produto>
E inserir <Quantiadade>
E inserir <VlUnitario>
E clicar em "Salvar"

Exemplos:
| Cliente | TipoDeVenda | Transportadora | Vendedor | Produto | Quantiadade | VlUnitario |
| 1       | 1.202       | 7              | 2        | 1       | 10          | 100        |



@Cenario4
@Automatizar
@PedidoDeVenda
Esquema do Cenario: Aprovar pedido de venda
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Pedido de venda"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E selecionar aba "Produtos"
E clicar "Adicionar"
E preencher campos disponíveis
E clicar em "Salvar"
E clicar em "Aprovar pedido"
E inserir <Responsavel>
E clicar "Ok"
E aprova o pedido de venda


Exemplos:
| Responsavel |
| AQS Teste   |



@Cenario5
@Automatizar
@PedidoDeVenda
Esquema do Cenario: Gerar NF do pedido de venda
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Pedido de venda"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E selecionar aba "Produtos"
E clicar "Adicionar"
E preencher campos disponíveis
E clicar em "Salvar"
E clicar em "Aprovar pedido"
E inserir <Responsavel>
E clicar "Ok"
E aprova o pedido de venda
E clicar "Gerar NF"
E gera NF do pedido de venda

Exemplos:
| Responsavel |
| AQS Teste   |



@Cenario6
@Automatizar
@PedidoDeVenda
Esquema do Cenario: Criar pedido de venda com validação de inserção de e-mail
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Pedido de venda"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Cliente>
E validar "Informação e-mail para envio do faturamento no pedido de compra" nos parâmetros geral sub aba parâmetro 1
E insere "e-mail" no campo envio de "e-mail"
E preencher campo <TipoDeVenda>
E preencher campo <Transportadora>
E preencher campo <Vendedor>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| Cliente | TipoDeVenda | Transportadora | Vendedor |
| 1       | 1.202       | 7              | 2        |



@Cenario7
@Automatizar
@PedidoDeVenda
Esquema do Cenario: Criar pedido de venda com validação de inserção de e-mail mas sem informar e-mail no cadastro da Pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Pedido de venda"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Cliente>
E validar "Informação e-mail para envio do faturamento no pedido de compra" nos parâmetros geral sub aba parâmetro 1
E não insere "e-mail" no campo envio de "e-mail"
E preencher campo <TipoDeVenda>
E preencher campo <Transportadora>
E preencher campo <Vendedor>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| Cliente | TipoDeVenda | Transportadora | Vendedor |
| 1       | 1.202       | 7              | 2        |



@Cenario8
@Automatizar
@PedidoDeVenda
Esquema do Cenario: Gerar devolução do pedido de venda sem produto patrimôniado
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Pedido de venda"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Devolução Venda"
E clicar "Gerar devolução"
E selecionar <Produto>
E informar <QtADevolver>
E clicar em "Ok"
Então grava dados e gera devolução

Exemplos:
| Numero | Produto | QtADevolver |
| 024648 | 1       | 1           |



@Cenario9
@Automatizar
@PedidoDeVenda
Esquema do Cenario: Gerar devolução do pedido de venda com produto patrimôniado
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Pedido de venda"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Devolução Venda"
E clicar "Gerar devolução"
E selecionar <Produto>
E selecinar "Patrimônio"
E clicar em "Ok"
Então grava dados e gera devolução

Exemplos:
| Numero | Produto |
| 024648 | 1       |



@Cenario10
@Automatizar
@PedidoDeVenda
Esquema do Cenario: Gerar devolução do pedido de venda com NF
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Pedido de venda"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Devolução Venda"
E clicar "Gerar devolução"
E selecionar <Produto>
E selecinar "Patrimônio"
E clicar em "Ok"
Então grava dados e gera devolução
E clicar "Gerar NF"
E gera Nf

Exemplos:
| Numero | Produto |
| 024648 | 1       |



@Cenario11
@Automatizar
@PedidoDeVenda
Esquema do Cenario: Gerar devolução do pedido de venda com NF e validação de e-mail
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Pedido de venda"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Devolução Venda"
E clicar "Gerar devolução"
E selecionar <Produto>
E selecinar "Patrimônio"
E clicar em "Ok"
Então grava dados e gera devolução
E clicar "Gerar NF"
E gera Nf com e-mail informando no pedido de venda

Exemplos:
| Numero | Produto |
| 024648 | 1       |



@Cenario12
@Automatizar
@PedidoDeVenda
Esquema do Cenario: Enviar atividade de Pedido de Venda para o Rotas 
Dado que esteja logado no Sisloc com usuário com acesso a venda 
E acessar "Venda"
E acessar "Pedido de venda"
E selecionar "Processos"
E selecionar <Pedido>
E pedido de venda esteja com <Status>
E esteja com "Não" no campo "Atividade Rotas"
Quando clicar "Programar Entrega"
E preencher os dados 
E clicar "OK"
Então envia programação da atividade de Pedido de Venda para o rotas  
E apresenta <MensagemDeRetorno>
E cria registro na tela "Monitorar Atividades"
E <Grava> no campo "Atividade Rotas"

Exemplos:
| Pedido | Status      | MensagemDeRetorno                          | Grava |
| 15794  | Ag. estoque | Atividade criada com sucesso               | Sim   |
| 15794  | Ag. estoque | Erro na criação da atividade "Retorno API" | Não   |



@Cenario13
@Automatizar
@PedidoDeVenda
Esquema do Cenario: Reenviar atividade de Pedido de Vendas para o Rotas 
Dado que esteja logado no Sisloc com usuário com acesso a venda 
E acessar "Venda"
E acessar "Pedido de venda"
E selecionar "Processos"
E selecionar <Pedido>
E pedido de venda esteja com <Status>
E esteja com "Não" no campo "Atividade Rotas"
Quando clicar "Reenviar Programação"
E preencher os dados 
E clicar "Sim"
Então reenvia a programação da atividade de Ordem de Manutenção para o rotas  
E apresenta <MensagemDeRetorno>
E atualiza registro na tela "Monitorar Atividades"
E <Grava> no campo "Atividade de Rotas"

Exemplos:
| Pedido | Status      | MensagemDeRetorno                          | Grava |
| 15794  | Ag. estoque | Atividade criada com sucesso               | Sim   |
| 15794  | Ag. estoque | Erro na criação da atividade "Retorno API" | Não   |



@Cenario14
@Manual
@PedidoDeVenda
Esquema do Cenario: Inserir vários contatos na programação de entrega 
E selecionar "Venda"
E selecionar "Pedido de Venda"
E clicar "Pesquisar"
E selecionar <PedidoVenda>
E pedido de venda esteja com <Status>
E tenha contato preenchido no cadastro do <Cliente>
Quando clicar "Programar Entrega"
E preencher os dados 
E preencher <ContatoCliente>
E preencher <Contato>
E preencher <CelularWhatsApp>
E clicar "OK"
Então grava os dados 
E grava Contato Entrega

Exemplos:
| PedidoDeVenda | Status     | Cliente            | ContatoCliente | Contato       | CelularWhatsApp |
| 015801        | Ag.estoque | 5596 - aqs conta 6 | aqs contato    | (36)3535-4142 | (31)98080-6060  |



@Cenario15
@Manual
@PedidoDeVenda
Esquema do Cenario: Mais de 10 contatos cadastrados no cadastro do cliente
E selecionar "Venda"
E selecionar "Pedido de Venda"
E clicar "Pesquisar"
E selecionar <PedidoVenda>
E pedido de venda esteja com <Status>
E tenha contato preenchido no cadastro do <Cliente>
E tenha mais que 10 contatos na cadastro do cliente 
Quando clicar "Programar Entrega"
E preencher os dados 
E inserir mais de 10 contatos 
Então apresenta <MensagemDeRetorno>

Exemplos:
| PedidoDeVenda | Status     | Cliente            | MensagemDeRetorno                      |
| 015801        | Ag.estoque | 5596 - aqs conta 6 | Apenas 10 contatos podem ser inseridos |



@Cenario16
@MAutomatizar
@PedidoDeVenda
Esquema do Cenario: Validação do parâmetro de Beneficiário de Regime Especial no cadastro de pessoa
E selecionar "Venda"
E selecionar "Pedido de Venda"
E clicar "Adicionar"
E selecionar <Cliente>
E preencher demais campos disponíveis
Quando clicar "Salvar"
Então valida parâmetro "Beneficiário de Regime Especial" no cadastro de pessoa
E insere campo <AplicaDiferimento>

Exemplos:
| Cliente | AplicaDiferimento |
| 1       | Sim               |



@Cenario17
@MAutomatizar
@PedidoDeVenda
Esquema do Cenario: Validação do parâmetro de Beneficiário de Regime Especial no cadastro de pessoa
E selecionar "Venda"
E selecionar "Pedido de Venda"
E clicar "Adicionar"
E selecionar <Cliente>
E preencher demais campos disponíveis
Quando clicar "Salvar"
Então valida parâmetro "Beneficiário de Regime Especial" no cadastro de pessoa
E insere campo <AplicaDiferimento>

Exemplos:
| Cliente | AplicaDiferimento |
| 1       | Sim               |
| 1       | Não               |



@Cenario18
@MAutomatizar
@PedidoDeVenda
Esquema do Cenario: Gerar NF-e com validação do Beneficiário de Regime Especial ao gerar NF-e
E selecionar "Venda"
E selecionar "Pedido de Venda"
E clicar "Adicionar"
E selecionar <Cliente>
E selecionar <AplicaDiferimento>
E preencher demais campos disponíveis
Quando clicar "Salvar"
E calcula impostos de diferimento
E inserir "Produto" na aba 4 - produtos
E preencher campos diposnível
E "Aprovar Pedido"
E "Entregar Produto"
E "Gerar NF"
Então apresenta impostos na NF


Exemplos:
| Cliente | AplicaDiferimento |
| 1       | Sim               |



@Cenario19
@MAutomatizar
@PedidoDeVenda
Esquema do Cenario: Gerar NF-e com validação do Beneficiário de Regime Especial ao gerar NF-e
E selecionar "Venda"
E selecionar "Pedido de Venda"
E clicar "Adicionar"
E selecionar <Cliente>
E selecionar <AplicaDiferimento>
E preencher demais campos disponíveis
Quando clicar "Salvar"
E calcula impostos de diferimento
E inserir "Produto" na aba 4 - produtos
E preencher campos diposnível
E "Aprovar Pedido"
E "Entregar Produto"
E "Gerar NF"
Então não apresenta impostos na NF

Exemplos:
| Cliente | AplicaDiferimento |
| 1       | Não               |



@Cenario20
@MAutomatizar
@PedidoDeVenda
Esquema do Cenario: Gerar NF-e com validação do Beneficiário de Regime Especial ao gerar NF-e fora do estado
E selecionar "Venda"
E selecionar "Pedido de Venda"
E clicar "Adicionar"
E selecionar <Cliente>
E selecionar <AplicaDiferimento>
E preencher demais campos disponíveis
Quando clicar "Salvar"
E calcula impostos de diferimento
E inserir "Produto" na aba 4 - produtos
E preencher campos diposnível
E "Aprovar Pedido"
E "Entregar Produto"
E "Gerar NF"
Então não apresenta impostos na NF

Exemplos:
| Cliente | AplicaDiferimento |
| 1       | Sim               |



@Cenario21
@MAutomatizar
@PedidoDeVenda
Esquema do Cenario: Gerar NF-e com validação do Beneficiário de Regime Especial ao gerar NF-e com a finalidade
E selecionar "Venda"
E selecionar "Pedido de Venda"
E clicar "Adicionar"
E selecionar <Cliente>
E selecionar <AplicaDiferimento>
E selecionar <Finalidade>
E preencher demais campos disponíveis
Quando clicar "Salvar"
E calcula impostos de diferimento
E inserir "Produto" na aba 4 - produtos
E preencher campos diposnível
E "Aprovar Pedido"
E "Entregar Produto"
E "Gerar NF"
Então apresenta impostos na NF

Exemplos:
| Cliente | AplicaDiferimento | Finalidade       |
| 1       | Sim               | Aplicação final  |
| 1       | Sim               | Industrialização |



@Cenario22
@Automatizar
@PedidoDeVenda
Esquema do Cenario: Gerar pedido de venda com validação do equipamento com conjunto em manutenção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Pedido de venda"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Devolução Venda"
E clicar "Gerar devolução"
E selecionar <Produto>
E selecinar "Patrimônio"
E clicar em "Ok"
Então não grava dados
Exemplos:
| Numero | Produto |
| 024648 | 1       |



@Cenario23
@Automatizar
@PedidoDeVenda
Esquema do Cenario: Gerar devolução do pedido de venda sem produto patrimôniado e validação do parâmetro de NF-e emitido por terceiros
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Pedido de venda"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Devolução Venda"
E clicar "Gerar devolução"
E valida parâmetro <ImportarXMLDevolucaoDeVendaEValidar> em parâmetros geral, aba "Nota fiscal" e sub aba "Parâmetros 4"
E selecionar <Produto>
E informar <QtADevolver>
E clicar em "Ok"
Então grava dados e gera devolução

Exemplos:
| Numero | ImportarXMLDevolucaoDeVendaEValidar | Produto | QtADevolver |
| 024648 | Validar quantidade de itens/NCM     | 1       | 1           |



@Cenario24
@Automatizar
@PedidoDeVenda
Esquema do Cenario: Gerar devolução do pedido de venda com produto patrimôniado e validação do parâmetro de NF-e emitido por terceiros
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Pedido de venda"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Devolução Venda"
E clicar "Gerar devolução"
E valida parâmetro <ImportarXMLDevolucaoDeVendaEValidar> em parâmetros geral, aba "Nota fiscal" e sub aba "Parâmetros 4"
E selecionar <Produto>
E selecinar "Patrimônio"
E clicar em "Ok"
Então grava dados e gera devolução

Exemplos:
| Numero | ImportarXMLDevolucaoDeVendaEValidar | Produto |
| 024648 | Validar quantidade de itens/NCM     | 1       |



@Cenario25
@Automatizar
@PedidoDeVenda
Esquema do Cenario: Gerar devolução do pedido de venda com NF e validação do parâmetro de NF-e emitido por terceiros
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Pedido de venda"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Devolução Venda"
E clicar "Gerar devolução"
E valida parâmetro <ImportarXMLDevolucaoDeVendaEValidar> em parâmetros geral, aba "Nota fiscal" e sub aba "Parâmetros 4"
E selecionar <Produto>
E selecinar "Patrimônio"
E clicar em "Ok"
Então grava dados e gera devolução
E clicar "Gerar NF"
E gera Nf

Exemplos:
| Numero | ImportarXMLDevolucaoDeVendaEValidar | Produto |
| 024648 | Validar quantidade de itens/NCM     | 1       |



@Cenario26
@Automatizar
@PedidoDeVenda
Esquema do Cenario: Gerar devolução do pedido de venda com NF e validação de e-mail e validação do parâmetro de NF-e emitido por terceiros
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Venda"
E acessar "Pedido de venda"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Devolução Venda"
E clicar "Gerar devolução"
E valida parâmetro <ImportarXMLDevolucaoDeVendaEValidar> em parâmetros geral, aba "Nota fiscal" e sub aba "Parâmetros 4"
E selecionar <Produto>
E selecinar "Patrimônio"
E clicar em "Ok"
Então grava dados e gera devolução
E clicar "Gerar NF"
E gera Nf com e-mail informando no pedido de venda

Exemplos:
| Numero | ImportarXMLDevolucaoDeVendaEValidar | Produto |
| 024648 | Validar quantidade de itens/NCM     | 1       |