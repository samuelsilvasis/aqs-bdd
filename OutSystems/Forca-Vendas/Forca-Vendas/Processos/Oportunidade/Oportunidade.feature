#language: pt
#Oportunidade
#ForcaDeVendasWeb


Funcionalidade: Criar Oportunidade para geração de uma proposta.
  Como um usuário do Forca de Vendas Web 
  Eu quero gerenciar as oportunidades para utilização nas propostas 
  Para ter facilidade na criação de propostas 


Dado  esteja logado com Força de Vendas Web com usuário funcionário


@Cenario1
@Automatizar
@Oportunidade 
Esquema do Cenario: Criar Oportunidade 
E selecionar "Processos"
E selecionar "Oportunidade"
Quando clicar em "+Oportunidade"
E preencher os campos disponíveis
E clicar em "Criar"
E preencher os campos disponíveis
E clicar "Salvar"
Entao grava os dados
E cria cadastro de pessoa no Sisloc 
E apresenta <MensagemDeSucesso>

Exemplos:
| MensagemDeSucesso               |
| Oportunidade criada com sucesso |



@Cenario2
@Automatizar
@Oportunidade
Esquema do Cenario: Copiar informações da consulta do Cnpj 
E selecionar "Processos"
E selecionar "Oportunidade"
E selecionar "+Oportunidade"
Quando clicar "Buscar dados CNPJ"
E preencher <Cnpj>
E clicar "Consultar"
E clicar "Copiar informações"
Entao copia informações do cnpj para o cadastro

Exemplos:
| Cnpj               | 
| 06.135.538/0001-90 | 



@Cenario3
@Automatizar
@Oportunidade
Esquema do Cenario: Adicionar endereços na Oportunidade 
E selecionar "Processos"
E selecionar "Oportunidade"
E selecionar <Oportunidade>
E esteja na aba "Endereços"
Quando clicar "+ Endereço"
E preencher os dados 
E clicar "Salvar"
Entao grava endereço   
E apresenta <MensagemDeSucesso>

Exemplos:
| Oportunidade | MensagemDeSucesso          |
| aqs conta 6  | Endereço salvo com sucesso |



@Cenario4
@Manual
@Oportunidade
Esquema do Cenario: Editar endereços na Oportunidade 
E selecionar "Processos"
E selecionar "Oportunidade"
E selecionar <Oportunidade>
E esteja na aba "Endereços"
Quando clicar "Editar"
E preencher os dados 
E clicar "Salvar"
Entao grava contato  
E apresenta <MensagemDeSucesso>

Exemplos:
| Oportunidade | MensagemDeSucesso          |
| aqs conta 6  | Endereço salvo com sucesso |



@Cenario5
@Manual
@Oportunidade
Esquema do Cenario: Abrir mapa do Endereço
E selecionar "Processos"
E selecionar "Oportunidade"
E selecionar <Oportunidade>
E esteja na aba "Endereços"
Quando clicar "Mapa"
Entao abre mapa em outra aba do navegador 

Exemplos:
| Oportunidade |
| aqs conta 6  |



@Cenario6
@Manual
@Oportunidade
Esquema do Cenario: Adicionar Contatos na Oportunidade 
E selecionar "Processos"
E selecionar "Oportunidade"
E selecionar <Oportunidade>
E esteja na aba "Contato"
Quando clicar "+ Contato"
E clicar em Contato
E clicar "+ Novo Contato"
E preencher os dados 
E clicar "Salvar"
E clicar "Adicionar"
Entao grava contato  

Exemplos:
| Oportunidade |
| aqs conta 6  |



@Cenario7
@Automatizar
@Oportunidade
Esquema do Cenario: Editar Contato na Oportunidade 
E selecionar "Processos"
E selecionar "Oportunidade"
E selecionar <Oportunidade>
E esteja na aba "Contato"
E tenha contatos adicionais 
Quando clicar "Editar"
E alterar os dados
E clicar "Salvar"
Entao grava os dados  
E apresenta <MensagemDeSucesso>

Exemplos:
| Oportunidade | MensagemDeSucesso                 |
| aqs contatos | Contato atualizado(a) com sucesso |



@Cenario8
@Automatizar
@Oportunidade
Esquema do Cenario: Excluir Contato na Oportunidade 
E selecionar "Processos"
E selecionar "Oportunidade"
E selecionar <Oportunidade>
E esteja na aba "Contato"
E tenha contatos adicionais 
Quando clicar "Excluir"
E clicar "Sim"
Entao exclui contato  
E apresenta <MensagemDeSucesso>

Exemplos:
| Oportunidade | MensagemDeSucesso            |
| aqs contatos | Contato excluído com sucesso |



@Cenario9
@Manual
@Oportunidade
Esquema do Cenario: Adicionar imagem na Oportunidade 
E selecionar "Processos"
E selecionar "Oportunidade"
E selecionar <Oportunidade>
E esteja na aba "Fotos"
Quando clicar "Carregar Imagem"
E selecionar imagem
E clicar "Sim"
Entao grava imagem 
E apresenta <MensagemDeSucesso>

Exemplos:
| Oportunidade | MensagemDeSucesso             |
| aqs contatos | Imagem adicionada com sucesso |



@Cenario10
@Manual
@Oportunidade
Esquema do Cenario: Remover imagem da Oportunidade 
E selecionar "Processos"
E selecionar "Oportunidade"
E selecionar <Oportunidade>
E esteja na aba "Fotos"
E tenha foto adicionada
Quando clicar "Remover Imagem"
E selecionar imagem
E clicar "Sim"
Entao remove imagem 
E apresenta <MensagemDeSucesso>

Exemplos:
| Oportunidade | MensagemDeSucesso           |
| aqs contatos | Imagem removida com sucesso |



@Cenario11
@Manual
@Oportunidade
Esquema do Cenario: Criar atividade 
E selecionar "Processos"
E selecionar <Oportunidade>
Quando clicar em "+Atividade"
E preencher os campos disponíveis
E clicar em "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Oportunidade | MensagemDeSucesso                        |
| aqs conta 6  | Atividade teste - AQS salva com sucesso! |



@Cenario12
@Automatizar
@Oportunidade
Esquema do Cenario: Concluir atividade da Oportunidade
E selecionar "Processos"
E selecionar <Oportunidade>
E esteja com <Atividade> 
Quando clicar em "Concluir"
Entao grava os dados
E apresenta <MensagemReotorno>

Exemplos:
| Oportunidade | Atividade | MensagemDeSucesso                          |
| aqs conta 6  | aqs conta | Atividade aqs conta concluída com sucesso! |



@Cenario13
@Automatizar
@Oportunidade
Esquema do Cenario: Excluir atividade da Oportunidade
E selecionar "Processos"
E selecionar <Oportunidade>
E esteja com <Atividade> 
Quando clicar em "Excluir"
E confirmar "Sim"
Entao exclui atividade 
E apresenta <MensagemDeSucesso>

Exemplos:
| Oportunidade | Atividade | MensagemDeSucesso                         |
| aqs conta 6  | aqs conta | Atividade aqs conta excluída com sucesso! |



@Cenario14
@Automatizar
@@Oportunidade
Esquema do Cenario: Cancelar atividade da Oportunidade
E selecionar "Processos"
E selecionar <Oportunidade>
E esteja com <Atividade> 
Quando clicar em "Cancelar"
E confirmar "Sim"
Entao grava os dados
E apresenta <MensagemAtividade>

Exemplos:
| Oportunidade | Atividade | MensagemDeSucesso                          |
| aqs conta 6  | aqs conta | Atividade aqs conta cancelada com sucesso! |



@Cenario15
@Manual
@@Oportunidade
Esquema do Cenario: Adicionar nota na Oportunidade
E selecionar "Processos"
E selecionar <Oportunidade> 
Quando clicar em "+ Nota"
E preencher o campo 
E clicar "Incluir"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Oportunidade | MensagemDeSucesso      |
| aqs conta 6  | Nota salva com sucesso |



@Cenario16
@Automatizar
@Oportunidade
Esquema do Cenario: Excluir nota da Oportunidade
E selecionar "Processos"
E selecionar <Oportunidade> 
E esteja na aba "Nota"
Quando clicar em "Excluir nota"
E confirmar "Sim"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Oportunidade | MensagemDeSucesso         |
| aqs conta    | Nota excluída com sucesso |



@Cenario17
@Manual
@Oportunidade
Esquema do Cenario: Visualizar origem 
E selecionar "Processos"
E selecionar "Oportunidade"
E selecionar <Oportunidade>
E esteja na aba "Detalhes"
Quando clicar "Visualizar Origem"
Entao abre tela do cadastro da origem

Exemplos:
| Oportunidade |
| aqs conta 6  |



@Cenario18
@Manual
@Oportunidade
Cenario: Visualizar segmento 
E selecionar "Processos"
E selecionar "Oportunidade"
E selecionar <Oportunidade>
E esteja na aba "Detalhes"
Quando clicar "Visualizar Segmento"
Entao abre tela do cadastro de segmento

Exemplos:
| Oportunidade |
| aqs conta 6  |



@Cenario19
@Automatizar
@Oportunidade
Esquema do Cenario: Oportunidade desqualificada 
E selecionar "Processos"
E selecionar "Oportunidade"
E selecionar <Oportunidade>
E esteja com status "Sem Proposta"
Quando clicar "Desqualificar"
E preencher os dados
E clicar "Salvar"
Entao grava desqualificação
E apresenta <MensagemDeSucesso>

Exemplos:
| Oportunidade | MensagemDeRetono                        |
| aqs conta 6  | Oportunidade desqualificada com sucesso |



@Cenario20
@Automatizar
@Oportunidade 
Esquema do Cenario: Oportunidade Perdida
E selecionar "Processos"
E selecionar "Oportunidade"
E selecionar <Oportunidade>
E esteja com status "Sem Proposta"
Quando clicar "Perdida"
E clicar "Sim"
Entao grava oportunidade como perdida
E apresenta <MensagemDeSucesso>

Exemplos:
| Oportunidade | MensagemDeSucesso                          |
| aqs conta 6  | Perda da oportunidade executado com sucess |



@Cenario21
@Automatizar
@Oportunidade 
Esquema do Cenario: Oportunidade Perdida
E selecionar "Processos"
E selecionar "Oportunidade"
E selecionar <Oportunidade>
E esteja com status "Perdida"
Quando clicar "Estornar Perda"
E clicar "Sim"
Entao estorna perda da oportunidade 

Exemplos:
| Oportunidade | 
| aqs conta 6  | 



@Cenario22
@Automatizar
@Oportunidade 
Esquema do Cenario: Informar duplicidade de oportunidade
E selecionar "Processos"
E selecionar "Oportunidade"
E selecionar <Oportunidade>
E esteja com status "Sem Proposta"
Quando clicar "Duplicado"
E clicar "Sim"
Entao grava oportunidade como duplicada
E apresenta <MensagemDeSucesso>

Exemplos:
| Oportunidade | MensagemDeSucesso                 |
| aqs conta 6  | Duplicidade informada com sucesso |



@Cenario23
@Automatizar
@Oportunidade
Esquema do Cenario: Gerar Proposta
E selecionar "Processos"
E selecionar "Oportunidade"
E selecionar <Oportunidade>
E esteja com status "Sem Proposta"
Quando clicar "Gerar Proposta"
E preencher os dados 
E clicar "Salvar"
Entao grava proposta
E apresenta <MensagemRetorno>

Exemplos:
| Oportunidade | MensagemRetorno             |
| aqs conta 6  | Proposta criada com sucesso |


 
@Cenario24
@Automatizar
@Oportunidade
Cenario: Pesquisar uma Oportunidade
E selecionar "Processos"
E selecionar "Oportunidade" 
Quando inserir pesquisa
E clicar na "Lupa"
Entao exibe dados pesquisados



@Cenario25
@Automatizar
@Oportunidade
Cenario: Atualizar listagem de Oportunidade 
E selecionar "Processos"
E selecionar "Oportunidade" 
Quando clicar "Limpar resultados"
Entao limpa listagem de Oportunidade 



@Cenario26
@Automatizar
@Oportunidade
Cenario: Filtrar Oportunidade
E selecionar "Processos"
E selecionar "Oportunidade" 
Quando clicar "Filtros"
E preencher os campos 
E clicar "Filtrar"
Entao exibe dados filtrados  



@Cenario27
@Automatizar
@Oportunidade
Cenario: Exportar para excel as Oportunidades filtradas
E selecionar "Processos"
E selecionar "Oportunidade" 
Quando clicar em "Exportação Excel"
E selecionar os campos 
E clicar "Exportar Excel"
Entao exporta as Oportunidades para excel 



@Cenario28
@Automatizar
@OportunidadeSincronizar
Esquema do Cenario: Atualizar e sincronizar dados com Sisloc e funcionário
E selecionar "Processos"
E selecionar "Oportunidade"
Quando clicar em "Atualizar/Sincronizar com Sisloc"
E inserir <CodigoPessoaSisloc>
Entao sincroniza a página com dados com Sisloc
E apresenta <MensagemDeSucesso>

Exemplos:
| CodigoPessoaSisloc | MensagemDeSucesso                                                                                                              |
| 5596               | Pessoa de código 5596 foi atualizada/sincronizada com sucesso!Ultima atualização desse registro no sisloc: 06/03/2024 14:32:29 |



@Cenario29
@Automatizar
@Oportunidade
Cenario: Resumo da Oportunidade
E selecionar "Processos"
E selecionar "Oportunidade" 
E selecionar <Oportunidade>
Quando clicar em "Resumo"
E selecionar <Aba>
Entao exibe os dados 

Exemplos:
| Oportunidade | Aba           |
| aqs conta 6  | s/Proposta    |
| aqs conta 6  | Abertas       |
| aqs conta 6  | Conqui        |
| aqs conta 6  | Prop.Perdidas |
| aqs conta 6  | Oport.Perdida |



@Cenario30
@Automatizar
@Oportunidade
Cenario: Visualizar auditoria da Oportunidade
E selecionar "Processos"
E selecionar "Oportunidade" 
Quando clicar em "Auditoria"
Entao apresenta a auditoria da Oportunidade



@Cenario31
@Manual
@Oportunidade
Esquema do Cenario: Adicionar nota na Oportunidade com parâmetro aba padrão 
E selecionar "Processos"
E selecionar "Oportunidade"
E esteja com parâmetro "Define a aba padrão do fluxo de trabalho da Conta" como "Nota"
E selecionar <Oportunidade> 
Quando clicar em "+ Nota"
E preencher o campo 
E clicar "Incluir"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Oportunidade | MensagemDeSucesso      |
| aqs conta 6  | Nota salva com sucesso |



@Cenario32
@Manual
@Oportunidade
Esquema do Cenario: Criar atividade com parâmetro aba padrão 
E selecionar "Processos"
E selecionar "Oportunidade"
E esteja com parâmetro "Define a aba padrão do fluxo de trabalho da Conta" como "Atividade"
E selecionar <Oportunidade>
Quando clicar em "+Atividade"
E preencher os campos disponíveis
E clicar em "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Oportunidade | MensagemDeSucesso                        |
| aqs conta 6  | Atividade teste - AQS salva com sucesso! |
