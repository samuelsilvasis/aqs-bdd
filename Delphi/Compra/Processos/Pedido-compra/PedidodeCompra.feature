#language: pt
#Pedidodecompra
#Delphi


Funcionalidade: Cadastrar um pedido de compra
  Como uma rotina para cadastrar um pedido de compras ou importar XML de mercadoria
  Eu quero cadastrar um pedido de compra ou importar o XML
  Para utilizar no processo de cadastro de compra de produto ou serviço


@Cenario1
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Cadastrar pedido de compra com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Cadastrar cabeçalho pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "+Adicionar"
E selecionar aba "Dados"
E inserir <Alcada>
E inserir <Fornecedor>
E clicar em "Salvar"
Então grava dados

Exemplos:
| Alcada                 | Fornecendor                                 |
| Compra Produto/Serviço | 24 - AUTO NORTE DISTRIBUIDORA DE PECAS LTDA |



@Cenario3
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Cadastrar um pedido de compras com mercadoria
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "+Adicionar"
E selecionar aba "Dados"
E preencher os campos disponíveis
E clicar em "Salvar"
Então grava dados
E clicar em aba "4 - Produtos"
E clicar em "+Adicionar"
E inserir <Produto>
E inserir <Quantidade>
E inserir <Vlunitario>
E inserir <CFOP>
E preencher os campos disponíveis
E clicar em "Salvar"
E grava os dados

Exemplos:
| Produto | Quantidade | Vlunitario | CFOP  |
| 1       | 10         | 10         | 1.102 |



@Cenario4
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Cadastrar um pedido de compras com serviços
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "+Adicionar"
E selecionar aba "Dados"
E preencher os campos disponíveis
E clicar em "Salvar"
Então grava dados
E clicar em aba "5 - Serviços"
E clicar em "+Adicionar"
E inserir <Servico>
E inserir <Quantidade>
E inserir <Vlunitario>
E inserir <CFOP>
E preencher os campos disponíveis
E clicar em "Salvar"
E grava os dados

Exemplos:
| Servico | Quantidade | Vlunitario | CFOP  |
| 1       | 10         | 10         | 1.102 |



@Cenario5
@Automatizar
@PedidoDeCompra
Cenario: Cadastrar um pedido de compras com impostos e retenções
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "+Adicionar"
E selecionar aba "Dados"
E preencher os campos disponíveis
E clicar em "Salvar"
Então grava dados
E clicar em aba "2 - NF/Impostos/Retenções"
E preencher os campos disponíveis
E clicar em "Salvar"
E grava os dados



@Cenario6
@Automatizar
@PedidoDeCompra
Cenario: Cadastrar um pedido de compras com campos adicionais
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "+Adicionar"
E selecionar aba "Dados"
E preencher os campos disponíveis
E clicar em "Salvar"
Então grava dados
E clicar em aba "3 - Campos adicionais"
E preencher os campos disponíveis
E clicar em "Salvar"
E grava os dados



@Cenario7
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Cadastrar um pedido de compras com parcelas
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "+Adicionar"
E selecionar aba "Dados"
E preencher os campos disponíveis
E clicar em "Salvar"
Então grava dados
E clicar em aba "6 - Parcelas"
E inserir <NumeroDias>
E preencher os campos disponíveis
E clicar em "Salvar"
E grava os dados

Exemplos:
| NumeroDias |
| 1          |



@Cenario8
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Criar pedido de compras com validação de inserção de e-mail
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Cliente>
E validar "Informação e-mail para envio do faturamento no pedido de compra" nos parâmetros geral sub aba parâmetro 1
E insere "e-mail" no campo envio de "e-mail"
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| Cliente |
| 1       |



@Cenario9
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Criar pedido de venda com validação de inserção de e-mail mas sem informar e-mail no cadastro da Pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Cliente>
E validar "Informação e-mail para envio do faturamento no pedido de compra" nos parâmetros geral sub aba parâmetro 1
E não insere "e-mail" no campo envio de "e-mail"
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| Cliente | TipoDeVenda | Transportadora | Vendedor |
| 1       | 1.202       | 7              | 2        |



@Cenario10
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Gerar devolução do pedido de compra sem produto patrimôniado
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Devolução Compra"
E clicar "Gerar Compra"
E selecionar <Produto>
E informar <QtADevolver>
E clicar em "Ok"
Então grava dados e gera devolução

Exemplos:
| Numero | Produto | QtADevolver |
| 024648 | 1       | 1           |



@Cenario11
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Gerar devolução do pedido de compra com produto patrimôniado
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Devolução Compra"
E clicar "Gerar devolução"
E selecionar <Produto>
E selecinar "Patrimônio"
E clicar em "Ok"
Então grava dados e gera devolução

Exemplos:
| Numero | Produto |
| 024648 | 1       |



@Cenario12
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Gerar devolução do pedido de compra com NF
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Devolução Compra"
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



@Cenario13
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Gerar devolução do pedido de compra com NF e validação de e-mail
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Devolução Compra"
E clicar "Gerar devolução"
E selecionar <Produto>
E selecinar "Patrimônio"
E clicar em "Ok"
Então grava dados e gera devolução
E clicar "Gerar NF"
E gera Nf com e-mail informando no pedido de Compra

Exemplos:
| Numero | Produto |
| 024648 | 1       |



@Cenario14
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Acessar anotações do pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Anotações"
E clicar em "+Adicionar"
E clicar "Cancelar"
Então não grava dados

Exemplos:
| Numero |
| 024648 |



@Cenario15
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Adicionar anotações do pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Anotações"
E clicar em "+Adicionar"
E selecionar <Status>
E inserir <Assunto>
E preencher os campos disponíveis
E clicar "Salvar"
Então grava dados

Exemplos:
| Numero | Status    | Assunto  |
| 024648 | Anotações | Teste 01 |
| 024648 | Lembrete  | Teste 01 |



@Cenario16
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Adicionar anotações do pedido de compra com pendência alerta
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Anotações"
E clicar em "+Adicionar"
E selecionar <Status>
E inserir <Assunto>
E inserir <DtPrevista>
E preencher os campos disponíveis
E clicar "Salvar"
Então grava dados

Exemplos:
| Numero | Status           | Assunto  | DtPrevista |
| 024648 | Pendência alerta | Teste 01 | 29/04/2024 |



@Cenario17
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Excluir anotações do pedido de compra com pendência alerta
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Anotações"
E clicar em "Pesquisar"
E selecionar "Anotação"
E clicar "Excluir"
E emite <MensagemDeRetorno>
Então exclui anotação

Exemplos:
| Numero | MensagemDeRetorno                             |
| 024648 | Confirma exclusão do(s) seguinte(s) item(ns)? |



@Cenario18
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Adicionar anexos na anotações do pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Anotações"
E clicar em "+Adicionar"
E selecionar <Status>
E inserir <Assunto>
E preencher os campos disponíveis
E clicar "Salvar"
Então grava dados
E clicar em "Adicionar Anexo"
E selecionar "Arquivo"
E clicar "Ok"

Exemplos:
| Numero | Status    | Assunto  |
| 024648 | Anotações | Teste 01 |



@Cenario19
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Remover anexos na anotações do pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Anotações"
E clicar em "Pesquisar"
E selecionar "Anotação" com anexos
E clicar em "Remover Anexo"
E emite <MensagemDeRetorno>
E clicar "Ok"
Então remove anexo

Exemplos:
| Numero | Status    | Assunto  | MensagemDeRetorno                         |
| 024648 | Anotações | Teste 01 | Confirma a exclusão do anexo selecionado? |



@Cenario20
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Excluir anotações do pedido de compra com anexo
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E informar <Numero>
E clicar "Anotações"
E clicar em "Pesquisar"
E selecionar "Anotação"
E clicar "Excluir"
E emite <MensagemDeRetorno>
E clicar em "Sim"
Então exclui anotação

Exemplos:
| Numero | MensagemDeRetorno                             |
| 024648 | Confirma exclusão do(s) seguinte(s) item(ns)? |



@Cenario21
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Associar solicitação de compra no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "+Adicionar"
E selecionar aba "Dados"
E inserir <Alcada>
E inserir <Fornecedor>
E clicar em "Salvar"
Então grava dados
E esteja com mapa de cotação gerado
E selecionar "Associar Solicitação"
E inserir <Solicitacao>
E clicar em "Ok"
E grava dados
E insere <NumerodaSolicitacao>
E gera o <PedidodeCompra>

Exemplos:
| Solicitacao    | NumerodaSolicitacao | PedidodeCompra |
| 013391         | 013391              |                |
| 013564, 013663 | 013564, 013663      |                |



@Cenario22
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Desassociar solicitação de compra no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra" com mapa associado
E selecionar aba "Dados"
E selecionar "Associar Solicitação"
E selecionar "Todos"
E esteja com <Solicitacao>
E desmarcar <CheckBoxSolicitacao>
E clicar em "Ok"
Então limpa o campo "Número Solicitação"

Exemplos:
| Solicitacao    | CheckBoxSolicitacao |
| 013391         | Desmarcar           |
| 013564, 013663 | Desmarcar           |



@Cenario23
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Liberar valor teto no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E selecionar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
Quando selecionar "Liberar Valor Teto"
Então grava dados
E inserir <DataLiberacaoValorTeto>
E inserir <UsuarioLiberacao>
E grava o <PedidodeCompra>

Exemplos:
| DataLiberacaoValorTeto | UsuarioLiberacao  | PedidodeCompra |
| 25/09/2023 10:59       | 12 - CARLOS ANDRÉ |                |



@Cenario24
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar a liberação valor teto no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E selecionar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Estornar Liber. Valor Teto"
Então grava dados
E limpar <DataLiberacaoValorTeto>
E limpar <UsuarioLiberacao>
E grava o <PedidodeCompra>

Exemplos:
| DataLiberacaoValorTeto | UsuarioLiberacao | PedidodeCompra |
|                        |                  |                |



@Cenario25
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Autorizar pedido de compra sem parcelas cadastradas e com usuário com valor para autorização
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorização"
E selecionar "Parcelas não cadastradas. Marque para poder continuar"
E selecionar "Ok"
E grava dados
E selecionar "Solicitar Autorização"
E emite <MensagemDeRetorno1>
E Confirma "Sim"
E selecionar "Autorizar"
E emite <MensagemDeRetorno2>
E Confirma "Sim"
Então grava os dados

Exemplos:
| MensagemDeRetorno1                   | MensagemDeRetorno2                   |
| Confirma solicitação de autorização? | Confirma solicitação de autorização? |



@Cenario26
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Autorizar pedido de compra sem parcelas cadastradas e com usuário sem valor para autorização
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorização"
E selecionar "Solicitar Autorização"
E emite <MensagemDeRetorno1>
E Confirma "Sim"
E selecionar "Autorizar"
E emite <MensagemDeRetorno2>
E Confirma "Sim"
Então grava os dados

Exemplos:
| MensagemDeRetorno1                   | MensagemDeRetorno2                   |
| Confirma solicitação de autorização? | Confirma solicitação de autorização? |



@Cenario27
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Autorizar pedido de compra com parcelas cadastradas e com usuário com valor para autorização
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorização"
E selecionar "Solicitar Autorização"
E emite <MensagemDeRetorno1>
E Confirma "Sim"
E selecionar "Autorizar"
E emite <MensagemDeRetorno2>
E Confirma "Sim"
Então grava os dados e pdeido de compra fica autorizado

Exemplos:
| MensagemDeRetorno1                   | MensagemDeRetorno2                   |
| Confirma solicitação de autorização? | Confirma solicitação de autorização? |



@Cenario28
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Autorizar pedido de compra com parcelas cadastradas e com usuário sem valor para autorização
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorização"
E selecionar "Solicitar Autorização"
E emite <MensagemDeRetorno1>
E Confirma "Sim"
E selecionar "Autorizar"
E emite <MensagemDeRetorno2>
E Confirma "Sim"
Então grava os dados e pedido e compras não fica autorizado

Exemplos:
| MensagemDeRetorno1                   | MensagemDeRetorno2                   |
| Confirma solicitação de autorização? | Confirma solicitação de autorização? |



@Cenario29
@Automatizar
@PedidoDeCompra
Cenario: Cancelar autorização no pedido compra com parcelas cadastradas e com usuário com valor para autorização
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorização"
E selecionar "Solicitar Autorização"
E emite <MensagemDeRetorno>
E Confirma "Não"
Então não grava os dados e pedido e compras não fica autorizado

Exemplos:
| MensagemDeRetorno1                   |
| Confirma solicitação de autorização? |



@Cenario30
@Automatizar
@PedidoDeCompra
Cenario: Cancelar autorização no pedido compra com parcelas cadastradas e com usuário com valor para autorização
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorização"
E selecionar "Solicitar Autorização"
E emite <MensagemDeRetorno1>
E Confirma "Sim"
E selecionar "Autorizar"
E emite <MensagemDeRetorno2>
E Confirma "Não"
Então não grava os dados e pedido e compras não fica autorizado

Exemplos:
| MensagemDeRetorno1                   | MensagemDeRetorno2                   |
| Confirma solicitação de autorização? | Confirma solicitação de autorização? |



@Cenario31
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Não autorizar pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorização"
E selecionar "Solicitar Autorização"
E emite <MensagemDeRetorno>
E Confirma "Sim"
E selecionar "Não Autorizar"
E inserir <Motivo>
E clicar "Sim"
Então não autoriza o pedido de compras

Exemplos:
| MensagemDeRetorno                    | Motivo |
| Confirma solicitação de autorização? | Teste  |



@Cenario32
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Não autorizar pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorização"
E selecionar "Solicitar Autorização"
E emite <MensagemDeRetorno>
E Confirma "Sim"
E selecionar "Não Autorizar"
E inserir <Motivo>
E clicar "Cancelar"
Então não grava dados e retorna para tela de autorização

Exemplos:
| MensagemDeRetorno                    | Motivo |
| Confirma solicitação de autorização? | Teste  |



@Cenario33
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar autorizar pedido de compra por dentro da "Autorização"
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorização"
E selecionar "Estornar Autorização"
E emite <MensagemDeRetorno>
E Confirma "Sim"
Então estorna a autorização de compra

Exemplos:
| MensagemDeRetorno                  |
| Confirma o estorno da autorização? |



@Cenario34
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar autorizar pedido de compra por dentro da "Autorização"
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorização"
E selecionar "Estornar Autorização"
E emite <MensagemDeRetorno>
E Confirma "Não"
Então não estorna a autorização de compra

Exemplos:
| MensagemDeRetorno                  |
| Confirma o estorno da autorização? |



@Cenario35
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar autorização pedido de compra por dentro da "Autorização"
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorização"
E selecionar "Estornar Solicitação"
E emite <MensagemDeRetorno>
E Confirma "Sim"
Então estorna a autorização de compra

Exemplos:
| MensagemDeRetorno                                 |
| Confirma o estorno da solicitação de autorização? |



@Cenario36
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar autorização pedido de compra por dentro da "Autorização"
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorização"
E selecionar "Estornar Solicitação"
E emite <MensagemDeRetorno>
E Confirma "Não"
Então não estorna a autorização de compra

Exemplos:
| MensagemDeRetorno                                 |
| Confirma o estorno da solicitação de autorização? |



@Cenario37
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar autorizar pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Estornar Autorização"
E emite <MensagemDeRetorno>
E Confirma "Sim"
Então estorna a autorização de compra

Exemplos:
| MensagemDeRetorno                  |
| Confirma o estorno da autorização? |



@Cenario38
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar autorizar pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Estornar Autorização"
E emite <MensagemDeRetorno>
E Confirma "Não"
Então não estorna a autorização de compra

Exemplos:
| MensagemDeRetorno                  |
| Confirma o estorno da autorização? |



@Cenario39
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar autorização pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Estornar Solicitação"
E emite <MensagemDeRetorno>
E Confirma "Sim"
Então estorna a autorização de compra

Exemplos:
| MensagemDeRetorno                                 |
| Confirma o estorno da solicitação de autorização? |



@Cenario40
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar autorização pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Estornar Solicitação"
E emite <MensagemDeRetorno>
E Confirma "Não"
Então não estorna a autorização de compra

Exemplos:
| MensagemDeRetorno                                 |
| Confirma o estorno da solicitação de autorização? |



@Cenario41
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Remover todas as autorizações de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorização"
E selecionar "Remover todas autorizações"
E emite <MensagemDeRetorno>
E Confirma "Sim"
Então remove todas as autorizações de compra

Exemplos:
| MensagemDeRetorno                                                                  |
| Confirma o estorno de todas as autorizações da(s) solicitação(ões) selecionada(s)? |



@Cenario42
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Remover todas as autorizações de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorização"
E selecionar "Remover todas autorizações"
E emite <MensagemDeRetorno>
E Confirma "Não"
Então não remove autorizações de compra

Exemplos:
| MensagemDeRetorno                                                                  |
| Confirma o estorno de todas as autorizações da(s) solicitação(ões) selecionada(s)? |



@Cenario43
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Gerar CAP provisório sem informar parcelas no pedido de compras
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Gerar CAP provisório"
E esteja sem preenchimento de parcela na aba "6 - parcelas no pedido de compras"
Então apresenta a <MensagemDeSucesso>

Exemplos:
| MensagemDeSucesso                                                                    |
| Conta a pagar não será gerada porque as parcelas de pagamento não foram cadastradas. |



@Cenario44
@Automatizar
@PedidoDeCompra
Cenario: Gerar CAP provisório com parcelas no pedido de compras
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Gerar CAP provisório"
E inserir "Natureza Financeira"
E inserir "Centro de resultado"
E clicar em "Ok"
Entao grava os dados



@Cenario45
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Autorizar fornecimento no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorizar Forneciemnto"
E emite <MensagemDeRetorno>
E clicar "Não"
Então não autoriza pedido de compras

Exemplos:
| MensagemDeRetorno                                             |
| Confirma a autorização de fornecimento do "Pedido de Compra"? |



@Cenario46
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Autorizar fornecimento no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorizar Forneciemnto"
E emite <MensagemDeRetorno>
E clicar "Sim"
E clicar "Fechar"
Então grava dados e salva data/hora no campo "Fornecimento"

Exemplos:
| MensagemDeRetorno                                             |
| Confirma a autorização de fornecimento do "Pedido de Compra"? |



@Cenario47
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Autorizar fornecimento no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorizar Forneciemnto"
E emite <MensagemDeRetorno>
E clicar "Sim"
E clicar "Relatório"
Então grava dados e salva data/hora no campo "Fornecimento"

Exemplos:
| MensagemDeRetorno                                             |
| Confirma a autorização de fornecimento do "Pedido de Compra"? |



@Cenario48
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar o autorizar fornecimento no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Estonar Forneciemnto"
E emite <MensagemDeRetorno>
E clicar "Não"
Então não remove data/hora do campo "Fornecimento"

Exemplos:
| MensagemDeRetorno                                                        |
| Confirma o estorno da autorização do fornecimento do "Pedido de Compra"? |



@Cenario49
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar o autorizar fornecimento no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Estonar Forneciemnto"
E emite <MensagemDeRetorno>
E clicar "Sim"
Então remove data/hora do campo "Fornecimento"

Exemplos:
| MensagemDeRetorno                                                        |
| Confirma o estorno da autorização do fornecimento do "Pedido de Compra"? |



@Cenario50
@Automatizar
@PedidoDeCompra
Cenario: Autorizar não movimentação de estoque no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorizar não movimentação de estoque"
E clicar "Cancelar"
Entao não grava dados



@Cenario51
@Automatizar
@PedidoDeCompra
Cenario: Autorizar não movimentação de estoque no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorizar não movimentação de estoque"
E preencher os campos disponíveis
E clicar em "Salvar"
Entao grava os dados



@Cenario52
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Aprovar Fornecedor no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorizar Forneciemnto"
E emite <MensagemDeRetorno>
E clicar "Não"
Então não grava dados

Exemplos:
| MensagemDeRetorno                   |
| Confirma a aprovação do fornecedor? |



@Cenario53
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Aprovar Fornecedor no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Autorizar Forneciemnto"
E emite <MensagemDeRetorno>
E clicar "Sim"
Então grava data e hora no campo "Aprovação fornecedor"

Exemplos:
| MensagemDeRetorno                   |
| Confirma a aprovação do fornecedor? |



@Cenario54
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar a Aprovação Fornecedor no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Estornar Aprovação"
E emite <MensagemDeRetorno>
E clicar "Não"
Então não estorna a aprovação do pedido

Exemplos:
| MensagemDeRetorno                                |
| Confirma o estorno da aprovação do "Fornecedor"? |



@Cenario55
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar a Aprovação Fornecedor no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Estornar Aprovação"
E emite <MensagemDeRetorno>
E clicar "Sim"
Então estorna a aprovação do pedido e limpa o campo "Aprovação fornecedor"

Exemplos:
| MensagemDeRetorno                                |
| Confirma o estorno da aprovação do "Fornecedor"? |



@Cenario56
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Expedir Fornecedor no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Expedição Fornecedor"
E emite <MensagemDeRetorno>
E clicar "Não"
Então não grava dados

Exemplos:
| MensagemDeRetorno                             |
| Confirma a expedição feita pelo "Fornecedor"? |



@Cenario57
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Expedir Fornecedor no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Expedição Fornecedor"
E emite <MensagemDeRetorno>
E clicar "Sim"
Então grava data e hora no campo "Expedição"

Exemplos:
| MensagemDeRetorno                             |
| Confirma a expedição feita pelo "Fornecedor"? |



@Cenario58
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar expedição Fornecedor no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Estornar Aprovação"
E emite <MensagemDeRetorno>
E clicar "Não"
Então não estorna a expedição do pedido

Exemplos:
| MensagemDeRetorno                                        |
| Confirma o estorno da expedição feita pelo "Fornecedor"? |



@Cenario59
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar expedição Fornecedor no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Estornar Aprovação"
E emite <MensagemDeRetorno>
E clicar "Sim"
Então estorna a expedição do pedido e limpa o campo "Expedição"

Exemplos:
| MensagemDeRetorno                                        |
| Confirma o estorno da expedição feita pelo "Fornecedor"? |



@Cenario60
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Receber pedido no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Pedido Recebido"
E emite <MensagemDeRetorno>
E clicar "Não"
Então não grava dados

Exemplos:
| MensagemDeRetorno                 |
| Confirma o recebimento do pedido? |



@Cenario61
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Receber pedido no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Pedido Recebido"
E emite <MensagemDeRetorno>
E clicar "Sim"
Então grava data e hora no campo "Recebido"

Exemplos:
| MensagemDeRetorno                 |
| Confirma o recebimento do pedido? |



@Cenario62
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar o recebimento do pedido no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Estornar Recebimento"
E emite <MensagemDeRetorno>
E clicar "Não"
Então não estorna o recebimento do pedido

Exemplos:
| MensagemDeRetorno                            |
| Confirma o estorno do recebimento do pedido? |



@Cenario63
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar o recebimento do pedido no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Estornar Recebimento"
E emite <MensagemDeRetorno>
E clicar "Sim"
Então limpa data e hora no campo "Recebido"

Exemplos:
| MensagemDeRetorno                            |
| Confirma o estorno do recebimento do pedido? |



@Cenario64
@Automatizar
@PedidoDeCompra
Cenario: Entrada N.F/Estoque no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Entrada N.F/Estoque"
E clicar "Cancelar"
Então não grava dados e fecha a tela de "Entrada N.F/Estoque"



@Cenario65
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Entrada N.F/Estoque no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Entrada N.F/Estoque"
E informar <Modelo>
E informar <DataEmissao>
E informar <Serie>
E informar <Numero>
E informar <ValorTotal>
E marcar "Parcela(s) do pedido de compra conferida(s)"
E clicar "Concluir"
Então grava dados e informa data no campo "Estoque"

Exemplos:
| Modelo               | DataEmissao | Serie | Numero | ValorTotal |
| Nota Fiscal, modelo1 | 10/05/2024  | 1     | 000001 | 100        |



@Cenario66
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar N.F/Estoque no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Estornar Entrada"
E emite <MensagemDeRetorno>
E clicar "Não"
Então não estorna a entrada do pedido

Exemplos:
| MensagemDeRetorno                                                |
| Confirma o estorno da entrada no estoque dos itens desta compra? |



@Cenario67
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar N.F/Estoque no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Estornar Entrada"
E emite <MensagemDeRetorno>
E clicar "Sim"
Então estorna a entrada do pedido e limpa o campo "Estqoue"

Exemplos:
| MensagemDeRetorno                                                |
| Confirma o estorno da entrada no estoque dos itens desta compra? |



@Cenario68
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Encerrar pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Encerrar"
E apresenta <MensagemDeRetorno>
E clicar "Cancelar"
Então não grava dados

Exemplos:
| MensagemDeRetorno                      |
| Encerrar somente este Pedido de Compra |



@Cenario69
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Encerrar pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Encerrar"
E apresenta <MensagemDeRetorno>
E clicar "Ok"
E inserir <TipoDeDocumento>
E inserir <NumeroDocumento>
E clicar "Ok"
E inserir <NaturezaFinanceira>
E inserir <CentroDeResultado>
E clicar "Ok"
E altera CAP para "Aberto"
Então grava dados e insere data no campo "Encerramento"

Exemplos:
| MensagemDeRetorno                      | TipoDeDocumento | NumeroDocumento | NaturezaFinanceira | CentroDeResultado |
| Encerrar somente este Pedido de Compra | Recibo          | 1               | 201010001          | 1                 |



@Cenario70
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar Encerramento do pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Estornar Encerramento"
E emite <MensagemDeRetorno>
E clicar "Não"
Então não estorna o pedido de compra

Exemplos:
| MensagemDeRetorno                                       |
| Confirma o estorno do encerramento do pedido de compra? |



@Cenario71
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Estornar o encerramento do pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Estornar encerramento"
E emite <MensagemDeRetorno>
E clicar "Sim"
Então E altera CAP "Provisório" e remove o campo "Encerramento Data"

Exemplos:
| MensagemDeRetorno                                       |
| Confirma o estorno do encerramento do pedido de compra? |



@Cenario72
@Automatizar
@PedidoDeCompra
Cenario: Copiar pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Copiar pedido"
E emite <MensagemDeRetorno>
E selecionar "Não"
Então não faz a cópia do pedido de compra


Exemplos:
| MensagemDeRetorno                                |
| Confirma a execução do processo "Copiar Pedido"? |



@Cenario73
@Automatizar
@PedidoDeCompra
Cenario: Copiar pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Dados"
E selecionar "Copiar pedido"
E emite <MensagemDeRetorno>
E selecionar "Sim"
Então faz a cópia do pedido de compra


Exemplos:
| MensagemDeRetorno                                |
| Confirma a execução do processo "Copiar Pedido"? |



@Cenario75
@Automatizar
@PedidoDeCompra
Cenario: Importação do XML de pedido de compra por dentro do pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E inserir <Alcada>
E inserir <Fornecedor>
E clicar "Importar NF Entrada"
E clicar "Informar XML"
E selecionar "XML"
E selecionar <Alcada>
E selecionar <Produto>
E selecionar <CFOP>
E clicar "Ok"
Então grava os dados e gera pedido de compra

Exemplos:
| Alcada                 | Fornecendor                                 | Alcada                 | Produto | CFOP  |
| Compra Produto/Serviço | 24 - AUTO NORTE DISTRIBUIDORA DE PECAS LTDA | Compra Produto/Serviço | 001     | 1.102 |



@Cenario76
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Anotar informações do XML no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E inserir <Alcada>
E inserir <Fornecedor>
E clicar "Importar NF Entrada"
E clicar "Informar XML"
E selecionar "XML"
E selecionar <Alcada>
E selecionar <Produto>
E selecionar <CFOP>
E clicar "Ok"
Então grava os dados e gera pedido de compra
E anexa XML nas "Anotações" do pedido de compra

Exemplos:
| Alcada                 | Fornecendor                                 | Alcada                 | Produto | CFOP  |
| Compra Produto/Serviço | 24 - AUTO NORTE DISTRIBUIDORA DE PECAS LTDA | Compra Produto/Serviço | 001     | 1.102 |



@Cenario77
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Importação do XML de pedido de compra pela grid (por fora)
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Importar NF Entrada"
E clicar "Informar XML"
E selecionar "XML"
E selecionar <Alcada>
E selecionar <Produto>
E selecionar <CFOP>
E clicar "Ok"
Então grava os dados e gera pedido de compra
E anexa XML nas "Anotações" do pedido de compra

Exemplos:
| Alcada                 | Produto | CFOP  |
| Compra Produto/Serviço | 001     | 1.102 |



@Cenario78
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Validação de CNPJ de fornecedor na importação do XML de pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Importar NF Entrada"
E clicar "Informar XML"
E selecionar "XML" com CNPJ diferente
Então emite <MensagemDeRetorno>

Exemplos:
| MensagemDeRetorno                                                                                                                                   |
| Foram encontradas inconsistências (listadas abaixo) entre a NF-e e o "Pedido de Compra", e portanto, não será possível prosseguir com a importação: |



@Cenario79
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Validação de certificado na importação do XML de pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Importar NF Entrada"
Então emite <MensagemDeRetorno>
E clicar "Ok"

Exemplos:
| MensagemDeRetorno                   |
| Certificado digital não encontrado. |



@Cenario80
@Automatizar
@PedidoDeCompra
Cenario: Informar quantidade recebida no pedido de compra na aba 4 - Produtos. Pedido de compra tem que está com status Autorizado.
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Produto"
E selecionar "Informar Qt. Recebido"
E preencher campos disponíveis
E selecionar "Cancelar"
Então fecha a tela sem grava dados



@Cenario81
@Automatizar
@InformarQtrecebida
Esquema do Cenario: Informar quantidade recebida no pedido de compra na aba 4 - Produtos. Pedido de compra tem que está com status Autrizado.
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra"
E selecionar aba "Produto"
E selecionar "Informar Qt. Recebido"
E preencher campos disponíveis
E informar quantidade recebida menor que o informado no pedido de compra
E clicar "Ok"
Então grava a quantidade recebida na aba 4 - Produtos.
E recalcula valores do produto e impostos



@Cenario82
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Encerrar pedido de compra com quantidade de itens menor que o pedido
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra" com quantidade de item inferior ao pedido
E selecionar aba "Produto"
E selecionar "Encerrar"
E apresenta a <MensagemDeSucesso>
E selecionar "Não"
Então encerra pedido de compra
E não gera pedido de compra com itens pendentes

Exemplos:
| MensagemDeSucesso                                                                                                                    |
| Os itens abaixo possuem quantidades pendentes de recebimento. Deseja gerar um novo pedido de compra com os itens pendentes? Produto: |



@Cenario83
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Encerrar pedido de compra com quantidade de itens menor que o pedido
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Pesquisar"
E selecionar "Pedido de compra" com quantidade de item inferior ao pedido
E selecionar aba "Produto"
E selecionar "Encerrar"
E apresenta a <MensagemDeSucesso>
E selecionar "Sim"
Então encerra pedido de compra
E gera pedido de compra com itens pendentes

Exemplos:
| MensagemDeSucesso                                                                                                                    |
| Os itens abaixo possuem quantidades pendentes de recebimento. Deseja gerar um novo pedido de compra com os itens pendentes? Produto: |



@Cenario84
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Validação campo "Importação" quando cliente é do exterior
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Adicionar"
E selecionar <Formecedor> do tipo exterior
E preencher campos disponíveis
Então habilita campo <Importacao>
E clicar "Salvar" e grava pedido de compra

Exemplos:
| Formecedor | Importacao |
| Exterior   | Não        |



@Cenario85
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Alteração do campo "Importação" quando cliente é do exterior
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Adicionar"
E selecionar <Formecedor> do tipo exterior
E preencher campos disponíveis
Então habilita campo <Importacao>
E clicar "Salvar" e grava pedido de compra

Exemplos:
| Formecedor | Importacao |
| Exterior   | Sim        |



@Cenario86
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Importar XML do exterior
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Adicionar"
E selecionar <Formecedor> do tipo exterior
E preencher campos disponíveis
E clicar "Importar NF Entrada"
E selecionar "NF exterior"
E validar início <CFOP>
Então salva XML e não totaliza/recalcula o valor da NF

Exemplos:
| Formecedor | CFOP |
| Exterior   | 3    |



@Cenario87
@Automatizar
@PedidoDeCompra
Cenario: Totalizar pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Adicionar"
E preencher campos disponíveis
E clicar em "Totalizar"
Então totaliza os valores da nota fiscal



@Cenario88
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Totalizar pedido de compra com importação XML do exterior
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Adicionar"
E selecionar <Formecedor> do tipo exterior
E preencher campos disponíveis
E clicar "Importar NF Entrada"
E selecionar "NF exterior"
E clicar "Totalizar"
E valida campo <Importacao>
E valida início <CFOP>
E emite <MensagemRetorno>
E clicar "Não"
Então não totaliza os valores da NF

Exemplos:
| Formecedor | Importacao | CFOP | MensagemRetorno                                                                                                                                                                                    |
| Exterior   | Sim        | 3    | Esse é um Pedido de Compra de produto(s) importado(s) e se ele for totalizado os valores podem ficar diferentes do XML importado, caso tenha sido feita a importação. Deseja totalizar os valores? |



@Cenario89
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Totalizar pedido de compra com importação XML do exterior
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Adicionar"
E selecionar <Formecedor> do tipo exterior
E preencher campos disponíveis
E clicar "Importar NF Entrada"
E selecionar "NF exterior"
E clicar "Totalizar"
E valida campo <Importacao>
E valida início <CFOP>
E emite <MensagemRetorno>
E clicar "Sim"
Então totaliza os valores da NF

Exemplos:
| Formecedor | Importacao | CFOP | MensagemRetorno                                                                                                                                                                                    |
| Exterior   | Sim        | 3    | Esse é um Pedido de Compra de produto(s) importado(s) e se ele for totalizado os valores podem ficar diferentes do XML importado, caso tenha sido feita a importação. Deseja totalizar os valores? |




@Cenario90
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Totalizar pedido de compra com importação XML do exterior
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Adicionar"
E selecionar <Formecedor> do tipo exterior
E preencher campos disponíveis
E clicar "Importar NF Entrada"
E selecionar "NF exterior"
E clicar "Totalizar"
E valida campo <Importacao>
E valida início <CFOP>
E emite <MensagemRetorno>
E clicar "Não"
Então totaliza os valores da NF

Exemplos:
| Formecedor | Importacao | CFOP | 
| Exterior   | Não        | 3    | 



@Cenario91
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Autorizar pedido de compra com importação XML do exterior
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Adicionar"
E selecionar <Formecedor> do tipo exterior
E preencher campos disponíveis
E clicar "Importar NF Entrada"
E selecionar "NF exterior"
E clicar "Autorizar"
E valida campo <Importacao>
E valida início <CFOP>
E emite <MensagemRetorno>
E clicar "Não"
Então não totaliza os valores da NF

Exemplos:
| Formecedor | Importacao | CFOP | MensagemRetorno                                                                                                                                                                                    |
| Exterior   | Sim        | 3    | Esse é um Pedido de Compra de produto(s) importado(s) e se ele for totalizado os valores podem ficar diferentes do XML importado, caso tenha sido feita a importação. Deseja totalizar os valores? |



@Cenario92
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Autorizar pedido de compra com importação XML do exterior
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Adicionar"
E selecionar <Formecedor> do tipo exterior
E preencher campos disponíveis
E clicar "Importar NF Entrada"
E selecionar "NF exterior"
E clicar "Autorizar"
E valida campo <Importacao>
E valida início <CFOP>
E emite <MensagemRetorno>
E clicar "Sim"
Então totaliza os valores da NF

Exemplos:
| Formecedor | Importacao | CFOP | MensagemRetorno                                                                                                                                                                                    |
| Exterior   | Sim        | 3    | Esse é um Pedido de Compra de produto(s) importado(s) e se ele for totalizado os valores podem ficar diferentes do XML importado, caso tenha sido feita a importação. Deseja totalizar os valores? |




@Cenario93
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Autorizar pedido de compra com importação XML do exterior
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Adicionar"
E selecionar <Formecedor> do tipo exterior
E preencher campos disponíveis
E clicar "Importar NF Entrada"
E selecionar "NF exterior"
E clicar "Autorizar"
E valida campo <Importacao>
E valida início <CFOP>
Então totaliza os valores da NF

Exemplos:
| Formecedor | Importacao | CFOP |
| Exterior   | Não        | 3    |



@Cenario94
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Autorizar pedido de compra com importação XML do exterior
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Adicionar"
E selecionar <Formecedor> do tipo exterior
E preencher campos disponíveis
E clicar "Importar NF Entrada"
E selecionar "NF exterior"
E selecionar aba "Parcelas"
E valida campo <Importacao>
E valida início <CFOP>
E emite <MensagemRetorno>
E clicar "Não"
Então não totaliza os valores da NF

Exemplos:
| Formecedor | Importacao | CFOP | MensagemRetorno                                                                                                                                                                                    |
| Exterior   | Sim        | 3    | Esse é um Pedido de Compra de produto(s) importado(s) e se ele for totalizado os valores podem ficar diferentes do XML importado, caso tenha sido feita a importação. Deseja totalizar os valores? |



@Cenario95
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Autorizar pedido de compra com importação XML do exterior
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Adicionar"
E selecionar <Formecedor> do tipo exterior
E preencher campos disponíveis
E clicar "Importar NF Entrada"
E selecionar "NF exterior"
E selecionar aba "Parcelas"
E valida campo <Importacao>
E valida início <CFOP>
E emite <MensagemRetorno>
E clicar "Sim"
Então totaliza os valores da NF

Exemplos:
| Formecedor | Importacao | CFOP | MensagemRetorno                                                                                                                                                                                    |
| Exterior   | Sim        | 3    | Esse é um Pedido de Compra de produto(s) importado(s) e se ele for totalizado os valores podem ficar diferentes do XML importado, caso tenha sido feita a importação. Deseja totalizar os valores? |




@Cenario96
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Autorizar pedido de compra com importação XML do exterior
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Adicionar"
E selecionar <Formecedor> do tipo exterior
E preencher campos disponíveis
E clicar "Importar NF Entrada"
E selecionar "NF exterior"
E selecionar aba "Parcelas"
E valida campo <Importacao>
E valida início <CFOP>
Então totaliza os valores da NF

Exemplos:
| Formecedor | Importacao | CFOP |
| Exterior   | Não        | 3    |



@Cenario97
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Carregar NF do DF-e
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Importar NF Entrada"
E informar <CertificadoDigital>
E clicar "Carregar NF-e"
Então exibe XML

Exemplos:
| CertificadoDigital |
| Teste              |



@Cenario98
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Carregar NF pelo NSU da DF-e
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Importar NF Entrada"
E informar <CertificadoDigital>
E clicar "Consulta NSU"
E informar <NumeroNSU>
Então exibe XML 

Exemplos:
| CertificadoDigital | NumeroNSU       |
| Teste              | 000000000012703 |



@Cenario99
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Consultar NF pelo NSU da DF-e
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Importar NF Entrada"
E informar <CertificadoDigital>
E clicar "Consulta NSU"
E informar <NumeroNSU>
Então exibe XML 

Exemplos:
| CertificadoDigital | NumeroNSU       |
| Teste              | 000000000012703 |



@Cenario100
@Automatizar
@PedidoDeCompra
Esquema do Cenario: Validação na consultar NF pelo NSU da DF-e com o número de 15 caracteres
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Compra"
E acessar "Pedido de compra"
Quando clicar em "Importar NF Entrada"
E informar <CertificadoDigital>
E clicar "Consulta NSU"
E informar <NumeroNSU>
Então sistema informa zeros a esquerda até 15 caracteres

Exemplos:
| CertificadoDigital | NumeroNSU |
| Teste              | 12703     |