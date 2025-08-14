#language: pt
#Proposta
#ForcaDeVendasWeb


Funcionalidade: Gerenciar Propostas 
  Como um usuário do Forca de Vendas Web 
  Eu quero gerenciar as propostas de venda ou locação
  Para ter controle da situação dos equipamentos 


@Cenario1
@Automatizar
@PropostaElaboracao
Esquema do Cenario: Criar Proposta
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
Quando clicar em "+Proposta"
E preencher os campos disponíveis
E clicar em "Salvar"
E clicar "Produto"
E selecionar <Produto>
E clicar "+Adicionar"
E clicar "Concluir Elaboração"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Produto                                | MensagemDeSucesso              |
| PG100G -  Acabadora de Concreto PG100G | Proposta criado(a) com sucesso |



@Cenario2
@Automatizar
@PropostaElaboracao
Esquema do Cenario: Concluir elaboração com produto com valor zerado
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
Quando clicar em "+Proposta"
E preencher os campos disponíveis
E clicar em "Salvar"
E clicar "Produto"
E selecionar <Produto>
E clicar "+Adicionar"
E clicar "Concluir Elaboração"
E clciar "Confirmar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Produto                                | MensagemDeSucesso              |
| PG100G -  Acabadora de Concreto PG100G | Proposta criado(a) com sucesso |



@Cenario3
@Automatizar
@PropostaElaboracao
Esquema do Cenario: Alterar empresa da Proposta
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Detalhes"
Quando clicar "Alterar Empresa"
E selecionar <Empresa>
E clicar em "Alterar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | Empresa     | MensagemDeSucesso            |
| 5769-01  | BH LOCADORA | Empresa alterada com sucesso |



@Cenario4
@Manual
@Proposta
Esquema do Cenario: Criar atividade de elaboração na Proposta 
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
Quando clicar em "+Atividade"
E preencher os campos disponíveis
E clicar em "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Produto                                | MensagemDeSucesso                        |
| PG100G -  Acabadora de Concreto PG100G | Atividade teste - AQS salva com sucesso! |



@Cenario5
@Automatizar
@Proposta
Esquema do Cenario: Iniciar atividade da Proposta
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja com <Atividade> 
Quando clicar em "Iniciar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | Atividade | MensagemDeSucesso                        |
| 5769-01  | AQS       | Atividade teste - AQS salva com sucesso! |



@Cenario6
@Automatizar
@Proposta
Esquema do Cenario: Excluir atividade da Proposta
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja com <Atividade> 
Quando clicar em "Excluir"
E confirmar "Sim"
Entao exclui atividade 
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | Atividade | MensagemDeSucesso                        |
| 5769-01  | AQS       | Atividade teste - AQS salva com sucesso! |



@Cenario7
@Automatizar
@Proposta
Esquema do Cenario: Cencelar atividade da Proposta
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja com <Atividade> 
Quando clicar em "Cancelar"
E confirmar "Sim"
Entao grava os dados
E apresenta <MensagemAtividade>

Exemplos:
| Proposta | Atividade | MensagemAtividade                        |
| 5769-01  | AQS       | Atividade teste - AQS salva com sucesso! |



@Cenario8
@Manual
@Proposta
Esquema do Cenario: Adicionar nota na Proposta
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração" 
Quando clicar em "+ Nota"
E preencher o campo 
E clicar "Incluir"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso       |
| 5769-01  | Nota criada com sucesso |



@Cenario9
@Automatizar
@Proposta
Esquema do Cenario: Excluir nota da Proposta
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração" 
E esteja na aba "Nota"
Quando clicar em "Excluir nota"
E confirmar "Sim"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso         |
| 5769-01  | Nota excluída com sucesso |



@Cenario10
@Manual
@PropostaElaboracao
Esquema do Cenario: Inserir Projeto Integrado CAD na Proposta 
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E proposta seja <TipoDeProposta>
E tenha projetos integrados CAD cadastrado no Sisloc 
Quando clicar em "+ Projeto Integrado CAD"
E inserir <ProjetoCAD>
E preencher os dados 
E clicar "Copiar Dados"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | TipoDeProposta | ProjetoCAD | MensagemDeSucesso                          |
| 5950-01  | Locação        | TESTE AQS  | Projeto Integrado CAD inserido com sucesso |



@Cenario11
@Automatizar
@PropostaElaboracao
Esquema do Cenario: Disponibilidade Futura no Projeto Integrado CAD da Proposta 
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E proposta seja <TipoDeProposta>
E tenha projetos integrados CAD cadastrado no Sisloc 
Quando clicar em "+ Projeto Integrado CAD"
E inserir <ProjetoCAD>
E clicar "Ações"
E seleciona <DisponibilidadeDiaria>
Entao exibe os dados 

Exemplos:
| Proposta | TipoDeProposta | ProjetoCAD | DisponibilidadeDiaria                           |
| 5769-01  | Locação        | TESTE AQS  | Considerar orçamento realizados                 |
| 5769-01  | Locação        | TESTE AQS  | Mostrar somente dias com o estoque insuficiente |



@Cenario12
@Automatizar
@PropostaElaboracao
Esquema do Cenario: Excluir produto no Projeto Integrado CAD da Proposta 
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E proposta seja <TipoDeProposta>
E tenha projetos integrados CAD cadastrado no Sisloc 
Quando clicar em "+ Projeto Integrado CAD"
E inserir <ProjetoCAD>
E clicar "Excluir" no <Produto>
Entao exclui o produto 

Exemplos:
| Proposta | TipoDeProposta | ProjetoCAD | Produto                               |
| 5950-01  | Locação        | TESTE AQS  | PG100G - Acabadora de Concreto PG100G |



@Cenario13
@Manual
@PropostaElaboracao
Esquema do Cenario: Desvincular Projeto Integrado CAD na Proposta 
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E proposta seja <TipoDeProposta>
E tenha projetos integrados CAD cadastrado no Sisloc 
E proposta esteja vinculada ao <ProjetoCAD>
Quando clicar em "Visualizar Projeto Integrado CAD"
E clicar "Desvincular Projeto Integrado CAD da Proposta"
E clicar "Sim"
Entao desvinculad Projeto Integado CAD da Proposta
E exibe <MensagemDeSucesso>

Exemplos:
| Proposta | TipoDeProposta | ProjetoCAD | MensagemDeSucesso                                          |
| 5950-01  | Locação        | TESTE AQS  | Desvinculo com Projeto Integrado CAD executado com sucesso |



@Cenario14
@Manual
@PropostaElaboracao
Esquema do Cenario: Inserir acréssimo ou desconto no produto da Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
Quando clicar em "Acrés/Desc. PRODUTO"
E preencher os campos disponíveis
E clicar em "Aplicar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso                             |
| 5950-01  | Desconto Geral aplicado nos items com sucesso |



@Cenario15
@Manual
@PropostaElaboracao
Esquema do Cenario: Alterar data da Remessa Da Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
Quando clicar em "Datas Remessa"
E preencher os campos disponíveis
E clicar em "Aplicar"
Entao grava os dados
E apresenta <MensagemData>

Exemplos:
| Proposta | MensagemData                 |
| 5950-01  | Datas alteradas com sucesso! |



@Cenario16
@Manual
@PropostaElaboracao
Esquema do Cenario: Adicionar composição na Proposta  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E proposta seja <TipoDeProposta>
E esteja na aba "Produtos/Serviços"
Quando clicar em "+ Composição"
E preencher os campos disponíveis
E clicar em "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | TipoDeProposta | MensagemDeSucesso               |
| 5950-01  | Locação        | Composição inserida com sucesso |



@Cenario17
@Manual
@PropostaElaboracao
Esquema do Cenario: Adicionar produto de locação na Proposta  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com <Status> 
E seja proposta <Tipo> 
E esteja na aba "Produtos/Serviços"
Quando clicar em "+ Produto"
E preencher <ProdutoVenda>
E preencher <Ambiente> 
E preencher <Complemento> 
E preencher <Observacao> 
E preencher <ReferenciaVolume>
E preencher <dataPrevisao>
E preencher <DiasPrevistos>
E preensher <DataRetorno>
E clicar "Adicionar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | Tipo  | ProdutoVenda | Ambiente | Complemento | Observacao  | ReferenciaVolume | DataPrevisao | DiasPrevistos | DataRetorno | MensagemDeSucesso            |
| 5769-01  | Venda | Bosch Pinhão |          |             | Teste teste |                  |              |               |             | Produto inserido com sucesso |



@Cenario18
@Manual
@PropostaElaboracao
Esquema do Cenario: Adicionar vários produtos de locação na Proposta  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com <Status> 
E seja proposta <Tipo> 
E esteja na aba "Produtos/Serviços"
Quando clicar em "+ Vários Produtos"
E preencher <ProdutoVenda>
E preencher <Ambiente> 
E preencher <Complemento> 
E preencher <Observacao> 
E preencher <ReferenciaVolume>
E preencher <dataPrevisao>
E preencher <DiasPrevistos>
E preensher <DataRetorno>
E clicar "Adicionar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | Tipo  | ProdutoVenda | Ambiente | Complemento | Observacao  | ReferenciaVolume | DataPrevisao | DiasPrevistos | DataRetorno | MensagemDeSucesso            |
| 5769-01  | Venda | Bosch Pinhão |          |             | Teste teste |                  |              |               |             | Produto inserido com sucesso |



@Cenario19
@Manual
@PropostaElaboracao
Esquema do Cenario: Editar produto de locação da Proposta  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com <Status> 
E seja proposta <Tipo> 
E esteja na aba "Produtos/Serviços"
Quando clicar em "Seta" no <Produto>
E preencher <ProdutoVenda>
E preencher <Ambiente> 
E preencher <Complemento> 
E preencher <Observacao> 
E preencher <ReferenciaVolume>
E preencher <dataPrevisao>
E preencher <DiasPrevistos>
E preensher <DataRetorno>
E clicar "Adicionar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | Tipo  | ProdutoVenda | Ambiente | Complemento | Observacao  | ReferenciaVolume | DataPrevisao | DiasPrevistos | DataRetorno | MensagemDeSucesso            |
| 5769-01  | Venda | Bosch Pinhão |          |             | Teste teste |                  |              |               |             | Produto inserido com sucesso |



@Cenario20
@Automatizar
@PropostaElaboracao
Esquema do Cenario: Excluir produto de locação da Proposta  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E proposta seja <TipoDeProposta>
E esteja na aba "Produtos/Serviços"
Quando clicar em "Seta" no <Produto>
E e clicar "Excluir"
E clicar "Sim"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | TipoDeProposta | Produto           | MensagemDeSucesso                     |
| 5950-01  | Locação        | 7511 - Bebebdouro | Item selecionado removido com sucesso |



@Cenario21
@Manual
@PropostaElaboracao
Esquema do Cenario: Criar Parâmetro de Apontamento no produto da Proposta  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
Quando clicar em "Seta" no <Produto>
E clicar "+Parâmetro de Apontamento"
E preencher os dados 
E clicar "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | Produto                               | MensagemDeSucesso                             |
| 5950-01  | PG90G - Acabadora de Concreto PG90G 2 | Parâmetros de apontamento salvos com sucesso! |



@Cenario22
@Automatizar
@PropostaElaboracao
Esquema do Cenario: Visualizar patrimônio referência do produto da Proposta  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
Quando clicar em "Seta" no <Produto>
E clicar "Patrimônio Referência"
Entao exibe os dados dos patrimônios 

Exemplos:
| Proposta | Produto                               | 
| 5950-01  | PG90G - Acabadora de Concreto PG90G 2 | 



@Cenario23
@Automatizar
@PropostaElaboracao
Esquema do Cenario: Excluir patrimônio referência do produto da Proposta  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
Quando clicar em "Seta" no <Produto>
E clicar "Patrimônio Referência"
E clicar no <Patrimonio> 
E clicar "Excluir"
Entao exclui patrimônio
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | Produto                               | Patrimonio     | MensagemDeSucesso                             |
| 5950-01  | PG90G - Acabadora de Concreto PG90G 2 | Bebebdouro 010 | Referência do patrimônio excluída com sucesso |



@Cenario24
@Manual
@PropostaElaboracao
Esquema do Cenario: Adicionar serviço na Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
Quando clicar em "+ Serviço" 
E preencher os dados 
E clicar "Adicionar"
Entao adiciona serviço
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso               |
| 5950-01  | Serviço inserido(a) com sucesso |



@Cenario25
@Manual
@PropostaElaboracao
Esquema do Cenario: Adicionar vários serviços na Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
Quando clicar em "+ Vários Serviços" 
E preencher os dados 
E clicar "Adicionar"
Entao adiciona seviços 
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso                  |
| 5950-01  | Serviços inseridos(as) com sucesso |



@Cenario26
@Manual
@PropostaElaboracao
Esquema do Cenario: Adicionar Acrés/Desc. SERVIÇO na Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
E esteja com <Servico> 
Quando clicar em "Adicionar Acés/Desc. SERVIÇO" 
E preencher os dados 
E clicar "Aplicar"
Entao adiciona acres/desc no serviço da prosposta 
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | Servico    | MensagemDeSucesso                       |
| 5950-01  | Ajudante 3 | Acréscimo/Desconto aplicado com sucesso |



@Cenario27
@Manual
@PropostaElaboracao
Esquema do Cenario: Editar Acés/Desc. SERVIÇO na Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
E esteja com <Servico> 
Quando clicar na "Seta" 
E clicar "Editar"
E preencher os dados 
E clicar "Salvar"
Entao salva edição do serviço
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | Servico    | MensagemDeSucesso                         |
| 5950-01  | Ajudante 3 | Acréscimo/Desconto atualizado com sucesso |



@Cenario28
@Automatizar
@PropostaElaboracao
Esquema do Cenario: Excluir Acés/Desc. SERVIÇO na Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
E esteja com <Servico> 
Quando clicar na "Seta" 
E clicar "Excluir"
E clicar "Sim"
Entao salva edição patrimônio
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | Servico    | MensagemDeSucesso                       |
| 5950-01  | Ajudante 3 | Acréscimo/Desconto excluído com sucesso |



@Cenario29
@Automatizar
@Proposta
Esquema do Cenario: Editar detalhes da Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Detalhes"
Quando clicar "Editar Detalhes"
E preenhcer os dados 
E clicar "Salvar"
Entao salva edição dos detalhes
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso                  |
| 5950-01  | Detalhes atualizado(a) com sucesso |



@Cenario30
@Automatizar
@Proposta
Esquema do Cenario:  Alterar vencimento da Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Detalhes"
Quando clicar "Alterar Vencimento"
E preenhcer os dados 
E clicar "Salvar"
Entao salva data de venciemento 
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso                    |
| 5950-01  | Vencimento atualizado(a) com sucesso |



@Cenario31
@Manual
@Proposta
Esquema do Cenario: Adicionar Contatos na Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Contato"
Quando clicar "+ Contato"
E clicar em Contato
E clicar "+ Novo Contato"
E preencher os dados 
E clicar "Salvar"
E clicar "Adicionar"
Entao grava contato  
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso            |
| 5950-01  | Contato inserido com sucesso |



@Cenario32
@Automatizar
@Proposta
Esquema do Cenario: Excluir Contato na Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Contato"
E tenha contatos adicionais 
Quando clicar "Excluir"
E clicar "Sim"
Entao exclui contato  
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso            |
| 5950-01  | Contato excluído com sucesso |



@Cenario33
@Manual
@Proposta 
Esquema do Cenario: Alterar Fotos da Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Fotos"
Quando clicar "Carregar Imagem"
E selecionar imagem
E clicar "Sim"
Entao grava imagem 
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso             |
| 5950-01  | Imagem adicionada com sucesso |



@Cenario34
@Manual
@Proposta 
Esquema do Cenario: Remover imagem da Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Fotos"
Quando clicar "Remover Imagem"
E selecionar imagem
E clicar "Sim"
Entao remove imagem 
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso           |
| 5950-01  | Imagem removida com sucesso |



@Cenario35
@Automatizar
@Proposta 
Esquema do Cenario: Anexar arquivo na Proposta  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Anexos"
Quando clicar "Anexar Arquivos"
E clicar "Anexar Arquivos"
E <Marcar> "Anexar a proposta"
E clicar "Salvar"
Entao remove imagem 
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | Marcar      | MensagemDeSucesso               |
| 5950-01  | Selecionado | Arquivo(S) salvo(s) com sucesso |



@Cenario36
@Automatizar
@Proposta 
Esquema do Cenario: Editar arquivo da Proposta  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Anexos"
E esteja com anexo
Quando clicar "Seta"
E clicar "Editar"
E preencher os dados
E clicar "Salvar"
Entao remove imagem 
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso                   |
| 5950-01  | Arquivo(s) editado(s) com sucesso ! |



@Cenario37
@Automatizar
@Proposta 
Esquema do Cenario: Excluir arquivo da Proposta  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Anexos"
E esteja com anexo
Quando clicar "Seta"
E clicar "Excluir"
E clicar "Sim"
Entao remove arquivo
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso            |
| 5950-01  | Arquivo excluído com sucesso |



@Cenario38
@Manual
@Proposta 
Esquema do Cenario: Campos customizados da Proposta  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
Quando clicar na <Proposta>
E clicar na aba "Campos customizados"
E preencher os dados 
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso         |
| 5950-01  | Campos salvos com sucesso |



@Cenario39
@Manual
@PropostaNegociacao 
Esquema do Cenario: Adicionar atividade aprovação da Proposta
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja em negociação
Quando clicar "+ Atividade"
E preencher os dados 
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso            |
| 5950-01  | Atividade criada com sucesso |



@Cenario40
@Manual
@PropostaNegociacao
Esquema do Cenario: Adicionar nota de aprovação da Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja em negociação
Quando clicar "+ Atividade"
E preencher os dados 
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso       |
| 5950-01  | Nota criada com sucesso |



@Cenario41
@Automatizar
@PropostaNegociacao
Esquema do Cenario: Estornar Elaboração da Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja em negociação
Quando clicar "Estornar Elaboração"
E clicar "Sim"
Entao estorna elaboração
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemEstorno                  |
| 5950-01  | Elaboração estornada com sucesso |



@Cenario42
@Automatizar
@PropostaNegociacao
Esquema do Cenario: Revisar Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja em negociação
Quando clicar "Revisar Proposta"
E clicar "Sim"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso                |
| 5950-01  | Nova revisão gerada com sucesso. |



@Cenario43
@Automatizar
@PropostaNegociacao
Esquema do Cenario: Proposta perdida 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja em negociação
Quando clicar "Proposta Perdida"
E preencher os dados
E clicar "Salvar"
Entao grava proposta como perdida

Exemplos:
| Proposta | 
| 5950-01  | 



@Cenario44
@Manual
@PropostaNegociacao
Esquema do Cenario: Aprovar Proposta criando novo contrato
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja em negociação
E clicar "Aprovar Proposta"
E clicar na "Remessa"
E esteja com  <DataInicio>
E esteja com  <CobrarApartir>
E esteja com  <Transporte>
E esteja com <Frete>
E selecionar <GeraNF>
E preencher os dados 
Quando marcar "Criar um novo contrato"
E preencher <Obra>
E preencher <Conta>
E preencher <TipoCobranca> 
E preencher os dados 
E clicar "Aprovar Proposta"
E clicar "Confirmar"
Entao grava os dados 
E grava remessa na ficha de locação do cliente no Sisloc  
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | DataInicio | CobrarApartir | Transporte | Frete                               | GeraNF | Obra  | Conta | TipoCobranca | MensagemDeSucesso                                                            |
| 5769-02  | 06/01/24   | 06/01/24      | Locadora   | Próprio - por conta do destinatário | Sim    | teste | Itau  | A vista      | Proposta Oportunidade aqs aprovada com sucesso! Clique em Ok para prosseguir |



@Cenario45
@Manual
@PropostaNegociacao
Esquema do Cenario: Aprovar Proposta selecionando contrato existente
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja em negociação
Quando clicar "Aprovar Proposta"
E clicar na "Remessa"
E preencher <DataInicio>
E preencher <CobrarApartir>
E preencher <Transporte>
E selecionar <Frete>
E selecionar <GeraNF>
E preencher os dados 
E clicar aba "Selecionar Contrato Existente"
E selecionar <Remessa>
E clicar "Aprovar Proposta"
E clicar "Confirmar"
Entao grava os dados 
E grava remessa na ficha de locação do cliente no Sisloc  
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | DataInicio | CobrarApartir | Transporte | Frete                               | GeraNF | MensagemDeSucesso                                                            |
| 5769-02  | 06/01/24   | 06/01/24      | Locadora   | Próprio - por conta do destinatário | Sim    | Proposta Oportunidade aqs aprovada com sucesso! Clique em Ok para prosseguir |



@Cenario46
@Manual
@PropostaNegociacao
Esquema do Cenario: Estornar aprovação da Proposta com remessa no Sisloc 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja aprovada
E tenha remessa no Sisloc 
Quando clicar "Estornar Aprovação"
E clicar "Sim"
Entao apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso                                                         |
| 5769-02  | Proposta não pode ser estornada, pois existe remessa vinculada no SISLOC. |



@Cenario47
@Manual
@PropostaNegociacao
Esquema do Cenario: Estornar aprovação da Proposta sem remessa no Sisloc 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja aprovada
E não tenha remessa no Sisloc 
Quando clicar "Estornar Aprovação"
E clicar "Sim"
Entao estorna Proposta para negociação 
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso               |
| 5769-02  | Aprovação estornada com sucesso |



@Cenario48
@Manual
@Proposta
Esquema do Cenario: Visualizar conta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Detalhes"
Quando clicar "Visualizar Conta"
Entao abre tela da conta 

Exemplos:
| Proposta |
| 5769-02  |



@Cenario49
@Manual
@Proposta
Esquema do Cenario: Visualizar origem 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Detalhes"
Quando clicar "Visualizar Origem"
Entao abre tela do cadastro da origem

Exemplos:
| Proposta |
| 5769-02  |



@Cenario50
@Manual
@Proposta
Esquema do Cenario: Visualizar vendedor 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Detalhes"
Quando clicar "Visualizar Vendedor"
Entao abre tela do cadastro do vendedor 

Exemplos:
| Proposta |
| 5769-02  |



@Cenario51
@Manual
@Proposta
Esquema do Cenario: Visualizar oportunidade 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Detalhes"
Quando clicar "Visualizar Origem"
Entao abre tela do cadastro de origem

Exemplos:
| Proposta |
| 5769-02  |



@Cenario52
@Manual
@Proposta
Esquema do Cenario: Visualizar segmento 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Detalhes"
Quando clicar "Visualizar Segmento"
Entao abre tela do cadastro de segmento

Exemplos:
| Proposta |
| 5769-02  |



@Cenario53
@Manual
@Proposta
Esquema do Cenario: Visualizar Captador
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Detalhes"
Quando clicar "Visualizar Captador"
Entao abre tela do cadastro de captador 

Exemplos:
| Proposta |
| 5769-02  |



@Cenario54
@Manual
@Proposta
Esquema do Cenario: Alterar tipo de proposta  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Detalhes"
Quando clicar "Tipo de proposta"
E altar os dados 
E clicar "Alterar"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso              |
| 5769-02  | Proposta alterada com sucesso! |



@Cenario55
@Manual
@Proposta
Esquema do Cenario: Alterar preço base 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Detalhes"
Quando clicar "Alterar Preço Base"
E altar os dados 
E clicar "Alterar"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso                |
| 5769-02  | Preço base alterado com sucesso! |



@Cenario56
@Manual
@Proposta
Esquema do Cenario: Alterar tipo de locação 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Detalhes"
Quando clicar "Alterar Tipo de Locação"
E altar os dados 
E clicar "Alterar"
E clicar "Sim"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso                     |
| 5769-02  | Tipo de locação alterado com sucesso! |



@Cenario57
@Manual
@Proposta
Esquema do Cenario: Visualizar tipo de locação 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Detalhes"
Quando clicar "Visualizar Tipo de Locação"
Entao exibe cadastro de tipo de locação

Exemplos:
| Proposta |
| 5769-02  |



@Cenario58
@Manual
@Proposta
Esquema do Cenario: Alterar tabela de preço locação 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Detalhes"
Quando clicar "Alterar Tipo de Locação"
E altar os dados 
E clicar "Alterar"
E clicar "Sim"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso                     |
| 5769-02  | Tipo de locação alterado com sucesso! |



@Cenario59
@Manual
@Proposta
Esquema do Cenario: Visualizar tabela de preço locação 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja na aba "Detalhes"
Quando clicar "Visualizar Tipo de Locação"
Entao exibe cadastro de Tabela de Preço  

Exemplos:
| Proposta | 
| 5769-02  | 



@Cenario60
@Automatizar
@Proposta
Cenario: Pesquisar uma proposta
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta" 
Quando inserir pesquisa
E clicar na "Lupa"
Entao exibe dados pesquisados



@Cenario61
@Manual
@Proposta
Esquema do Cenario: Imrpimir documento 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
Quando clicar "Imprimir documento"
E selecionar "Documento"
E clicar "Imprimir"
Entao exibe documento 

Exemplos:
| Proposta | 
| 5769-02  | 



@Cenario62
@Manual
@Proposta
Esquema do Cenario: Imrpimir Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
Quando clicar "Imprimir Proposta"
E selecionar "Documento"
E clicar "Imprimir"
Entao exibe documento 

Exemplos:
| Proposta | 
| 5769-02  | 



@Cenario63
@Automatizar
@Proposta
Esquema do Cenario: Enviar email da  Proposta
Dado que esteja logado no Força de Vendas Web com usuário funcionário 
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
Quando clicar "Enviar email"
E preencher os dados 
E clicar "Enviar"
Entao envia email 

Exemplos:
| Proposta | 
| 5769-02  | 



@Cenario64
@Automatizar
@Proposta
Esquema do Cenario: Enviar whatsapp  da  Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
Quando clicar "Enviar whatsapp"
E preencher os dados 
E clicar "Enviar"
Entao envia mensagem whatsapp

Exemplos:
| Proposta | 
| 5769-02  | 



@Cenario65
@Automatizar
@Proposta
Cenario: Atualizar listagem de Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta" 
Quando clicar "Limpar resultados"
Entao limpa listagem de proposta 



@Cenario66
@Automatizar
@Proposta
Cenario: Filtrar Proposta
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta" 
Quando clicar "Filtros"
E preencher os campos 
E clicar "Filtrar"
Entao exibe dados filtrados  



@Cenario67
@Automatizar
@Proposta
Cenario: Exportar para excel as propostas filtradas
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta" 
Quando clicar em "Exportação Excel"
E selecionar os campos 
E clicar "Exportar Excel"
Entao exporta as propostas para excel 



@Cenario68
@Automatizar
@Proposta
Cenario: Auditoria das Propostas 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta" 
Quando clicar em "Auditoria Proposta"
E clicar em "Ação"
Entao exibe registro de exclusão da Proposta



@Cenario69
@Automatizar
@Proposta
Cenario: Visualizar total
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta" 
Quando clicar em "Visualizar total"
Entao exibe valor total das propostas 



@Cenario70
@Automatizar
@Proposta
Esquema do Cenario: Editar status de email 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta" 
Quando clicar em "Controle de email" na <Proposta>
E clicar "Status"
E clicar "Confirmar Edição"
Entao grava os dados
E grava <Status> 
E exibe <MensagemEmail>

Exemplos:
| Proposta | Status         | MensagemEmail                           |
| 5769-02  | Falha no envio | Lista de emails atualizada com sucesso! |



@Cenario71
@Automatizar
@Proposta
Esquema do Cenario: Excluir lista de email
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta" 
Quando clicar em "Controle de email" na <Proposta>
E clicar "Excluir"
E selecionar o email
E clicar "Confirmar Deleção"
Entao grava os dados
E exibe <MensagemDeSucesso>

Exemplos:
| Proposta | Status         | MensagemDeSucesso                       |
| 5769-02  | Falha no envio | Lista de emails atualizada com sucesso! |



@Cenario72
@Automatizar
@Proposta
Esquema do Cenario: Imprimir documento pela listagem
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta" 
Quando clicar na "Seta" na <Proposta>
E clicar "Imprimir Documento"
E selecionar "Documento"
E clicar "Imprimir"
Entao exibe documento 

Exemplos:
| Proposta  |
| 005950-02 |



@Cenario73
@Automatizar
@Proposta
Esquema do Cenario: Imprimir documento pela listagem
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta" 
Quando clicar na "Seta" na <Proposta>
E clicar "Imprimir Documento"
E selecionar "Documento"
E clicar "Imprimir"
Entao exibe documento 

Exemplos:
| Proposta  |
| 005950-02 |



@Cenario74
@Automatizar
@Proposta
Esquema do Cenario: Imprimir proposta pela listagem
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta" 
Quando clicar na "Seta" na <Proposta>
E clicar "Imprimir Proposta"
E selecionar "Documento"
E clicar "Imprimir"
Entao exibe documento 

Exemplos:
| Proposta  |
| 005950-02 |



@Cenario75
@Automatizar
@Proposta
Esquema do Cenario: Enviar email pela listagem
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta" 
Quando clicar na "Seta" na <Proposta>
E clicar "Enviar email"
E preencher os dados 
E clicar "Enviar"
Entao envia email 

Exemplos:
| Proposta  |
| 005950-02 |



@Cenario76
@Automatizar
@Proposta
Esquema do Cenario: Excluir proposta pela listagem
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta" 
Quando clicar na "Seta" na <Proposta>
E clicar "Excluir"
E clicar "Sim"
Entao exclui Proposta 

Exemplos:
| Proposta  |
| 000602-01 |



@Cenario77
@Manual
@PropostaElaboracao
Esquema do Cenario: Inserir produto para venda na Proposta 
Dado esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com <Status> 
E seja proposta <Tipo> 
E esteja na aba "Venda"
Quando clicar em "+ Produto Venda"
E preencher <ProdutoVenda>
E preencher <Complemento> 
E preencher <Observacao> 
E preencher <ReferenciaVolume>
E preencher <Quantidade>
E preencher <Valor>
E preencher <TipoDesconto>
E preencher <AplicacaoDesconto
E preencher <dataPrevisao>
E preencher <DiasPrevistos>
E preensher <DataRetorno>
E clicar "Adicionar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | Tipo  | ProdutoVenda | Ambiente | Complemento | Observacao  | ReferenciaVolume | Quantidade | Valor | TipoDesconto | DataPrevisao | DiasPrevistos | DataRetorno | MensagemDeSucesso            |
| 5769-01  | Venda | Bosch Pinhão |          |             | Teste teste |                  | 1          | 10    | R$           |              |               |             | Produto inserido com sucesso |



@Cenario78
@Manual
@PropostaElaboracao
Esquema do Cenario: Inserir vários produtos para venda na Proposta 
Dado esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com <Status> 
E seja proposta <Tipo> 
E esteja na aba "Venda"
Quando clicar em "+ Vários Produto Venda"
E preencher <ProdutoVenda>
E preencher <Ambiente> 
E preencher <Complemento> 
E preencher <Observacao> 
E preencher <ReferenciaVolume>
E preencher <dataPrevisao>
E preencher <DiasPrevistos>
E preensher <DataRetorno>
E clicar "Adicionar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | Tipo  | ProdutoVenda | Ambiente | Complemento | Observacao  | ReferenciaVolume | Quantidade | Valor | TipoDesconto | DataPrevisao | DiasPrevistos | DataRetorno | MensagemDeSucesso            |
| 5769-01  | Venda | Bosch Pinhão |          |             | Teste teste |                  | 1          | 10    | R$           |              |               |             | Produto inserido com sucesso |



@Cenario79
@Manual
@PropostaElaboracao
Esquema do Cenario: Editar produtos para venda na Proposta 
Dado esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com <Status> 
E seja proposta <Tipo> 
E esteja na aba "Venda"
E tenha produto inserido
Quando clicar na "Seta" do <ProdutoVenda>
E preencher <ProdutoVenda>
E preencher <Ambiente> 
E preencher <Complemento> 
E preencher <Observacao> 
E preencher <ReferenciaVolume>
E preencher <dataPrevisao>
E preencher <DiasPrevistos>
E preensher <DataRetorno>
E clicar "Adicionar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | Tipo  | ProdutoVenda | Ambiente | Complemento | Observacao  | ReferenciaVolume | Quantidade | Valor | TipoDesconto | DataPrevisao | DiasPrevistos | DataRetorno | MensagemDeSucesso            |
| 5769-01  | Venda | Bosch Pinhão |          |             | Teste teste |                  | 1          | 10    | R$           |              |               |             | Produto inserido com sucesso |


@Cenario80
@Manual
@PropostaElaboracao
Esquema do Cenario: Excluir produtos para venda na Proposta 
Dado esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E proposta seja <TipoDeProposta>
E esteja na aba "Venda"
E tenha produto inserido 
Quando clicar na "Seta" do <ProdutoVenda>
E clicar "Excluir"
E clicar "Sim"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | TipoDeProposta | ProdutosVenda | MensagemDeSucesso                     |
| 5769-01  | Venda          | Bosch Mola    | Item selecionado removido com sucesso |



@Cenario81
@Manual
@PropostaElaboracao
Esquema do Cenario: Inserir acréssimo ou desconto no produto na venda da Proposta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Venda"
Quando clicar em "Acrés/Desc. VENDA"
E preencher os campos disponíveis
E clicar em "Aplicar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso                             |
| 5950-01  | Desconto Geral aplicado nos items com sucesso |



@Cenario82
@Manual
@PropostaElaboracao
Esquema do Cenario: Gerenciar parcelas da venda na Proposta
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Venda"
Quando clicar em "Gerenciar Parcelas"
E preencher os campos disponíveis
E clicar "Confirmar"
E clicar em "Salvar Parcelas"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso                |
| 5950-01  | Parcelas cadastradas com sucesso |



@Cenario83
@Manual
@PropostaElaboracao
Esquema do Cenario: Editar parcelas da venda na Proposta
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Venda"
E tenha parcelas inseridas 
Quando clicar em "Gerenciar Parcelas"
E clicar "Editar"
E preencher os dados
E clicar "Confirmar"
E clicar em "Salvar Parcelas"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso                |
| 5950-01  | Parcelas cadastradas com sucesso |



@Cenario84
@Manual
@PropostaElaboracao
Esquema do Cenario: Excluir parcelas da venda na Proposta
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Venda"
E tenha parcelas inseridas 
Quando clicar em "Gerenciar Parcelas"
E clicar "Excluir"
E clicar "Sim"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso              |
| 5950-01  | Parcelas removidas com sucesso |



@Cenario85
@Manual
@PropostaNegociacao
Esquema do Cenario: Estornar aprovação da Proposta com remessa no Sisloc 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja aprovada
E tenha <Remessa> no Sisloc 
Quando clicar "Estornar Aprovação"
E clicar "Sim"
Entao não estorna aprovação proposta 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Proposta  | Remessa | MensagemDeSucesso                                                                                                                                                                                |
| aqs conta | 4959    | Mensagem retornada pelo Sisloc: Pelo motivo abaixo, esta operação não pôde ser executada:Existe(m) remessa(s) (004959-02) vinculada(s) no Sisloc. Exclua-a(s) ou cancele-a(s) e tente novamente. |



@Cenario86
@Manual
@PropostaNegociacao
Esquema do Cenario: Estornar aprovação da Proposta com pedido de venda no Sisloc 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja aprovada
E tenha <PedidoVenda> no Sisloc 
Quando clicar "Estornar Aprovação"
E clicar "Sim"
Entao não estorna aprovação da proposta 
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta  | PedidoVenda | MensagemDeSucesso                                                                                                                                                                      |
| aqs conta | 15781       | Mensagem retornada pelo Sisloc: Pelo motivo abaixo, esta operação não pôde ser executada:Existe pedido de venda (015871) vinculado no Sisloc. Exclua-o ou cancele-o e tente novamente. |



@Cenario87
@Manual
@PropostaNegociacao
Esquema do Cenario: Estornar aprovação da Proposta com remessa cancelada no Sisloc 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja aprovada
E tenha <Remessa> cancelada no Sisloc 
Quando clicar "Estornar Aprovação"
E clicar "Sim"
Entao estorna aprovação da proposta

Exemplos:
| Proposta  | Remessa |
| aqs conta | 4959    |



@Cenario88
@Manual
@PropostaNegociacao
Esquema do Cenario: Estornar aprovação da Proposta pedido de venda cancelado no Sisloc 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja aprovada
E tenha <PedidoVenda> cancelado no Sisloc 
Quando clicar "Estornar Aprovação"
E clicar "Sim"
Entao estorna aprovação da proposta 

Exemplos:
| Proposta  | PedidoVenda |
| aqs conta | 15781       |



@Cenario89
@Manual
@PropostaServico
Esquema do Cenario: Adicionar serviço de frete com valor de desconto dentro do limite do usuário
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E que esteja logado no Sisloc 
E tenha <Limite> de desconto no cadastro do <Usuario>
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
Quando clicar em "+ Serviço" 
E selecionar <Servico>
E adicionar <Desconto>
E clicar "+ Adicionar"
Entao não grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Usuario | Limite | Proposta | Servico                                   | Desconto | MensagemDeSucesso              |
| Admin   | 10     | 5952-01  | Fretes /Carretos e Transportes de Compras | 9        | Serviço adicionado com sucesso |


@Cenario90
@Manual
@PropostaServico
Esquema do Cenario: Adicionar serviço de frete com valor de desconto execedente do limite do usuário
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E que esteja logado no Sisloc 
E tenha <Limite> de desconto no cadastro do <Usuario>
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
Quando clicar em "+ Serviço" 
E selecionar <Servico>
E adicionar <Desconto>
E clicar "+ Adicionar"
Entao não grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Usuario | Limite | Proposta | Servico                                   | Desconto | MensagemDeSucesso                                                                                                                                                                   |
| Admin   | 10     | 5952-01  | Fretes /Carretos e Transportes de Compras | 30       | Serviço "Fretes/Carrtos e Transportes de Compras" não pôde ser adicionado devido aos(s) seguinte(s) erro(s):-Valor (R$xx,00 ultrapassa limite de desconto do usuário que é de 10%.) |



@Cenario91
@Manual
@PropostaServico
Esquema do Cenario: Editar serviço de frete com valor de desconto dentro do limite do usuário
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E que esteja logado no Sisloc 
E tenha <Limite> de desconto no cadastro do <Usuario>
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
Quando clicar editar no <Servico>
E adicionar <Desconto>
E clicar "+Salvar"
Entao não grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Usuario | Limite | Proposta | Servico                                   | Desconto | MensagemDeSucesso              |
| Admin   | 10     | 5952-01  | Fretes /Carretos e Transportes de Compras | 8        | Serviço adicionado com sucesso |


@Cenario92
@Manual
@PropostaServico
Esquema do Cenario: Editar serviço de frete com valor de desconto execedente do limite do usuário
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E que esteja logado no Sisloc 
E tenha <Limite> de desconto no cadastro do <Usuario>
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
Quando clicar editar no <Servico>
E adicionar <Desconto>
E clicar "+Salvar"
Entao não grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Usuario | Limite | Proposta | Servico                                   | Desconto | MensagemDeSucesso                                                                                                                                                                   |
| Admin   | 10     | 5952-01  | Fretes /Carretos e Transportes de Compras | 30       | Serviço "Fretes/Carrtos e Transportes de Compras" não pôde ser adicionado devido aos(s) seguinte(s) erro(s):-Valor (R$xx,00 ultrapassa limite de desconto do usuário que é de 10%.) |


@Cenario93
@Manual
@PropostaServico
Esquema do Cenario: Adicionar vários serviços de frete com valor de desconto dentro do limite do usuário
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E que esteja logado no Sisloc 
E tenha <Limite> de desconto no cadastro do <Usuario>
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
Quando clicar em "+ Vrios Serviço" 
E selecionar <Servico>
E adicionar <Desconto>
E clicar "+ Adicionar"
Entao não grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Usuario | Limite | Proposta | Servico                                   | Desconto | MensagemDeSucesso              |
| Admin   | 10     | 5952-01  | Fretes /Carretos e Transportes de Compras | 10       | Serviço adicionado com sucesso |


@Cenario94
@Manual
@PropostaServico
Esquema do Cenario: Adicionar vários serviços de frete com valor de desconto execedente do limite do usuário
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E que esteja logado no Sisloc 
E tenha <Limite> de desconto no cadastro do <Usuario>
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
Quando clicar em "+ Vrios Serviço" 
E selecionar <Servico>
E adicionar <Desconto>
E clicar "+ Adicionar"
Entao não grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Usuario | Limite | Proposta | Servico                                   | Desconto | MensagemDeSucesso                                                                                                                                                                   |
| Admin   | 10     | 5952-01  | Fretes /Carretos e Transportes de Compras | 30       | Serviço "Fretes/Carrtos e Transportes de Compras" não pôde ser adicionado devido aos(s) seguinte(s) erro(s):-Valor (R$xx,00 ultrapassa limite de desconto do usuário que é de 10%.) |



@Cenario95
@Manual
@PropostaElaboracao
Esquema do Cenario: Adicionar Acrés/Desc. SERVIÇO na Proposta com valor de acréscimo dentro do limite do usuário
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E que esteja logado no Sisloc 
E tenha <Limite> de desconto no cadastro do <Usuario>
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
E esteja com <Servico> 
Quando clicar em "Adicionar Acés/Desc. SERVIÇO" 
E selecionar <Aplicacao>
E preencher <Valor> 
E clicar "Aplicar"
Entao adiciona acres/desc no serviço da prosposta 
E apresenta <MensagemDeSucesso>

Exemplos:
| Usuario | Limite | Proposta | Servico                                   | Aplicacao | Valor | MensagemDeSucesso              |
| Admin   | 10     | 5952-01  | Fretes /Carretos e Transportes de Compras | Acréscimo | 10    | Serviço adicionado com sucesso |



@Cenario96
@Manual
@PropostaElaboracao
Esquema do Cenario: Adicionar Acrés/Desc. SERVIÇO na Proposta com valor excedente do limite do usuário
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E que esteja logado no Sisloc 
E tenha <Limite> de desconto no cadastro do <Usuario>
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
E esteja com <Servico> 
Quando clicar em "Adicionar Acés/Desc. SERVIÇO" 
E selecionar <Aplicacao>
E preencher <Valor> 
E clicar "Aplicar"
Entao adiciona acres/desc no serviço da prosposta 
E apresenta <MensagemDeSucesso>

Exemplos:
| Usuario | Limite | Proposta | Servico                                   | Aplicacao | Valor | MensagemDeSucesso                                                                                                                                                                   |
| Admin   | 10     | 5952-01  | Fretes /Carretos e Transportes de Compras | Acréscimo | 30    | Serviço "Fretes/Carrtos e Transportes de Compras" não pôde ser adicionado devido aos(s) seguinte(s) erro(s):-Valor (R$xx,00 ultrapassa limite de desconto do usuário que é de 10%.) |



@Cenario97
@Manual
@PropostaAprovacao
Esquema do Cenario: Aprovar Proposta criando novo contrato
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja em negociação
Quando clicar "Aprovar Proposta"
E clicar na "Remessa"
E preencher os dados 
E marcar "Criar um novo contrato"
E clicar "Aprovar Proposta"
E clicar "Confirmar"
Entao grava os dados 
E grava remessa na ficha de locação do cliente no Sisloc  
E grava informações do local da obra na <FichaLocacao>
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | FichaLocacao | Pessoa    | MensagemDeSucesso                                                            |
| 5769-02  | 4962         | aqs conta | Proposta Oportunidade aqs aprovada com sucesso! Clique em Ok para prosseguir |



@Cenario98
@Manual
@PropostaAprovacao
Esquema do Cenario: Aprovar Proposta criando com contrato ja existente
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja em negociação
Quando clicar "Aprovar Proposta"
E clicar na "Remessa"
E preencher os dados 
E marcar "Contrato existente"
E clicar "Aprovar Proposta"
E clicar "Confirmar"
Entao grava os dados 
E grava remessa na ficha de locação do cliente no Sisloc  
E não grava informações do local da obra na <FichaLocacao>
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | FichaLocacao | MensagemDeSucesso                                                            |
| 5769-02  | 4962         | Proposta Oportunidade aqs aprovada com sucesso! Clique em Ok para prosseguir |



@Cenario99
@Manual
@PropostaEndereco
Esquema do Cenario: Buscar contato
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta> 
Quando clicar "Contatos"
E clicar na "Buscar contato"
E preencher os dados 
E marcar um contato 
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso         |
| 5769-02  | Contato salvo com sucesso |



@Cenario100
@Manual
@PropostaElaboracao
Esquema do Cenario: Inserir produto para venda de acordo com o tipo de item no Sisloc 
Dado esteja logado no Força de Vendas Web com usuário funcionário
E esteja com o parâmetro <VendaDeEstoqueTiposDeItem>
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E proposta seja <TipoDeProposta>
E esteja na aba "Venda"
Quando clicar em "+ Produto Venda"
E clicar em buscar
Entao apresenta produtos do tipo configurado no parâmetro

Exemplos:
| VendaDeEstoqueTiposDeItem | TipoDeProposta | Proposta |
| Mercadoria de Revenda     | Ambos          | 1792-01  |



@Cenario101
@Manual
@PropostaElaboracao
Esquema do Cenario: Inserir vários produtos para venda de acordo com o tipo de item no Sisloc 
Dado esteja logado no Força de Vendas Web com usuário funcionário
E esteja com o parâmetro <VendaDeEstoqueTiposDeItem>
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E proposta seja <TipoDeProposta>
E esteja na aba "Venda"
Quando clicar em "+ Vários Produtos Venda"
E clicar em "buscar"
Entao apresenta produtos do tipo configurado no parâmetro

Exemplos:
| VendaDeEstoqueTiposDeItem | TipoDeProposta | Proposta |
| Meterial de Uso           | Venda          | 1792-01  |



@Cenario102
@Manual
@PropostaElaboracao
Esquema do Cenario: Editar produtos para venda na Proposta de acordo com o tipo de item no Sisloc
Dado esteja logado no Força de Vendas Web com usuário funcionário
E esteja com o parâmetro <VendaDeEstoqueTiposDeItem>
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E proposta seja <TipoDeProposta>
E esteja na aba "Venda"
E tenha produto inserido 
Quando clicar editar no <Produto>
E preencher os dados 
E clicar "+ Salvar"
Entao então grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| VendaDeEstoqueTiposDeItem | TipoDeProposta | Proposta | MensagemDeSucesso            |
| Produto Acabado           | Venda          | 1792-01  | Produto inserido com sucesso |



@Cenario103
@Manual
@PropostaElaboracao
Esquema do Cenario: Inserir item de venda inválido de acordo com o parâmetro tipo de item na edição de produto 
Dado esteja logado no Força de Vendas Web com usuário funcionário
E esteja com o parâmetro <VendaDeEstoqueTiposDeItem>
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E proposta seja <TipoDeProposta>
E esteja na aba "Venda"
E tenha produto inserido com <ParametroAnterior>
Quando clicar editar no <Produto>
E clicar "buscar" 
Entao então apresenta produtos do <ParametroAtual>

Exemplos:
| VendaDeEstoqueTiposDeItem | TipoDeProposta | Proposta | ParametroAnterior     | ParametroAtual  |
| Produto Acabado           | Ambos          | 1792-01  | Mercadoria de Revenda | Produto Acabado |



@Cenario104
@Automatizar
@PropostaNegociacao
Esquema do Cenario: Estornar Proposta perdida 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja com status "Perdida"
Quando clicar "Estornar Perda"
E clicar "Sim"
Entao estorna perda da proposta 

Exemplos:
| Proposta | 
| 5950-01  | 



@Cenario105
@Manual
@PropostaElaboracaoPatrimonio
Esquema do Cenario: Selecionar patrimônio no produto da proposta de venda 
Dado esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E proposta seja <TipoDeProposta>
E esteja na aba "Venda"
E possua produto inserido 
E selecionar <Produto>
E produto esteja configurado como "Tem patrimônio" no Sisloc
Quando clicar "Patrimônio Referência"
E pesquisar patrimônio
E selecionar <Patrimonio>
E clicar "Salvar"
Entao grava o produto vinculado ao patrimônio selecionado

Exemplos:
| Proposta  | TipoDeProposta | Produto                               | Patrimonio |
| aqs conta | Ambos          | PG100G-1 Acabadora de Concreto PG100G | PG-10      |



@Cenario106
@Automatizar
@PropostaElaboracaoPatrimonio
Esquema do Cenario: Visualizar patrimônio referência do produto da proposta de venda
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E proposta seja <TipoDeProposta>
E possua produto inserido 
E selecionar <Produto>
Quando clicar "Patrimônio Referência"
Entao exibe os dados dos patrimônios 

Exemplos:
| Proposta | TipoDeProposta | Produto                               |
| 5950-01  | Venda          | PG90G - Acabadora de Concreto PG90G 2 |



@Cenario107
@Automatizar
@PropostaElaboracaoPatrimonio
Esquema do Cenario: Editar patrimônio referência do produto da proposta de venda
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E proposta seja <TipoDeProposta>
E possua produto inserido 
E selecionar <Produto>
E clicar "Patrimônio Referência"
E estiver com patrimônio preenchido  
Quando filtrar registro  
E selecionar <Patrimonio>
Entao alterar o partrimônio referência do produto

Exemplos:
| Proposta | TipoDeProposta | Produto                               | Patrimonio |
| 5950-01  | Venda          | PG90G - Acabadora de Concreto PG90G 2 | PG-10      |



@Cenario108
@Automatizar
@PropostaElaboracaoPatrimonio
Esquema do Cenario: Excluir patrimônio referência do produto da Proposta  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
Quando clicar em "Seta" no <Produto>
E clicar "Patrimônio Referência"
E clicar no <Patrimonio> 
E clicar "Excluir"
Entao exclui patrimônio
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | Produto                               | Patrimonio     | MensagemDeSucesso                             |
| 5950-01  | PG90G - Acabadora de Concreto PG90G 2 | Bebebdouro 010 | Referência do patrimônio excluída com sucesso |



@Cenario108
@Automatizar
@PropostaElaboracaoPatrimonio
Esquema do Cenario: Editar patrimônio referência do produto da proposta de venda com proposta em "Negociação"
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Negociação"
E proposta seja <TipoDeProposta>
E possua produto inserido 
E selecionar <Produto>
E clicar "Patrimônio Referência"
E estiver com patrimônio preenchido  
Quando filtrar registro  
E selecionar <Patrimonio>
E clicar "Confirmar"
Entao não alterar o partrimônio referência do produto
E apresenta <MensagemDeRetorno>

Exemplos:
| Proposta | TipoDeProposta | Produto                               | Patrimonio | MensagemDeRetorno                                                            |
| 5950-01  | Venda          | PG90G - Acabadora de Concreto PG90G 2 | PG-10      | Só é possivel atualizar o patrimônio quando a proposta estiver em elaboração |



@Cenario109
@Manual
@PropostaAprovacaoPatrimonio
Esquema do Cenario: Aprovar Proposta de venda com patrimônio no selecionado 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja em negociação
E possua produto com <Patrimonio>
Quando clicar "Aprovar Proposta"
E clicar na "Remessa"
E preencher os dados 
E clicar "Aprovar Proposta"
E clicar "Confirmar"
Entao grava proposta com status "Aprovada"
E apresenta <MensagemDeSucesso>
E grava pedido de venda no Sisloc 
E grava patrimonio na aba 5 - Produtos no pedido de venda 

Exemplos:
| Proposta | Patrimonio | MensagemDeSucesso                                                            |
| 5769-02  | PG-10      | Proposta Oportunidade aqs aprovada com sucesso! Clique em Ok para prosseguir |



@Cenario110
@Manual
@PropostaAprovacaoPatrimonio
Esquema do Cenario: Aprovar proposta de venda sem selecionar patrimônio 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja em negociação
E possua <Produto> inserido
E produto esteja configurado como "Tem patrimônio" no Sisloc
E não esteja com patrimônio referência selecionado 
Quando clicar "Aprovar Proposta"
Entao não aprova proposta 
E apresenta <MensagemDeRetorno>

Exemplos:
| Proposta | Patrimonio | MensagemDeRetorno                   |
| 5769-02  | PG-10      | Seleção de patrimônio não realizada |



@Cenario111
@Manual
@Proposta
Esquema do Cenario: Adicionar nota na Proposta com parâmetro aba padrão 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E esteja com parâmetro "Define a aba padrão do fluxo de trabalho da Conta" como "Nota"
E <Proposta> esteja com status "Em Elaboração" 
Quando clicar em "+ Nota"
E preencher o campo 
E clicar "Incluir"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | MensagemDeSucesso       |
| 5769-01  | Nota criada com sucesso |



@Cenario112
@Manual
@Proposta
Esquema do Cenario: Criar atividade na proposta com parâmetro aba padrão 
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E esteja com parâmetro "Define a aba padrão do fluxo de trabalho da Conta" como "Atividade"
E <Proposta> esteja com status "Em Elaboração"
Quando clicar em "+Atividade"
E preencher os campos disponíveis
E clicar em "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Produto                                | MensagemDeSucesso                        |
| PG100G -  Acabadora de Concreto PG100G | Atividade teste - AQS salva com sucesso! |



@Cenario113
@Automatizar
@Proposta
Esquema do Cenario: Ordernar listegem das propostas pela coluna 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar <Empresa>
E selecionar "Processos"
E selecionar "Proposta" 
Quando clicar na <Coluna>
Entao ordena ordem da listagem 

Exemplos:
| Empresa | Coluna        |
| Matriz  | Data Validade |
| Matriz  | Status        |



@Cenario114
@Manual
@PropostaElaboracao
Esquema do Cenario: Alterar parâmetros de Apontamento 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E esteja na aba "Produtos/Serviços"
E esteja com parâmetros de apontamento configurado 
Quando clicar em "Seta" no <Produto>
E clicar "+Parâmetro de Apontamento"
E editar os dados
E clicar "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | Produto                               | MensagemDeSucesso                             |
| 5950-01  | PG90G - Acabadora de Concreto PG90G 2 | Parâmetros de apontamento salvos com sucesso! |



@Cenario115
@Manual
@PropostaElaboracao
Esquema do Cenario: Editar composição na Proposta  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Proposta"
E <Proposta> esteja com status "Em Elaboração"
E proposta seja <TipoDeProposta>
E esteja na aba "Produtos/Serviços"
E esteaj com composição adicionada 
Quando clicar em "Editar"
E editar campos 
E clicar em "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Proposta | TipoDeProposta | MensagemDeSucesso               |
| 5950-01  | Locação        | Composição inserida com sucesso |



@Cenario116
@Manual
@PropostaElaboracao
Esquema do Cenario: Inserir Produto locação valor diária 
Dado esteja logado no Força de Vendas Web com usuário funcionário
E esteja com o parâmetro <Tipo Locacao>
E <Tipo Locacao> esteja com <Fator>
E esteja com <Tabela de Preco> com valor diária preenchido 
E selecionar "Processos" no Força de Vendas 
E selecionar "Proposta" no Força de Vendas 
E proposta tenha <Tipo> 
E proposta tenha <Preco baseado em>
Quando clicar em "+Produto"
E inserir <Produto>
E clicar "Salvar"
Entao <Resultado>

Exemplos:
| Tipo Locacao | Fator                          | Tabela de Prec | Tipo    | Preco baeado em | Produto | Resultado        |
| AQS          | 1º Período: Pró-rata Vl.Diária | MG             | Locacao | Peça            | PG90    | Com valor diária |
| AQS          | 1º Período: Pró-rata Vl.Diária | MG             | Locacao | KG              | PG90    | Sem valor diária |
| AQS          | 1º Período: Pró-rata Vl.Diária | MG             | Locacao | Misto           | PG90    | Sem valor diária |
| AQS          | 1º Período: Pró-rata Vl.Perído | MG             | Locacao | Peça            | PG90    | Sem valor diária |
| AQS          | 1º Período: Fator Vl.Diária    | MG             | Locacao | Peça            | PG90    | -                |
| AQS          | 1º Período: Fator Vl.Diária    | MG             | Locacao | KG              | PG90    | -                |
| AQS          | 1º Período: Fator Vl.Diária    | MG             | Locacao | Misto           | PG90    | -                |
| AQS          | 1º Período: Fator Vl.Período   | MG             | Locacao | Peça            | PG90    | -                |
| AQS          | Renovação: Pró-rata Vl.Diária  | MG             | Locacao | Peça            | PG90    | Com valor diária |
| AQS          | Renovação: Pró-rata Vl.Diária  | MG             | Locacao | KG              | PG90    | Sem valor diária |
| AQS          | Renovação: Pró-rata Vl.Diária  | MG             | Locacao | Misto           | PG90    | Sem valor diária |
| AQS          | Renovação: Pró-rata Vl.Perído  | MG             | Locacao | Peça            | PG90    | Sem valor diária |
| AQS          | Renovação: Fator Vl.Diária     | MG             | Locacao | Peça            | PG90    | -                |
| AQS          | Renovação: Fator Vl.Diária     | MG             | Locacao | KG              | PG90    | -                |
| AQS          | Renovação: Fator Vl.Diária     | MG             | Locacao | Misto           | PG90    | -                |
| AQS          | Renovação: Fator Vl.Período    | MG             | Locacao | Peça            | PG90    | -                |
| AQS          | Integral                       | MG             | Locacao | Peça            | PG90    | Sem valor diária |
| AQS          | Nº dias                        | MG             | Locacao | Peça            | PG90    | Sem valor diária |
| AQS          | Nº dias  30/31                 | MG             | Locacao | Peça            | PG90    | Sem valor diária |



@Cenario117
@Manual
@PropostaElaboracao
Esquema do Cenario: Inserir Produto locação valor diária 
Dado esteja logado no Força de Vendas Web com usuário funcionário
E esteja com o parâmetro <Tipo Locacao>
E <Tipo Locacao> esteja com <Fator>
E esteja com <Tabela de Preco> com valor diária preenchido 
E selecionar "Processos" no Força de Vendas 
E selecionar "Proposta" no Força de Vendas 
E proposta tenha <Tipo> 
E proposta tenha <Preco baseado em>
Quando clicar em "+Varios Produtos"
E inserir <Produto>
E clicar "Salvar"
Entao <Resultado>

Exemplos:
| Tipo Locacao | Fator                          | Tabela de Prec | Tipo    | Preco baeado em | Produto | Resultado        |
| AQS          | 1º Período: Pró-rata Vl.Diária | MG             | Locacao | Peça            | PG90    | Com valor diária |
| AQS          | 1º Período: Pró-rata Vl.Diária | MG             | Locacao | KG              | PG90    | Sem valor diária |
| AQS          | 1º Período: Pró-rata Vl.Diária | MG             | Locacao | Misto           | PG90    | Sem valor diária |
| AQS          | 1º Período: Pró-rata Vl.Perído | MG             | Locacao | Peça            | PG90    | Sem valor diária |
| AQS          | 1º Período: Fator Vl.Diária    | MG             | Locacao | Peça            | PG90    | -                |
| AQS          | 1º Período: Fator Vl.Diária    | MG             | Locacao | KG              | PG90    | -                |
| AQS          | 1º Período: Fator Vl.Diária    | MG             | Locacao | Misto           | PG90    | -                |
| AQS          | 1º Período: Fator Vl.Período   | MG             | Locacao | Peça            | PG90    | -                |
| AQS          | Renovação: Pró-rata Vl.Diária  | MG             | Locacao | Peça            | PG90    | Com valor diária |
| AQS          | Renovação: Pró-rata Vl.Diária  | MG             | Locacao | KG              | PG90    | Sem valor diária |
| AQS          | Renovação: Pró-rata Vl.Diária  | MG             | Locacao | Misto           | PG90    | Sem valor diária |
| AQS          | Renovação: Pró-rata Vl.Perído  | MG             | Locacao | Peça            | PG90    | Sem valor diária |
| AQS          | Renovação: Fator Vl.Diária     | MG             | Locacao | Peça            | PG90    | -                |
| AQS          | Renovação: Fator Vl.Diária     | MG             | Locacao | KG              | PG90    | -                |
| AQS          | Renovação: Fator Vl.Diária     | MG             | Locacao | Misto           | PG90    | -                |
| AQS          | Renovação: Fator Vl.Período    | MG             | Locacao | Peça            | PG90    | -                |
| AQS          | Integral                       | MG             | Locacao | Peça            | PG90    | Sem valor diária |
| AQS          | Nº dias                        | MG             | Locacao | Peça            | PG90    | Sem valor diária |
| AQS          | Nº dias  30/31                 | MG             | Locacao | Peça            | PG90    | Sem valor diária |


@Cenario118
@Automatizar
@PropostaElaboracao
Esquema do Cenario: Criar Proposta com tipo de locação sugerido automaticamente
Dado que esteja logado ao Força de Vendas Web com usuário funcionário 
E esteja com cadastro de <Pessoa> preenchido com <TipoLocacao> no Sisloc 
E esteja com <parametrogeralTipoLocacao> confgiruado no Força de Vendas
E selecionar "Processos"
E selecionar "Proposta"
Quando clicar em "+Proposta"
Entao campo "Tipo de Locação" é preenchido com <Dados>

Exemplos:
| Pessoa    | TipoLocacao | parametrogeralTipoLocacao | Dados |
| aqs conta | 28 dias     | 28 dias                   |       |
| aqs conta | 10 dias     |                           |       |
| aqs conta |             |                           |       |
