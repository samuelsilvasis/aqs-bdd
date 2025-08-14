#language: pt
#Conta
#ForcaDeVendasWeb


Funcionalidade: Cadastrar uma Conta no Força de Vendas que vira uma Pessoa no Sisloc.
  Como um usuário do Forca de Vendas Web 
  Eu quero gerenciar as contas para utilização no demais processos 
  Para ter o cadastro das contas disponíveis 


@Cenario1
@Automatizar
@Conta 
Esquema do Cenario: Criar conta 
Dado  esteja logado com Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário 
E selecionar "Processos"
E selecionar "Conta"
Quando clicar em "+Conta"
E preencher os campos disponíveis
E clicar em "Criar"
E preencher os campos disponíveis
E clicar "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>
E cria cadastro de <Pessoa> no Sisloc 
E sincroniza Fotos/Anexos do Força de vendas com cadastro no Sisloc 

Exemplos:
| MensagemDeSucesso        | Pessoa |
| Conta criada com sucesso | AQS 10 |



@Cenario2
@Automatizar
@Conta 
Esquema do Cenario: Copiar informações da consulta do CNPJ 
Dado  esteja logado com Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Conta"
E selecionar "+Conta"
Quando clicar "Buscar dados CNPJ"
E preencher <Cnpj>
E clicar "Consultar"
E clicar "Copiar informações"
Entao copia informações do cnpj para o cadastro

Exemplos:
| Cnpj               | 
| 06.135.538/0001-90 | 



@Cenario3
@Manual
@ContaEndereço
Esquema do Cenario: Adicionar endereços na Conta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário com acesso a pessoa 
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
E esteja na aba "Endereços"
E clicar "+ Endereço"
E preencher os dados 
Quando selecionar <Tipo>
E selecionar <PessoaTipo>
E selecionar <Ativo>
E preencher as propriedades 
E clicar "Salvar"
Entao grava endereço no Força de Vendas 
E apresenta <MensagemDeSucesso>
E grava endereço no cadastro de <Pessoa> no Sisloc 

Exemplos:
| Conta       | Tipo    | PessoaTipo | Ativo | MensagemDeSucesso          | Pessoa      |
| aqs conta 6 | Entrega | Física     | Sim   | Endereço salvo com sucesso | aqs conta 6 |



@Cenario4
@Manual
@ContaEndereço
Esquema do Cenario: Editar endereços na Conta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário com acesso a pessoa 
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
E esteja na aba "Endereços"
Quando clicar "Editar"
E selecionar <Tipo>
E selecionar <PessoaTipo>
E selecionar <Ativo>
E preencher os dados 
E clicar "Salvar"
Entao grava contato  
E apresenta <MensagemDeSucesso>
E grava endereço no cadastro de <Pessoa> no Sisloc 

Exemplos:
| Conta       | Tipo    | PessoaTipo | Ativo | MensagemDeSucesso          | Pessoa      |
| aqs conta 6 | Entrega | Física     | Não   | Endereço salvo com sucesso | aqs conta 6 |



@Cenario5
@Manual
@ContaEndereço
Esquema do Cenario: Abrir mapa do Endereço
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
E esteja na aba "Endereços"
Quando clicar "Mapa"
Entao abre mapa em outra aba do navegador 

Exemplos:
| Conta       |
| aqs conta 6 |



@Cenario6
@Manual
@ContaContatos
Esquema do Cenario: Adicionar Contatos na Conta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
E esteja na aba "Contato"
Quando clicar "+ Contato"
E clicar em Contato
E clicar "+ Novo Contato"
E preencher os dados 
E clicar "Salvar"
E clicar "Adicionar"
Entao grava contato  

Exemplos:
| Conta       |
| aqs conta 6 |



@Cenario7
@Manual
@ContaFotos
Esquema do Cenario: Adicionar foto na Conta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
E esteja na aba "Fotos"
Quando clicar "Carregar Imagem"
E selecionar imagem
E clicar "Sim"
Entao grava imagem 
E apresenta <MensagemDeSucesso>
E adiciona Foto no cadastro de <Pessoa> no Sisloc 

Exemplos:
| Conta  | MensagemDeSucesso             | Pessoa |
| AQS 10 | Imagem adicionada com sucesso | AQS 10 |



@Cenario8
@Manual
@ContaFotos
Esquema do Cenario: Remover imagem da Conta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
E esteja na aba "Fotos"
Quando clicar "Remover Imagem"
E selecionar imagem
E clicar "Sim"
Entao remove imagem 
E apresenta <MensagemDeSucesso>
E remove Foto no cadastro de <Pessoa> no Sisloc 

Exemplos:
| Conta  | MensagemDeSucesso           | Pessoa |
| AQS 10 | Imagem removida com sucesso | AQS 10 |



@Cenario09
@Automatizar
@ContaAnexos
Esquema do Cenario: Anexar arquivo na Conta  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
E esteja na aba "Anexos"
Quando clicar "Anexar Arquivos"
E clicar "Anexar Arquivos"
E clicar "Salvar"
Entao anexa arquivo
E apresenta <MensagemDeSucesso>
E Adiciona arquivo no cadastro de <Pessoa> no Sisloc 

Exemplos:
| Conta  | MensagemDeSucesso               | Pessoa |
| AQS 10 | Arquivo(S) salvo(s) com sucesso | AQS 10 |



@Cenario10
@Manual
@ContaAnexos
Esquema do Cenario: Editar arquivo da Conta  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
E esteja na aba "Anexos"
E esteja com anexo
Quando clicar "Seta"
E clicar "Editar"
E preencher os dados
E clicar "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>
E sincroniza arquivo no cadastro de <Pessoa> no Sisloc 

Exemplos:
| Conta  | MensagemDeSucesso                 | Pessoa |
| AQS 10 | Arquivo(S) editado(s) com sucesso | AQS 10 |



@Cenario11
@Automatizar
@ContaAnexos
Esquema do Cenario: Excluir arquivo da Conta  
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
E esteja na aba "Anexos"
E esteja com anexo
Quando clicar "Seta"
E clicar "Excluir"
E clicar "Sim"
Entao remove arquivo
E apresenta <MensagemDeSucesso>
E remove arquivo no cadastro de <Pessoa> no Sisloc 

Exemplos:
| Conta  | MensagemDeSucesso                 | Pessoa |
| AQS 10 | Arquivo(S) editado(s) com sucesso | AQS 10 |



@Cenario12
@Manual
@ContaAtividade
Esquema do Cenario: Criar atividade 
Dado que esteja logado ao Força de Vendas 
E esteja logado com usuário funcionário
E selecionar "Processos"
E selecionar <Conta>
Quando clicar em "+Atividade"
E preencher os campos disponíveis
E clicar em "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Conta       | MensagemDeSucesso                        |
| aqs conta 6 | Atividade teste - AQS salva com sucesso! |



@Cenario13
@Automatizar
@ContaAtividade
Esquema do Cenario: Concluir atividade da Conta
Dado que esteja logado ao Força de vendas 
E esteja logado com usuário funcionário
E selecionar "Processos"
E selecionar <Conta>
E esteja com <Atividade> 
Quando clicar em "Concluir"
Entao grava os dados
E apresenta <MensagemReotorno>

Exemplos:
| Conta       | Atividade | MensagemDeSucesso                          |
| aqs conta 6 | aqs conta | Atividade aqs conta concluída com sucesso! |



@Cenario14
@Automatizar
@ContaAtividade
Esquema do Cenario: Excluir atividade da Conta
Dado que esteja logado ao Força de Vendas 
E esteja logado com usuário funcionário
E selecionar "Processos"
E selecionar <Conta>
E esteja com <Atividade> 
Quando clicar em "Excluir"
E confirmar "Sim"
Entao exclui atividade 
E apresenta <MensagemDeSucesso>

Exemplos:
| Conta       | Atividade | MensagemDeSucesso                         |
| aqs conta 6 | aqs conta | Atividade aqs conta excluída com sucesso! |



@Cenario15
@Automatizar
@ContaAtividade
Esquema do Cenario: Cancelar atividade da Conta
Dado que esteja logado ao Força de Vendas 
E esteja logado com usuário funcionário
E selecionar "Processos"
E selecionar <Conta>
E esteja com <Atividade> 
Quando clicar em "Cancelar"
E confirmar "Sim"
Entao grava os dados
E apresenta <MensagemAtividade>

Exemplos:
| Conta       | Atividade | MensagemDeSucesso                          |
| aqs conta 6 | aqs conta | Atividade aqs conta cancelada com sucesso! |



@Cenario16
@Manual
@ContaNota
Esquema do Cenario: Adicionar nota na Conta
Dado que esteja logado Força de Vendas
E esteja com usuário funcionário
E selecionar "Processos"
E selecionar <Conta> 
Quando clicar em "+ Nota"
E preencher o campo 
E clicar "Incluir"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Conta       | MensagemDeSucesso      |
| aqs conta 6 | Nota salva com sucesso |



@Cenario17
@Automatizar
@Conta
Esquema do Cenario: Excluir nota da Conta
Dado que esteja logado ao Força de Vendas 
E esteja logado com usuário funcionário
E selecionar "Processos"
E selecionar <Conta> 
E esteja na aba "Nota"
Quando clicar em "Excluir nota"
E confirmar "Sim"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Conta     | MensagemDeSucesso         |
| aqs conta | Nota excluída com sucesso |



@Cenario18
@Manual
@Conta
Esquema do Cenario: Visualizar origem 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
E esteja na aba "Detalhes"
Quando clicar "Visualizar Origem"
Entao abre tela do cadastro da origem

Exemplos:
| Conta       |
| aqs conta 6 |



@Cenario19
@Manual
@Conta
Esquema do Cenario: Visualizar segmento 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
E esteja na aba "Detalhes"
Quando clicar "Visualizar Segmento"
Entao abre tela do cadastro de segmento

Exemplos:
| Conta       |
| aqs conta 6 |



@Cenario20
@Automatizar
@Conta
Cenario: Pesquisar uma Conta
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Conta" 
Quando inserir pesquisa
E clicar na "Lupa"
Entao exibe dados pesquisados



@Cenario21
@Automatizar
@Conta
Cenario: Atualizar listagem de Conta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Conta" 
Quando clicar "Limpar resultados"
Entao limpa listagem de Conta 



@Cenario22
@Automatizar
@Conta
Cenario: Filtrar Conta
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Conta" 
Quando clicar "Filtros"
E preencher os campos 
E clicar "Filtrar"
Entao exibe dados filtrados  



@Cenario23
@Automatizar
@Conta
Cenario: Exportar para excel as Prospecçãos filtradas
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Conta" 
Quando clicar em "Exportação Excel"
E selecionar os campos 
E clicar "Exportar Excel"
Entao exporta as Prospecçãos para excel 



@Cenario24
@Automatizar
@ContaSincronizar
Esquema do Cenario: Atualizar e sincronizar dados com Sisloc e funcionário
E que esteja logado com usuário funcionário
E selecionar "Processos"
E selecionar "Conta"
Quando clicar em "Atualizar/Sincronizar com Sisloc"
E inserir <CodigoPessoaSisloc>
Entao sincroniza a página com dados com Sisloc
E apresenta <MensagemDeSucesso>

Exemplos:
| CodigoPessoaSisloc | MensagemDeSucesso                                                                                                              |
| 5596               | Pessoa de código 5596 foi atualizada/sincronizada com sucesso!Ultima atualização desse registro no sisloc: 06/03/2024 14:32:29 |



@Cenario25
@Automatizar
@Conta
Cenario: Exibir resumo da conta
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Conta" 
E selecionar <Conta>
Quando clicar em "Resumo"
E selecionar <Aba>
Entao exibe os dados 

Exemplos:
| Conta       | Aba           |
| aqs conta 6 | s/Proposta    |
| aqs conta 6 | Abertas       |
| aqs conta 6 | Conqui        |
| aqs conta 6 | Prop.Perdidas |
| aqs conta 6 | Oport.Perdida |



@Cenario26
@Automatizar
@Conta
Esquema do Cenario: Criar Oportunidade
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Conta" 
E selecionar <Conta>
Quando clicar em "+ Oportunidade"
E preencher os dados 
E clicar "Salvar"
Entao criar Oportunidade

Exemplos:
| Conta       |
| aqs conta 6 |



@Cenario27
@Automatizar
@Conta
Esquema do Cenario: Criar Proposta
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Conta" 
E selecionar <Conta>
Quando clicar em "+ Proposta"
E preencher os dados 
E clicar "Salvar"
Entao criar Proposta

Exemplos:
| Conta       |
| aqs conta 6 |



@Cenario28
@Automatizar
@ContaContatos
Esquema do Cenario: Excluir Contato na Conta 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
E esteja na aba "Contato"
E tenha contatos adicionais 
Quando clicar "Excluir"
E clicar "Sim"
Entao exclui contato  
E apresenta <MensagemDeSucesso>

Exemplos:
| Conta        | MensagemDeSucesso            |
| aqs contatos | Contato excluído com sucesso |



@Cenario29
@Manual
@ContaFotos
Esquema do Cenario: Adicionar foto no cadastro de Pessoa no Sisloc e sincroniza com conta no Força de Vendas 
Dado acessar o sistema Sisloc com usuário com acesso a cadastros 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Cadastros"
E selecionar "Pessoa"
E pesquisar <Pessoa>
E selecionar registro 
Quando clicar "Arquivos"
E clicar "Incluir Arquivo"
E preencher os dados 
E clicar "Salvar"
Entao grava imagem 
E apresenta <MensagemDeSucesso>
E adiciona Foto no cadastro da <Conta> no Força de Vendas

Exemplos:
| Pessoa | MensagemDeSucesso             | Conta  |
| AQS 10 | Imagem adicionada com sucesso | AQS 10 |



@Cenario30
@Manual
@ContaFotos
Esquema do Cenario: Remover imagem do cadastro de pessoa do Sisloc e sincronizar com conta no Força de Vendas 
Dado acessar o sistema Sisloc com usuário com acesso a cadastros 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Cadastros"
E selecionar "Pessoa"
E pesquisar <Pessoa>
E selecionar registro 
Quando clicar "Arquivos"
E selecionar <Foto>
E clicar "Excluir"
E clicar "Sim"
Entao remove imagem 
E apresenta <MensagemDeSucesso>
E remove Foto no cadastro da <Conta> no Força de Vendas 

Exemplos:
| Pessoa | Foto  | MensagemDeSucesso           | Conta  |
| AQS 10 | teste | Imagem removida com sucesso | AQS 10 |



@Cenario31
@Automatizar
@ContaAnexos
Esquema do Cenario: Anexar arquivo no cadastro de pessoa do Sisloc e sincronizar com conta no Força de Vendas
Dado acessar o sistema Sisloc com usuário com acesso a cadastros 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Cadastros"
E selecionar "Pessoa"
E pesquisar <Pessoa>
E selecionar registro 
Quando clicar "Arquivos"
E clicar "Incluir Arquivos"
E selecionar arquivo
E clicar "Salvar"
Entao anexa arquivo
E apresenta <MensagemDeSucesso>
E Adiciona arquivo no cadastro da <Conta> no Força de Vendas 

Exemplos:
| Pessoa | MensagemDeSucesso           | Conta  |
| AQS 10 | Imagem removida com sucesso | AQS 10 |



@Cenario32
@Manual
@ContaAnexos
Esquema do Cenario: Editar arquivo no cadastro de pessoa do Sisloc e sincronizar com conta no Força de Vendas
Dado acessar o sistema Sisloc com usuário com acesso a cadastros 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Cadastros"
E selecionar "Pessoa"
E pesquisar <Pessoa>
E selecionar registro 
Quando clicar "Arquivos"
E selecionar <Anexo>
E preencher os dados
E clicar "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>
E sincroniza arquivo no cadastro da <Conta> no Força de Vendas 

Exemplos:
| Pessoa | Anexo | MensagemDeSucesso           | Conta  |
| AQS 10 | teste | Imagem removida com sucesso | AQS 10 |



@Cenario33
@Automatizar
@ContaAnexos
Esquema do Cenario: Excluir arquivo da Conta  
Dado acessar o sistema Sisloc com usuário com acesso a cadastros 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Cadastros"
E selecionar "Pessoa"
E pesquisar <Pessoa>
E selecionar registro 
Quando clicar "Arquivos"
E selecionar <Anexo>
E clicar "Excluir"
E clicar "Sim"
Entao remove arquivo
E apresenta <MensagemDeSucesso>
E remove arquivo no cadastro da <Conta> no Força de Vendas 

Exemplos:
| Pessoa | Anexo | MensagemDeSucesso           | Conta  |
| AQS 10 | teste | Imagem removida com sucesso | AQS 10 |



@Cenario34
@Manual
@ContaNota
Esquema do Cenario: Aba nota padrão na conta com parâmetro aba padrão 
Dado que esteja logado Força de Vendas
E esteja com usuário funcionário
E esteja com parâmetro "Define a aba padrão do fluxo de trabalho da Conta" como "Nota"
E selecionar "Processos"
E selecionar <Conta> 
Quando clicar em "+ Nota"
E preencher o campo 
E clicar "Incluir"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Conta       | MensagemDeSucesso      |
| aqs conta 6 | Nota salva com sucesso |



@Cenario35
@Manual
@ContaAtividade
Esquema do Cenario: Aba atividade  com parâmetro aba padrão 
Dado que esteja logado ao Força de Vendas 
E esteja logado com usuário funcionário
E esteja com parâmetro "Define a aba padrão do fluxo de trabalho da Conta" como "Atividade"
E selecionar "Processos"
E selecionar <Conta>
Quando clicar em "+Atividade"
E preencher os campos disponíveis
E clicar em "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Conta       | MensagemDeSucesso                        |
| aqs conta 6 | Atividade teste - AQS salva com sucesso! |



@Cenario36
@Manual
@ContaEndereço
Esquema do Cenario: Adicionar endereços na Conta com módulo caçamba ativo
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja com parâmetro caçamba habilitado no Sisloc 
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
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
| Conta       | CEP      | Estado | Cidade         | Bairro  | MensagemDeSucesso          |
| aqs conta 6 | 30140010 | MG     | Belo Horizonte | Savassi | Endereço salvo com sucesso |



@Cenario37
@Manual
@ContaEndereço
Esquema do Cenario: Editar endereços na Conta com módulo caçamba ativo 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja com parâmetro caçamba habilitado no Sisloc 
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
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
| Conta       | MensagemDeSucesso          |
| aqs conta 6 | Endereço salvo com sucesso |



@Cenario38
@Manual
@ContaEndereço
Esquema do Cenario: Excluir endereços na Conta com módulo caçamba ativo 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja com parâmetro caçamba habilitado no Sisloc 
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
E esteja na aba "Endereços"
E esteja com endereço cadastrado 
Quando clicar "Excluir" 
E clicar "Sim"
Entao exclui endereço 
E apresenta <MensagemDeSucesso>

Exemplos:
| Conta       | MensagemDeSucesso             |
| aqs conta 6 | Endereço excluído com sucesso |



@Cenario39
@Manual
@ContaEndereço
Esquema do Cenario: Copiar informações do cliente para endereço 
Dado que esteja logado no Força de Vendas Web com usuário funcionário 
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
E esteja na aba "Endereços"
E esteja com endereço padrão cadastrado 
Quando clicar "+ Endereço"
E clicar "Copiar informações do Cliente"
E clicar "Salvar"
Entao grava endereço de obra 
E apresenta <MensagemDeSucesso>

Exemplos:
| Conta       | MensagemDeSucesso          |
| aqs conta 6 | Endereço salvo com sucesso |



@Cenario40
@Manual
@ContaEndereço
Esquema do Cenario: Copiar informações do cliente para endereço sem endereço padrão 
Dado que esteja logado no Força de Vendas Web com usuário funcionário 
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
E esteja na aba "Endereços"
E não esteja com endereço padrão cadastrado 
Quando clicar "+ Endereço"
E clicar "Copiar informações do Cliente"
Entao apresenta <MensagemDeRetorno>

Exemplos:
| Conta       | MensagemDeRetorno            |
| aqs conta 6 | Não existe dados para copiar |



@Cenario41
@Manual
@ContaEndereço
Esquema do Cenario: Buscar endereço na Receita Federal 
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário com acesso a pessoa 
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
E esteja na seção "Propriedadades"
Quando clicar "Buscar Dados CNPJ"
E preencher <CNPJ>
E clicar "Consultar"
E clicar "Copiar Informações"
Entao grava endereço no Força de Vendas 

Exemplos:
| Conta       | Tipo   | 
| aqs conta 6 | 123456 | 



@Cenario42
@Manual
@ContaEndereço
Esquema do Cenario: Buscar endereço na Receita Federal quando CNPJ ja preenchido
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no Sisloc com usuário com acesso a pessoa 
E selecionar "Processos"
E selecionar "Conta"
E selecionar <Conta>
E conta possua <CNPJ> preenchido
E esteja na seção "Propriedadades"
Quando clicar "Buscar Dados CNPJ"
E clicar "Consultar"
E clicar "Copiar Informações"
Entao grava endereço no Força de Vendas 

Exemplos:
| Conta       | Tipo   | 
| aqs conta 6 | 123456 | 

