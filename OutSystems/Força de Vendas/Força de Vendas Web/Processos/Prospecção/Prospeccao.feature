#language: pt
#Prospecção
#ForcaDeVendasWeb


Funcionalidade: Registra dados de Prospects (mailing) para trabalho do comercial. 
  Como um usuário do Forca de Vendas Web 
  Eu quero gerenciar as prospecções de possíveis oportunidades 
  Para ter controle dos possíveis negócios para a empresa


@Cenario1
@Automatizar
@ProspeccaoElaboracao
Esquema do Cenario: Concluir elaboração de Prospecção
Dado que esteja logado ao Força de Vendas 
E esteja logado com Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
Quando clicar em "+Prospecção"
E preencher os campos disponíveis
E clicar em "Salvar"
E clicar "Produto"
E selecionar <Produto>
E clicar "+Adicionar"
E clicar "Concluir Elaboração"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Produto                                | MensagemDeSucesso             |
| PG100G -  Acabadora de Concreto PG100G | Prospeccão criada com sucesso |



@Cenario2
@Automatizar
@ProspeccaoElaboracao
Esquema do Cenario: Concluir elaboração com produto com valor zerado
Dado que esteja logado ao Força de vendas 
E esteja com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
Quando clicar em "+Prospecção"
E preencher os campos disponíveis
E clicar em "Salvar"
E clicar "Produto"
E selecionar <Produto>
E clicar "+Adicionar"
E clicar "Concluir Elaboração"
E clicar "Confirmar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Produto                                | MensagemDeSucesso             |
| PG100G -  Acabadora de Concreto PG100G | Prospeccão criada com sucesso |



@Cenario3
@Automatizar
@ProspeccaoElaboracao
Esquema do Cenario: Alterar detalhes da Prospecção
Dado que esteja logado ao Força de Vendas
E esteja logado com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E <Prospecao> esteja com status "A qualificar"
E esteja na aba "Detalhes"
E clicar em "Editar detalhes"
E preencher os dados 
E clicar "Salvar"
Entao grava os dados

Exemplos:
| Prospeccao  | 
| aqs contato | 



@Cenario4
@Manual
@Prospeccao
Esquema do Cenario: Criar atividade de elaboração na Prospecção
Dado que esteja logado ao Força de Vendas 
E esteja logado com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E <Prospeccao> esteja com status "A qualificar"
Quando clicar em "+Atividade"
E preencher os campos disponíveis
E clicar em "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao  | MensagemDeSucesso                        |
| aqs contato | Atividade teste - AQS salva com sucesso! |



@Cenario5
@Automatizar
@Prospeccao
Esquema do Cenario: Iniciar atividade da Prospecção
Dado que esteja logado ao Força de vendas 
E esteja logado com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E <Prospeccao> esteja com status "A qualificar"
E esteja com <Atividade> 
Quando clicar em "Iniciar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao  | Atividade | MensagemDeSucesso                      |
| aqs contato | aqs conta | Atividade aqs conta salva com sucesso! |



@Cenario6
@Automatizar
@Prospeccao
Esquema do Cenario: Excluir atividade da Prospecção
Dado que esteja logado ao Força de Vendas 
E esteja logado com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E <Prospeccao> esteja com status "A qualificar"
E esteja com <Atividade> 
Quando clicar em "Excluir"
E confirmar "Sim"
Entao exclui atividade 
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao  | Atividade | MensagemDeSucesso                        |
| aqs contato | aqs conta | Atividade teste - AQS salva com sucesso! |



@Cenario7
@Automatizar
@Prospeccao
Esquema do Cenario: Cancelar atividade da Prospecção
Dado que esteja logado ao Força de Vendas 
E esteja logado com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E <Prospeccao> esteja com status "A qualificar"
E esteja com <Atividade> 
Quando clicar em "Cancelar"
E confirmar "Sim"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao  | Atividade | MensagemDeSucesso                        |
| aqs contato | aqs conta | Atividade teste - AQS salva com sucesso! |



@Cenario8
@Manual
@Prospeccao
Esquema do Cenario: Adicionar nota na Prospecção
Dado que esteja logado Força de Vendas
E esteja com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E <Prospeccao> esteja com status "A qualificar" 
Quando clicar em "+ Nota"
E preencher o campo 
E clicar "Incluir"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao  | MensagemDeSucesso      |
| aqs contato | Nota salva com sucesso |



@Cenario9
@Automatizar
@Prospeccao
Esquema do Cenario: Excluir nota da Prospecção
Dado que esteja logado ao Força de Vendas 
E esteja logado com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E <Prospeccao> esteja com status "A qualificar"
E esteja na aba "Nota"
Quando clicar em "Excluir nota"
E confirmar "Sim"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao | MensagemDeSucesso         |
| aqs conta  | Nota excluída com sucesso |



@Cenario10
@Manual
@Prospeccao
Esquema do Cenario: Editar detalhes da Prospecção 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Detalhes"
Quando clicar "Editar Detalhes"
E preenhcer os dados 
E clicar "Salvar"
Entao salva edição dos detalhes

Exemplos:
| Prospeccao   | 
| aqs contatos |



@Cenario11
@Automatizar
@Prospeccao 
Esquema do Cenario:  Alterar vencimento da Prospecção
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Detalhes"
Quando clicar "Alterar Vencimento"
E preenhcer os dados 
E clicar "Salvar"
Entao salva data de vencimento 

Exemplos:
| Prospeccao   |
| aqs contatos | 



@Cenario12
@Manual
@Prospeccao
Esquema do Cenario: Adicionar endereços na Prospecção 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Endereços"
Quando clicar "+ Endereço"
E preencher os dados 
E clicar "Salvar"
Entao grava contato  
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao  | MensagemDeSucesso          |
| aqs contato | Endereço salvo com sucesso |



@Cenario13
@Manual
@Prospeccao
Esquema do Cenario: Editar endereços na Prospecção 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Endereços"
Quando clicar "Editar"
E preencher os dados 
E clicar "Salvar"
Entao grava contato  
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao  | MensagemDeSucesso          |
| aqs contato | Endereço salvo com sucesso |



@Cenario14
@Manual
@Prospeccao
Esquema do Cenario: Abrir mapa do Endereço
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Endereços"
Quando clicar "Mapa"
Entao abre mapa em outra aba do navegador 

Exemplos:
| Prospeccao  | 
| aqs contato | 



@Cenario15
@Manual
@Prospeccao
Esquema do Cenario: Adicionar Contatos na Prospecção 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Contato"
Quando clicar "+ Contato"
E clicar em Contato
E clicar "+ Novo Contato"
E preencher os dados 
E clicar "Salvar"
E clicar "Adicionar"
Entao grava contato  

Exemplos:
| Prospeccao  | 
| aqs contato | 



@Cenario16
@Automatizar
@Prospeccao
Esquema do Cenario: Excluir Contato na Prospecção 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Contato"
E tenha contatos adicionais 
Quando clicar "Excluir"
E clicar "Sim"
Entao exclui contato  
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao   | MensagemDeSucesso            |
| aqs contatos | Contato excluído com sucesso |



@Cenario17
@Manual
@Prospeccao 
Esquema do Cenario: Adicionar foto na Prospecção 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Fotos"
Quando clicar "Carregar Imagem"
E selecionar imagem
E clicar "Sim"
Entao grava imagem 
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao   | MensagemDeSucesso             |
| aqs contatos | Imagem adicionada com sucesso |



@Cenario18
@Manual
@Prospeccao 
Esquema do Cenario: Remover imagem da Prospecção 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Fotos"
Quando clicar "Remover Imagem"
E selecionar imagem
E clicar "Sim"
Entao remove imagem 
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao   | MensagemDeSucesso           |
| aqs contatos | Imagem removida com sucesso |



@Cenario19
@Automatizar
@Prospeccao 
Esquema do Cenario: Anexar arquivo na Prospecção  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Anexos"
Quando clicar "Anexar Arquivos"
E clicar "Anexar Arquivos"
E clicar "Salvar"
Entao remove imagem 
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao   | MensagemDeSucesso               |
| aqs contatos | Arquivo(S) salvo(s) com sucesso |



@Cenario20
@Manual
@Prospeccao 
Esquema do Cenario: Editar arquivo da Prospecção  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Anexos"
E esteja com anexo
Quando clicar "Seta"
E clicar "Editar"
E preencher os dados
E clicar "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao   | MensagemDeSucesso                   |
| aqs contatos | Arquivo(s) editado(s) com sucesso ! |



@Cenario21
@Automatizar
@Prospeccao 
Esquema do Cenario: Excluir arquivo da Prospecção  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Anexos"
E esteja com anexo
Quando clicar "Seta"
E clicar "Excluir"
E clicar "Sim"
Entao remove arquivo
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao  | MensagemDeSucesso           |
|aqs contatos | Arqivo removido com sucesso |



@Cenario22
@Manual
@Prospeccao 
Esquema do Cenario: Campos customizados da Prospecção  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
Quando clicar na <Prospeccao>
E clicar na aba "Campos customizados"
E preencher os dados 
E clicar "Salvar"
Entao grava os dados 

Exemplos:
| Prospeccao   | 
| aqs contatos | 



@Cenario23
@Automatizar
@ProspeccaoQualificada
Esquema do Cenario: Estornar qualificação da Prospecção 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja qualificado
Quando clicar "Estornar"
E clicar "Sim"
Entao estorna prospecção para qualificar

Exemplos:
| Prospeccao   | 
| aqs contatos | 



@Cenario24
@Automatizar
@Prospeccao 
Esquema do Cenario: Prospecção desqualificada
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja a qualificar 
Quando clicar "Desqualificar"
E preencher os dados
E clicar "Salvar"
Entao grava revisão
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao   | MensagemDeSucesso                     |
| aqs contatos | Prospecção desqualificada com sucesso |



@Cenario25
@Automatizar
@Prospeccao 
Esquema do Cenario: Estornar Prospecção desqualificada
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja a Desqualificada 
Quando clicar "Estornar"
E clicar "Sim"
Entao estorna prospecção

Exemplos:
| Prospeccao   | 
| aqs contatos | 



@Cenario26
@Automatizar
@Prospeccao 
Esquema do Cenario: Duplicar prospecção 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja a qualificar 
Quando clicar "Duplicado"
E clicar "Sim"
Entao grava prospecção como duplicada
E cria outra prospecção
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao   | MensagemDeSucesso                |
| aqs contatos | Prospecção duplicada com sucesso |



@Cenario27
@Automatizar
@Prospeccao
Esquema do Cenario: Qualificar prospecção 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospecao>
Quando clicar "Qualificar" 
Entao grava os dados 
E cria conta 
E cria cadastro <Pessoa> no Sisloc
E sincroniza Fotos/Anexos do Força de vendas com cadastro no Sisloc 

Exemplos:
| Prospeccao | Pessoa |
| AQS 10     | AQS 10 |



@Cenario28
@Manual
@Prospeccao
Esquema do Cenario: Visualizar origem 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Detalhes"
Quando clicar "Visualizar Origem"
Entao abre tela do cadastro da origem

Exemplos:
| Prospeccao  |
| aqs contato |



@Cenario29
@Manual
@Prospeccao
Cenario: Visualizar segmento 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Detalhes"
Quando clicar "Visualizar Segmento"
Entao abre tela do cadastro de segmento

Exemplos:
| Prospeccao  |
| aqs contato |



@Cenario30
@Manual
@Prospeccao
Esquema do Cenario: Visualizar Captador
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Detalhes"
Quando clicar "Visualizar Captador"
Entao abre tela do cadastro de captador 

Exemplos:
| Prospeccao  |
| aqs contato |



@Cenario31
@Automatizar
@Prospeccao
Cenario: Pesquisar uma Prospecção
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção" 
Quando inserir pesquisa
E clicar na "Lupa"
Entao exibe dados pesquisados



@Cenario32
@Automatizar
@Prospeccao
Esquema do Cenario: Enviar email da  Prospecção
Dado que esteja logado no Força de Vendas Web com usuário funcionário 
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
Quando clicar "Enviar email"
E preencher os dados 
E clicar "Enviar"
Entao envia email 

Exemplos:
| Prospeccao  |
| aqs contato |



@Cenario33
@Automatizar
@Prospeccao
Cenario: Atualizar listagem de Prospecção 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção" 
Quando clicar "Limpar resultados"
Entao limpa listagem de Prospecção 



@Cenario34
@Automatizar
@Prospeccao
Cenario: Filtrar Prospecção
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção" 
Quando clicar "Filtros"
E preencher os campos 
E clicar "Filtrar"
Entao exibe dados filtrados  



@Cenario35
@Automatizar
@Prospeccao
Cenario: Exportar para excel as Prospecçãos filtradas
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção" 
Quando clicar em "Exportação Excel"
E selecionar os campos 
E clicar "Exportar Excel"
Entao exporta as Prospecçãos para excel 



@Cenario36
@Automatizar
@Prospeccao
Cenario: Auditoria das Prospecçãos 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção" 
Quando clicar em "Auditoria Prospecção"
E clicar em "Ação"
Entao exibe registro de exclusão da Prospecção



@Cenario37
@Automatizar
@Prospeccao
Esquema do Cenario: Excluir Prospecção pela listagem
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção" 
Quando clicar na "Seta" na <Prospeccao>
E clicar "Excluir"
E clicar "Sim"
Entao exclui Prospecção 

Exemplos:
| Prospeccao  |
| aqs contato |



@Cenario38
@Manual
@Prospeccao
Esquema do Cenario: Visualizar Vendedor
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Detalhes"
Quando clicar "Visualizar Vendedor"
Entao abre tela do cadastro do vendedor

Exemplos:
| Prospeccao |
| aqs v      |



@Cenario39
@Automatizar
@Prospeccao
Esquema do Cenario: Selecionar categoria CNH na criação da prospecção 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar "+ Prospecção"
Quando preenhcer os dados
E marcar <Tipo>
E configurar <Categoria> 
E clicar "Finalizar"
Entao grava os dados 
E apresenta <MensagemReotorno>

Exemplos:
| Tipo   | Categoria | MensagemDeSucesso                    |
| Fisica | A         | Prospecção "aqs v" salva com sucesso |



@Cenario40
@Automatizar
@Prospeccao
Esquema do Cenario: Editar categoria CNH na criação da prospecção 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospecao>
Quando clicar "Editar Detalhes"
E configurar <Categoria> 
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Tipo   | Categoria | MensagemDeSucesso            |
| AQS 20 | A         | Prospecção salva com sucesso |
| AQS 20 |           | Prospecção salva com sucesso |



@Cenario41
@Automatizar
@Prospeccao
Esquema do Cenario: Editar tipo de pessoa com cnh
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E esteja com parâmetro "Define a aba padrão do fluxo de trabalho da Conta" como "Nota"
E selecionar <Prospecao>
Quando clicar "Editar Detalhes"
E configurar <Tipo> 
Entao retira os campos de cnh 

Exemplos:
| Prospeccao | Tipo     |
| AQS 20     | Juridica |



@Cenario42
@Manual
@Prospeccao
Esquema do Cenario: Adicionar nota na Prospecção  com parâmetro aba padrão 
Dado que esteja logado Força de Vendas
E esteja com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E esteja com parâmetro "Define a aba padrão do fluxo de trabalho da Conta" como "Nota"
E <Prospeccao> esteja com status "A qualificar" 
Quando clicar em "+ Nota"
E preencher o campo 
E clicar "Incluir"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao  | MensagemDeSucesso      |
| aqs contato | Nota salva com sucesso |



@Cenario43
@Manual
@Prospeccao
Esquema do Cenario: Criar atividade na Prospecção com parâmetro aba padrão 
Dado que esteja logado ao Força de Vendas 
E esteja logado com usuário funcionário
E selecionar "Processos"
E selecionar "Prospecção"
E esteja com parâmetro "Define a aba padrão do fluxo de trabalho da Conta" como "Atividade"
E <Prospeccao> esteja com status "A qualificar"
Quando clicar em "+Atividade"
E preencher os campos disponíveis
E clicar em "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao  | MensagemDeSucesso                        |
| aqs contato | Atividade teste - AQS salva com sucesso! |



@Cenario44
@Manual
@Prospeccao
Esquema do Cenario: Adicionar endereços na Prospecção com módulo caçamba ativo
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja com parâmetro caçamba habilitado no Sisloc 
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Endereços"
Quando clicar "+ Endereço"
E preencher <CEP>
E selecionar <Estado>
E selecionar <Cidade>
E selecionar <Bairro> 
E preenhcer os dados 
E clicar "Salvar"
Entao grava endereço   
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao  | CEP      | Estado | Cidade         | Bairro  | MensagemDeSucesso          |
| aqs contato | 30140010 | MG     | Belo Horizonte | Savassi | Endereço salvo com sucesso |



@Cenario45
@Manual
@Prospeccao
Esquema do Cenario: Editar endereços na Prospecção com módulo caçamba ativo 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja com parâmetro caçamba habilitado no Sisloc 
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Endereços"
E esteja com endereço cadastrado 
Quando clicar "Editar"
E preencher <CEP>
E selecionar <Estado>
E selecionar <Cidade>
E selecionar <Bairro> 
E preenhcer os dados 
E clicar "Salvar"
Entao grava endereço
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao  | MensagemDeSucesso          |
| aqs contato | Endereço salvo com sucesso |



@Cenario46
@Manual
@Prospeccao
Esquema do Cenario: Excluir endereços na Prospecção com módulo caçamba ativo 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja com parâmetro caçamba habilitado no Sisloc 
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja na aba "Endereços"
E esteja com endereço cadastrado 
Quando clicar "Excluir"
E clicar "Sim"
Entao grava endereço 
E apresenta <MensagemDeSucesso>

Exemplos:
| Prospeccao  | MensagemDeSucesso             |
| aqs contato | Endereço excluído com sucesso |
