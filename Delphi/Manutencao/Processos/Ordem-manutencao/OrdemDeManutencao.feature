#language: pt
#OrdemDeManutecao
#Delphi


Funcionalidade: Cadastrar uma ordem de manutenção de equipamentos
  Como cadastrar um equipamento na ordem de manutenção para realizar manutenção corretiva/preventiva
  Eu quero controlar manutenções realizadas em equipamentos
  Para gerenciar as manutenções realizadas nos equipamentos


@Cenario1
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Cadastrar ordem de manutenção com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Manutenção"
E acessar "Ordem de manutenção"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Cadastrar cliente e equipamento na ordem de manutenção interna
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Cliente>
E preencher campo <Equipamento>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| Cliente | Equipamento |



@Cenario3
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Exibição de despesas na ordem de manutenção interna 
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Cliente>
E preencher campo <Equipamento>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E não exibe o processo "Despesas"

Exemplos:
| Cliente | Equipamento |
| 2       | 18          |



@Cenario4
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Processo de informar despesas na ordem de manutenção externa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
E informar <Manutencao> na barra de pesquisa
Quando clicar em "Pesquisar"
E clicar na ordem de manuteção exibida
E clicar no processo "Despesas"
E inserir <Servico>
E inserir <Quantidade>
E inserir <ValorCusto>
E inserir <ValorVenda>
Então grava dados

Exemplos:
| Manutencao | Servico | Quantidade | ValorCusto | ValorVenda |
| 20791      | 1       | 10         | 1          | 10         |



@Cenario5
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Inserir serviço Ordem de Manutenção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
E informar <Manutencao> na barra de pesquisa
Quando clicar em "Pesquisar"
E clicar na ordem de manuteção exibida
E clicar na aba "Serviços"
E inserir <Servico>
E inserir <Quantidade>
E inserir <ValorCusto>
E clicar "Salvar"
Então grava dados

Exemplos:
| Manutencao | Servico | Quantidade | ValorCusto | 
| 20791      | 1       | 10         | 1          |



@Cenario6
@Automatizar
@OrdemDeManutencao
Cenario: Processo de estornar despesas na ordem de manutenção externa e remover serviço na ficha de locação
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
E informar <Manutencao> na barra de pesquisa
Quando clicar em "Pesquisar"
E clicar na ordem de manuteção exibida
E clicar "Estornar conclusão da execução"
Então estorna as despesas da ficha de locação



@Cenario7
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Selecionar tipo da OM na criação da Ordem de Manutenção 
Dado esteja logado no Sisloc com Usuário com acesso a manutenção
E selecionar <Empresa>
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
E clicar em "Adicionar"
E selecionar aba "Dados"
Quando selecionar <Tipo>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| Empresa | Tipo           |
| Matriz  | Teste Tipo AQS |
| Matriz  | Preventiva     |



@Cenario8
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Gerar pedido de venda pela OM
Dado esteja logado no Sisloc com Usuário com acesso a manutenção
E selecionar <Empresa>
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
Quando selecionar <OM>
E clicar "Gerar Pedido de Venda" em Processos
E preencher os dados 
E clicar "Ok" 
E clicar "Sim"
Então grava os dados 
E gera Pedido de Venda

Exemplos:
| Empresa | OM    |
| Matriz  | 18122 |



@Cenario9
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Gerar pedido de venda pela OM
Dado esteja logado no Sisloc com Usuário com acesso a manutenção
E selecionar <Empresa>
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
Quando Clicar "Gerar OM" em Processos
E preencher os dados 
E clicar "Ok" 
E clicar "Sim"
Então grava os dados 
E gera Ordem de Manutenção

Exemplos:
| Empresa | OM    |
| Matriz  | 18122 |



@Cenario10
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Entregar equipamento na OM 
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
E <OM> esteja com <Status> 
Quando clicar em "Entregar Equipamento"
E preencher os dados 
E clicar em "Sim"
Então grava dados
E grava <StatusFim>

Exemplos:
| OM | Status                      | StatusFim            |
| 2  | Oficina concluiu a execução | Equipamento Entregue |



@Cenario11
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Alterar data da entrega do equipamento  
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
E <OM> esteja com status "Equipamento entregue"
E seja do tipo "Externa"
Quando selecionar aba "Complemento"
E clicar em "Entrega equipto" na seção Finalização 
E preencher <Data>
E prencher <Hora>
E clicar em "Ok"
Então grava dados

Exemplos:
| OM       | Data       | Hora  |
| 100429-2 | 10/06/2024 | 10:00 |



@Cenario12
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Não exibir opção alterar data de entrega para tipo OM interna  
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
E <OM> esteja com status "Equipamento entregue"
E seja do tipo "Interna"
Quando selecionar aba "Complemento"
E clicar em "Entrega equipto" na seção Finalização
Então não apresenta opção para alterar a data de entrega

Exemplos:
| OM       | 
| 100429-2 | 



@Cenario13
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Não permitir informar data menor que autorização 
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
E <OM> esteja com status "Equipamento entregue"
E seja do tipo "Externa"
Quando selecionar aba "Complemento"
E clicar em "Entrega equipto" na seção Finalização
E preencher <Data>
E prencher <Hora>
Então apresenta <MensagemDeRetorno>

Exemplos:
| OM       | Data       | Hora  | MensagemDeRetorno                  |
| 100429-2 | 10/06/2024 | 10:00 | Data menor que data de autorização |



@Cenario14
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Estornar entrega 
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
E <OM> esteja com status "Equipamento entregue"
E seja do tipo "Externa"
Quando clicar "Estornar Entrega" nos processos 
E clicar "Sim"
Então estorna entrega do equipamento 
E grava <Status>
E limpa data de entrega do equipamento 

Exemplos:
| OM       | Status                     |
| 100429-2 | Oficina Concluiu o Serviço |



@Cenario15
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Cancelar estorno da entrega do equipamento 
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
E <OM> esteja com status "Equipamento entregue"
E seja do tipo "Externa"
Quando clicar "Estornar Entrega" nos processos 
E clicar "Não"
Então não estorna entrega do equipamento 
E mantem <Stauts>
E mantem data de entrega do equipamento 

Exemplos:
| OM       | Status               |
| 100429-2 | Equipamento Entregue |



@Cenario16
@Manual
@PedidoDeVenda
Esquema do Cenario: Inserir vários contatos na programção execução 
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Status>
E tenha contato preenchido no cadastro do <Cliente>
Quando clicar "Programar Execução"
E preencher os dados 
E preencher <Contato>
E preencher <CelularWhatsApp>
E clicar "OK"
Então grava os dados 
E grava Contato 

Exemplos:
| OrdemDeManutencao | Status                                 | Cliente            | Contato       | CelularWhatsApp |
| 18122             | Oficina executando ordem de manutenção | 5596 - aqs conta 6 | (36)3535-4142 | (31)98080-6060  |



@Cenario17
@Manual
@OrdemDeManutencao
Esquema do Cenario: Mais de 10 contatos cadastrados na ficha de locação
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Status>
E tenha contato preenchido no cadastro do <Cliente>
E tenha mais que 10 contatos na cadastro do cliente 
Quando clicar "Programar Execução"
E preencher os dados 
E inserir mais de 10 contatos 
Então apresenta <MensagemDeRetorno>

Exemplos:
| OrdemDeManutencao | Status                                 | Cliente            | MensagemDeRetorno                      |
| 18122             | Oficina executando ordem de manutenção | 5596 - aqs conta 6 | Apenas 10 contatos podem ser inseridos |



@Cenario18
@Automatizado 
@OrdemDeManutencao
Esquema do Cenario: Requisitar material dentro da ordem de manutenção com produto com dados complementares de peça
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
E equipamento esteja com dados de peça preenchido 
Quando clicar "Requisistar Material"
E clicar "Requisitar"
E selecionar <Produto>
E clicar "Ok" 
Então grava o item 
E grava informações comlementares na requisição 

Exemplos:
| OrdemDeManutencao | Equipamento            | Produto    |
| 1234              | Acabadorra de Concreto | Peça Teste |



@Cenario19
@Automatizado
@OrdemDeManutencao
Esquema do Cenario: Requisitar material dentro da ordem de manutenção com produto sem dados complementares de peça 
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
E equipamento esteja sem os dados de peça preenchido 
Quando clicar "Requisistar Material"
E clicar "Requisitar"
E selecionar <Produto>
E clicar "Ok" 
Então grava o item 
E informações complementares não são preenchidas

Exemplos: 
| OrdemDeManutencao | Equipamento            | Produto    |
| 1234              | Acabadorra de Concreto | Peça Teste |



@Cenario20
@Automatizado
@OrdemDeManutencao
Esquema do Cenario: Requisitar material dentro da ordem de manutenção com produto com informações de peças incompletas  
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
E equipamento esteja com os dados de peça incompletos  
Quando clicar "Requisistar Material"
E clicar "Requisitar"
E selecionar <Produto>
E clicar "Ok" 
Então grava o item 
E informações complementares são preenchidas como estão no cadastro do produto 

Exemplos: 
| OrdemDeManutencao | Equipamento            | Produto    |
| 1234              | Acabadorra de Concreto | Peça Teste |



@Cenario21
@Automatizado
@OrdemDeManutencao
Esquema do Cenario: Requisitar material dentro da ordem de manutenção com inserção de peças para a Aba 4 - peças
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
E equipamento esteja com os dados de peça incompletos  
Quando clicar "Requisistar Material"
E clicar "Requisitar"
E selecionar <Produto>
E validar <EnviarPecasSemEstoqueParaPecasPrevistas>
E clicar "Ok"
Então grava o item 
E insere quantidade requisitada na aba 4 - peças

Exemplos: 
| OrdemDeManutencao | Equipamento            | Produto    | EnviarPecasSemEstoqueParaPecasPrevistas |
| 1234              | Acabadorra de Concreto | Peça Teste | Marcado                                 |



@Cenario22
@Automatizado
@OrdemDeManutencao
Esquema do Cenario: Requisitar material dentro da ordem de manutenção com inserção de peças para a Aba 4 - peças
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
E equipamento esteja com os dados de peça incompletos
Quando clicar "Requisistar Material"
E clicar "Requisitar"
E selecionar <Produto>
E validar <EnviarPecasSemEstoqueParaPecasPrevistas>
E clicar "Ok"
Então grava o item 
E nao insere quantidade requisitada na aba 4 - peças

Exemplos: 
| OrdemDeManutencao | Equipamento            | Produto    | EnviarPecasSemEstoqueParaPecasPrevistas |
| 1234              | Acabadorra de Concreto | Peça Teste | Desmarcado                              |



@Cenario23
@Automatizado
@OrdemDeManutencao
Esquema do Cenario: Gerar NF de entrada com validação do parâmetro geral Sit. Tributaria Simples Remessa (Nota fiscal > Parâmetros 1)
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
Quando clicar "Gerar NF Entrada"
E selecionar <TipoOperacao>
E clicar "Própria"
E clicar "Ok"
Então gera NF com validação ST do CFOP cadastrado

Exemplos: 
| OrdemDeManutencao | Equipamento            | TipoOperacao |
| 1234              | Acabadorra de Concreto | Entrada      |



@Cenario24
@Automatizado
@OrdemDeManutencao
Esquema do Cenario: Gerar NF de entrada com validação do parâmetro geral Sit. Tributaria Simples Remessa (Nota fiscal > Parâmetros 1)
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
Quando clicar "Gerar NF Entrada"
E selecionar <TipoOperacao>
E clicar "Terceiro"
E selecionar "NF-e (Modelo 55)"
E selecionar "XML"
E clicar "Ok"
Então gera NF com validação ST do CFOP cadastrado

Exemplos: 
| OrdemDeManutencao | Equipamento            | TipoOperacao |
| 1234              | Acabadorra de Concreto | Entrada      |



@Cenario25
@Automatizado
@OrdemDeManutencao
Esquema do Cenario: Gerar NF de entrada com validação do parâmetro geral Sit. Tributaria Simples Remessa (Nota fiscal > Parâmetros 1)
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
Quando clicar "Gerar NF Entrada"
E selecionar <TipoOperacao>
E clicar "Terceiro"
E selecionar "Nota Fiscal (modelo 1)"
E inserir <DataEmissao>
E inserir <Serie>
E inserir <NumeroDaNota>
E clicar "Ok"
Então gera NF com validação ST do CFOP cadastrado

Exemplos: 
| OrdemDeManutencao | Equipamento            | TipoOperacao | DataEmissao | Serie | NumeroDaNota |
| 1234              | Acabadorra de Concreto | Entrada      | DD/MM/AAAA  | 1     | 001          |



@Cenario26
@Automatizado
@OrdemDeManutencao
Esquema do Cenario: Gerar NF de entrada com validação do parâmetro geral Sit. Tributaria Simples Remessa (Nota fiscal > Parâmetros 1)
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
Quando clicar "Gerar NF Remessa" da aba "Serviços de terceiro"
E selecionar <TipoOperacao>
E clicar "Ok"
Então gera NF com validação ST do CFOP cadastrado

Exemplos: 
| OrdemDeManutencao | Equipamento            | TipoOperacao |
| 1234              | Acabadorra de Concreto | Entrada      |



@Cenario27
@Automatizado
@OrdemDeManutencao
Esquema do Cenario: Gerar NF de devolução com validação do parâmetro geral Sit. Tributaria Simples Remessa (Nota fiscal > Parâmetros 1)
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
Quando clicar "Gerar NF Devolução" da aba "Serviços de terceiro"
E selecionar <TipoOperacao>
E clicar "Ok"
Então gera NF com validação ST do CFOP cadastrado

Exemplos: 
| OrdemDeManutencao | Equipamento            | TipoOperacao |
| 1234              | Acabadorra de Concreto | Entrada      |



@Cenario28
@Automatizado
@OrdemDeManutencao
Esquema do Cenario: Gerar NF de devolução com validação do parâmetro geral Sit. Tributaria Simples Remessa (Nota fiscal > Parâmetros 1)
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
Quando clicar "Gerar NF Devolução" da aba "Serviços de terceiro"
E selecionar <TipoOperacao>
E clicar "Requisitar"
E clicar "Terceiro"
E selecionar "NF-e (Modelo 55)"
E selecionar "XML"
E clicar "Ok"
Então gera NF com validação ST do CFOP cadastrado

Exemplos: 
| OrdemDeManutencao | Equipamento            | TipoOperacao |
| 1234              | Acabadorra de Concreto | Entrada      |



@Cenario29
@Automatizado
@OrdemDeManutencao
Esquema do Cenario: Gerar NF de devolução com validação do parâmetro geral Sit. Tributaria Simples Remessa (Nota fiscal > Parâmetros 1)
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
Quando clicar "Gerar NF Devolução" da aba "Serviços de terceiro"
E selecionar <TipoOperacao>
E clicar "Requisitar"
E clicar "Terceiro"
E selecionar "Nota Fiscal (modelo 1)"
E inserir <DataEmissao>
E inserir <Serie>
E inserir <NumeroDaNota>
E clicar "Ok"
Então gera NF com validação ST do CFOP cadastrado

Exemplos: 
| OrdemDeManutencao | Equipamento            | TipoOperacao | DataEmissao | Serie | NumeroDaNota |
| 1234              | Acabadorra de Concreto | Entrada      | DD/MM/AAAA  | 1     | 001          |



@Cenario30
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Programar execução da OM com SLA dentro da previsão 
Dado esteja logado no Sisloc com Usuário com acesso a manutenção
E esteja logado no Services Web 
E esteja com parâmetro SLA configurado 
E selecionar <Empresa>
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
E selecionar <OM>
E esteja com status oficina "Oficina executando ordem de manutenção"
Quando clicar "Programar Execução"
E preencher campos disponíveis
E preencher <Data>
E preencher <Hora>
E clicar em "Salvar"
Então grava dados
E grava campo "Previsão de Execução SLA"
E grava registro no Painel de OM no Services Web com fonte preta

Exemplos:
| Empresa | OM    | Data       | Hora  |
| Matriz  | 18637 | 22/08/2024 | 18:27 |



@Cenario31
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Programar execução da OM com SLA fora da previsão
Dado esteja logado no Sisloc com Usuário com acesso a manutenção
E esteja logado no Services Web 
E esteja com parâmetro SLA configurado 
E selecionar <Empresa>
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
E selecionar <OM>
E esteja com status oficina "Oficina executando ordem de manutenção"
E esteja atrasada 
Quando clicar "Programar Execução"
E preencher campos disponíveis
E preencher <Data>
E preencher <Hora>
E clicar em "Salvar"
Então grava dados
E grava campo "Previsão de Execução SLA"
E grava registro no Painel de OM no Services Web com fonte vermelha

Exemplos:
| Empresa | OM    | Data       | Hora  |
| Matriz  | 18637 | 22/08/2024 | 18:27 |



@Cenario31
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Programar execução da OM com SLA antes da data de criação 
Dado esteja logado no Sisloc com Usuário com acesso a manutenção
E esteja logado no Services Web 
E esteja com parâmetro SLA configurado 
E selecionar <Empresa>
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
E selecionar <OM>
E esteja com status oficina "Oficina executando ordem de manutenção"
Quando clicar "Programar Execução"
E preencher com data anterior a criação
Então apresenta <MensagemDeRetorno>

Exemplos:
| Empresa | OM    | MensagemDeRetorno                        |
| Matriz  | 18637 | Data informada menor que data de criação |



@Cenario32
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Programar execução da OM sem SLA configurado 
Dado esteja logado no Sisloc com Usuário com acesso a manutenção
E esteja logado no Services Web 
E não esteja com parâmetro SLA configurado 
E selecionar <Empresa>
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
E selecionar <OM>
E esteja com status oficina "Oficina executando ordem de manutenção"
Quando clicar "Programar Execução"
E preencher campos disponíveis
E preencher <Data>
E preencher <Hora>
E clicar em "Salvar"
Então grava dados
E grava campo "Previsão de Execução"
E não apresenta campo "Previsão de Execução SLA"
E grava registro no Painel de OM no Services Web com fonte preta

Exemplos:
| Empresa | OM    | Data       | Hora  |
| Matriz  | 18637 | 22/08/2024 | 18:27 |



@Cenario33
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Cadastrar cliente e equipamento com conjunto na ordem de manutenção interna
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Cliente>
E preencher campo <Equipamento>
Então valida <PermitirAberturaDeOMParaEquipamentosDoConjunto> "Parâmetro Geral" aba "Ordem Manutenção" sub aba "Parâmetro 4"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados

Exemplos:
| Cliente | Equipamento | PermitirAberturaDeOMParaEquipamentosDoConjunto |
| 2       | 18          | Marcado                                        |



@Cenario34
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Cadastrar cliente e equipamento com conjunto na ordem de manutenção interna
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Manutenção"
E acessar "Ordem de Manutenção"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Cliente>
E preencher campo <Equipamento>
Então valida <PermitirAberturaDeOMParaEquipamentosDoConjunto> "Parâmetro Geral" aba "Ordem Manutenção" sub aba "Parâmetro 4"
E preencher campos disponíveis
E clicar em "Salvar"
E não grava dados

Exemplos:
| Cliente | Equipamento | PermitirAberturaDeOMParaEquipamentosDoConjunto |
| 2       | 18          | Desmarcado                                     |



@Cenario35
@Automatizado
@OrdemDeManutencao
Esquema do Cenario: Gerar NF de entrada com validação do parâmetro geral de NF-e emitido por terceiros (Nota fiscal > Parâmetros 4)
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
Quando clicar "Gerar NF Entrada"
E valida parâmetro <ImportarXMLRemessaDeBemParaConsertoNaOMEValidar> em parâmetros geral, aba "Nota fiscal" e sub aba "Parâmetros 4"
E selecionar <TipoOperacao>
E clicar "Própria"
E clicar "Ok"
Então gera NF com validação ST do CFOP cadastrado

Exemplos: 
| OrdemDeManutencao | Equipamento            | ImportarXMLRemessaDeBemParaConsertoNaOMEValidar | TipoOperacao |
| 1234              | Acabadorra de Concreto | Validar quantidade de itens/NCM                 | Entrada      |



@Cenario36
@Automatizado
@OrdemDeManutencao
Esquema do Cenario: Gerar NF de entrada com validação do parâmetro geral de NF-e emitido por terceiros (Nota fiscal > Parâmetros 4)
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
Quando clicar "Gerar NF Entrada"
E valida parâmetro <ImportarXMLRemessaDeBemParaConsertoNaOMEValidar> em parâmetros geral, aba "Nota fiscal" e sub aba "Parâmetros 4"
E selecionar <TipoOperacao>
E clicar "Terceiro"
E selecionar "NF-e (Modelo 55)"
E selecionar "XML"
E clicar "Ok"
Então gera NF com validação ST do CFOP cadastrado

Exemplos: 
| OrdemDeManutencao | Equipamento            | ImportarXMLRemessaDeBemParaConsertoNaOMEValidar | TipoOperacao |
| 1234              | Acabadorra de Concreto | Validar quantidade de itens/NCM                 | Entrada      |



@Cenario37
@Automatizado
@OrdemDeManutencao
Esquema do Cenario: Gerar NF de entrada com validação do parâmetro geral de NF-e emitido por terceiros (Nota fiscal > Parâmetros 4)
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
Quando clicar "Gerar NF Entrada"
E valida parâmetro <ImportarXMLRetornoDeBemParaConsertoNaOMEValidar> em parâmetros geral, aba "Nota fiscal" e sub aba "Parâmetros 4"
E selecionar <TipoOperacao>
E clicar "Terceiro"
E selecionar "Nota Fiscal (modelo 1)"
E inserir <DataEmissao>
E inserir <Serie>
E inserir <NumeroDaNota>
E clicar "Ok"
Então gera NF com validação ST do CFOP cadastrado

Exemplos: 
| OrdemDeManutencao | Equipamento            | ImportarXMLRetornoDeBemParaConsertoNaOMEValidar | TipoOperacao | DataEmissao | Serie | NumeroDaNota |
| 1234              | Acabadorra de Concreto | Validar quantidade de itens/NCM                 | Entrada      | DD/MM/AAAA  | 1     | 001          |



@Cenario38
@Automatizado
@OrdemDeManutencao
Esquema do Cenario: Gerar NF de entrada com validação do parâmetro geral de NF-e emitido por terceiros (Nota fiscal > Parâmetros 4)
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
Quando clicar "Gerar NF Remessa" da aba "Serviços de terceiro"
E valida parâmetro <ImportarXMLRetornoDeBemParaConsertoNaOMEValidar> em parâmetros geral, aba "Nota fiscal" e sub aba "Parâmetros 4"
E selecionar <TipoOperacao>
E clicar "Ok"
Então gera NF com validação ST do CFOP cadastrado

Exemplos: 
| OrdemDeManutencao | Equipamento            | ImportarXMLRetornoDeBemParaConsertoNaOMEValidar | TipoOperacao |
| 1234              | Acabadorra de Concreto | Validar quantidade de itens/NCM                 | Entrada      |



@Cenario39
@Automatizado
@OrdemDeManutencao
Esquema do Cenario: Gerar NF de devolução com validação do parâmetro geral de NF-e emitido por terceiros (Nota fiscal > Parâmetros 4)
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
Quando clicar "Gerar NF Devolução" da aba "Serviços de terceiro"
E valida parâmetro <ImportarXMLRetornoDeBemParaConsertoNaOMEValidar> em parâmetros geral, aba "Nota fiscal" e sub aba "Parâmetros 4"
E selecionar <TipoOperacao>
E clicar "Requisitar"
E clicar "Terceiro"
E selecionar "NF-e (Modelo 55)"
E selecionar "XML"
E clicar "Ok"
Então gera NF com validação ST do CFOP cadastrado

Exemplos: 
| OrdemDeManutencao | Equipamento            | ImportarXMLRetornoDeBemParaConsertoNaOMEValidar | TipoOperacao |
| 1234              | Acabadorra de Concreto | Validar quantidade de itens/NCM                 | Entrada      |



@Cenario40
@Automatizado
@OrdemDeManutencao
Esquema do Cenario: Gerar NF de devolução com validação do parâmetro geral de NF-e emitido por terceiros (Nota fiscal > Parâmetros 4)
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
Quando clicar "Gerar NF Devolução" da aba "Serviços de terceiro"
E valida parâmetro <ImportarXMLRetornoDeBemParaConsertoNaOMEValidar> em parâmetros geral, aba "Nota fiscal" e sub aba "Parâmetros 4"
E selecionar <TipoOperacao>
E clicar "Requisitar"
E clicar "Terceiro"
E selecionar "Nota Fiscal (modelo 1)"
E inserir <DataEmissao>
E inserir <Serie>
E inserir <NumeroDaNota>
E clicar "Ok"
Então gera NF com validação ST do CFOP cadastrado

Exemplos: 
| OrdemDeManutencao | Equipamento            | ImportarXMLRetornoDeBemParaConsertoNaOMEValidar | TipoOperacao | DataEmissao | Serie | NumeroDaNota |
| 1234              | Acabadorra de Concreto | Validar quantidade de itens/NCM                 | Entrada      | DD/MM/AAAA  | 1     | 001          |