#language: pt
#OrdemDeManutencao
#ServicesMobile


Funcionalidade: Visualizar as OM criadas
  Como um usuário do Services Mobile 
  Eu quero visualizar todas as ordens de manutenções criadas
  Para avaliação e seleção de opções disponíveis


Dado esteja logado no Services Mobile


@Cenario1
@Manual
@OrdemDeManutencao
Esquema do Cenario: Visualizar a listagem de até cinco Ordens de Manutenções criadas
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar "Ordem De Manutenção"
Entao abre a tela de Ordem de Manutenção
E exibe as ordens de manutenções criadas

Exemplos:
| Empresa    | Almoxarifado         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA |



@Cenario2
@Manual
@OrdemDeManutencao
Esquema do Cenario: Visualizar a listagem de todas as Ordens de Manutenções criadas
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar "Ordem De Manutenção"
E clicar em "Ir para listagem"
Entao abre a tela de Ordem de Manutenção
E exibe as ordens de manutenções criadas

Exemplos:
| Empresa    | Almoxarifado         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA |



@Cenario3
@Manual
@OrdemDeManutencao
Esquema do Cenario: Pesquisar Ordem de manutenção criada na tela de Listagem
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar "Ordem De Manutenção"
E clicar em "Ir para listagem"
E inserir <Buscar>
E clicar em "Lupa"
Entao exibe a ordem de manutenção pesquisada

Exemplos:
| Empresa    | Almoxarifado         | Buscar                   |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Integral Engenharia Ltda |



@Cenario4
@Manual
@OrdemDeManutencao
Esquema do Cenario: Pesquisar Ordem de manutenção na tela de Listagem que não foi criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar "Ordem De Manutenção"
E clicar em "Ir para listagem"
E inserir <Buscar>
E clicar em "Lupa"
Entao apresenta <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | Buscar      | MensagemDeRetorno                                |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Sisloc Ltda | Nenhum resultado para os parâmetros pesquisados! |



@Cenario5
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Filtrar Ordem de manutenção criada na tela de Listagem
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar "Ordem De Manutenção"
E clicar em "Ir para listagem"
E clicar em "Filtro"
E selecionar <Status>
E inserir <InicioApos>
E inserir <FimAte>
E clicar em "Filtrar"
Entao exibe a ordem de manutenção pesquisada

Exemplos:
| Empresa    | Almoxarifado         | Status   | InicioApos | FimAte     |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Pendente | 01/10/2022 | 01/11/2022 |



@Cenario6
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Filtrar Ordem de manutenção criada na tela de Listagem de dado não encontrado
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar "Ordem De Manutenção"
E clicar em "Ir para listagem"
E clicar em "Filtro"
E selecionar <Status>
E inserir <InicioApos>
E inserir <FimAte>
E clicar em "Filtrar"
Entao apresenta <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | Status    | InicioApos | FimAte     | MensagemDeRetorno                                |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Concluída | 01/10/2022 | 01/11/2022 | Nenhum resultado para os parâmetros pesquisados! |



@Cenario7
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Fechar o Filtro de Ordem de manutenção na tela de Listagem
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar "Ordem De Manutenção"
E clicar em "Ir para listagem"
E clicar em "Filtro"
E selecionar <Status>
E inserir <InicioApos>
E inserir <FimAte>
E clicar em "Fechar"
Entao não exibe nenhum dado
E retorna para a tela de listagem

Exemplos:
| Empresa    | Almoxarifado         | Status   | InicioApos | FimAte     |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Entregue | 01/10/2022 | 01/11/2022 |



@Cenario8
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Criar Ordem de Manutenção pela tela de listagem
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar "Ordem De Manutenção"
E clicar em "Mais"
E clicar em "Criar OM"
Entao abre a tela de criação da Ordem de Manutenção

Exemplos:
| Empresa    | Almoxarifado         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA |



@Cenario9
@Manual
@OrdemDeManutencao
Esquema do Cenario: Ler QrCode da Ordem de Manutenção pela tela de listagem
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar "Ordem De Manutenção"
E clicar em "Mais"
E clicar em "Ler QrCode"
Entao abre a tela de leitura do QrCode

Exemplos:
| Empresa    | Almoxarifado         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA |



@Cenario10
@Manual
@OrdemDeManutencao
Esquema do Cenario: Ler Código de Barras da Ordem de Manutenção pela tela de listagem
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar "Ordem De Manutenção"
E clicar em "Mais"
E clicar em "Ler BarCode"
Entao abre a tela de leitura do Código de barras 

Exemplos:
| Empresa    | Almoxarifado         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA |



@Cenario11
@Manual
@OrdemDeManutencao
Esquema do Cenario: Abrir mapa da Ordem de Manutenção pela tela de listagem
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar "Ordem De Manutenção"
E clicar em "Mais"
E clicar em "Abrir Mapa"
Entao abre a tela de mapa das ordens de manutenções criadas

Exemplos:
| Empresa    | Almoxarifado         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA |



@Cenario12
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Fechar a tela de listagem das Ordens de Manutenções criadas
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar "Ordem De Manutenção"
E clicar em "Menu"
E clicar em "Inicio"
Entao fecha a tela de Ordem de Manutenção

Exemplos:
| Empresa    | Almoxarifado         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA |



@Cenario13
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Fechar a tela de listagem de todas as Ordens de Manutenções criadas
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar "Ordem De Manutenção"
E clicar em "Ir para listagem"
E clicar em "Menu"
E clicar em "Inicio"
Entao fecha a tela de Ordem de Manutenção

Exemplos:
| Empresa    | Almoxarifado         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA |



@Cenario14
@Manual
@CriarOM
Esquema do Cenario: Cadastrar Ordem de Manutenção do tipo Próprio/Sublocado
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
Quando selecionar "Criar OM"
E selecionar <ProprioDeTerceiro>
E selecionar <Patrimonio>
E preencher <PrevisaoDeExecucao>
E selecionar <Tipo>
E preencher <Descricao>
E preencher <Problema>
E preencher <Observacao>
E clicar em "Salvar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | ProprioDeTerceiro | Patrimonio | PrevisaoDeExecucao | Tipo       | Descricao             | Problema     | Observacao               | MensagemDeSucesso |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Próprio/Sublocado | 64049      | 04/05/2023 13:30   | Preventiva | Manutenção Preventiva | Sem problema | Prevenção de equipamento | Concluído         |



@Cenario15
@Manual
@CriarOM
Esquema do Cenario: Cadastrar Ordem de Manutenção do tipo De Terceiro
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
Quando selecionar "Criar OM"
E selecionar <ProprioDeTerceiro>
E selecionar <Equipamento>
E selecionar <Cliente>
E preencher <NumeroDeSerie>
E preencher <PrevisaoDeExecucao>
E selecionar <Tipo>
E preencher <Descricao>
E preencher <Problema>
E preencher <Observacao>
E clicar em "Salvar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | ProprioDeTerceiro | Equipamento        | Cliente                | NumeroDeSerie | PrevisaoDeExecucao | Tipo      | Descricao            | Problema                | Observacao              | MensagemDeSucesso |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | De terceiro       | Compactador Wacker | Construtora Cross Ltda | 123456        | 04/05/2023 13:30   | Corretiva | Manutenção Corretiva | Equipamento com defeito | Correção no equipamento | Concluído         |



@Cenario16
@Manual
@CriarOM
Esquema do Cenario: Cadastrar Ordem de Manutenção com Equipamento "Em Manutenção"
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
Quando selecionar "Criar OM"
E selecionar <ProprioDeTerceiro>
E selecionar <Patrimonio>
E selecionar <Almoxarifado2>
E preencher <PrevisaoDeExecucao>
E selecionar <Tipo>
E preencher <Descricao>
E preencher <Problema>
E preencher <Observacao>
E clicar em "Salvar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | ProprioDeTerceiro | Patrimonio | Almoxarifado2          | PrevisaoDeExecucao | Tipo       | Descricao             | Problema     | Observacao               | MensagemDeSucesso |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Próprio/Sublocado | 64049      | IMOBILIZADO MANUTENÇÃO | 04/05/2023 13:30   | Preventiva | Manutenção Preventiva | Sem problema | Prevenção de equipamento | Concluído         |



@Cenario17
@Automatizado
@CriarOM
Esquema do Cenario: Cadastrar Ordem de Manutenção como Próprio/Sublocado sem inserir dados
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
Quando selecionar "Criar OM"
E selecionar <ProprioDeTerceiro>
E selecionar <Tipo>
E clicar em "Salvar"
Entao apresenta a <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | ProprioDeTerceiro | Tipo                | MensagemDeRetorno              |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Próprio/Sublocado | Inspeção preventiva | Patrimônio deve ser informado! |



@Cenario18
@Automatizar
@CriarOM
Esquema do Cenario: Cadastrar Ordem de Manutenção como De terceiro sem inserir dados
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
Quando selecionar "Criar OM"
E selecionar <ProprioDeTerceiro>
E selecionar <Equipamento>
E selecionar <Tipo>
E clicar em "Salvar"
Entao apresenta a <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | ProprioDeTerceiro | Equipamento              | Tipo               | MensagemDeRetorno           |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | De terceiro       | Compactador Wacker BS52Y | Inspeção corretiva | Cliente deve ser informado! |



@Cenario19
@Manual
@CriarOM
Esquema do Cenario: Cadastrar Ordem de Manutenção com informações por voz
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
Quando selecionar "Criar OM"
E selecionar <ProprioDeTerceiro>
E selecionar <Patrimonio>
E preencher <PrevisaoDeExecucao>
E selecionar <Tipo>
E clicar em <VozDescricao>
E clicar em <VozProblema>
E clicar em <VozObservacao>
E clicar em "Salvar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | ProprioDeTerceiro | Patrimonio | PrevisaoDeExecucao | Tipo       | MensagemDeSucesso |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Próprio/Sublocado | 64049      | 04/05/2023 13:30   | Preventiva | Concluído         |



@Cenario20
@Automatizar
@CancelarCriacaoOM
Esquema do Cenario: Cancelar a criação da Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
Quando selecionar "Criar OM"
E clicar em "Voltar"
Entao não grava os dados

Exemplos:
| Empresa    | Almoxarifado         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA |



@Cenario21
@Manual
@CancelarInfoCriacaoOM
Esquema do Cenario: Cancelar informações na criação da Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
Quando selecionar "Criar OM"
E selecionar <ProprioDeTerceiro>
E selecionar <Patrimonio>
E selecionar <Almoxarifado2>
E preencher <PrevisaoDeExecucao>
E selecionar <Tipo>
E preencher <Descricao>
E clicar em "Cancelar"
E preencher <Problema>
E clicar em "Cancelar"
E preencher <Observacao>
E clicar em "Cancelar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | ProprioDeTerceiro | Patrimonio | PrevisaoDeExecucao | Tipo       | Descricao             | Problema     | Observacao               | MensagemDeSucesso |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Próprio/Sublocado | 64049      | 04/05/2023 13:30   | Preventiva | Manutenção Preventiva | Sem problema | Prevenção de equipamento | Concluído         |



@Cenario22
@Manual
@CriarOM
Esquema do Cenario: Cadastrar Ordem de Manutenção do tipo Próprio/Sublocado no modo offline
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar <Modo>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E selecionar <ProprioDeTerceiro>
E selecionar <Patrimonio>
E preencher <PrevisaoDeExecucao>
E selecionar <Tipo>
E preencher <Descricao>
E preencher <Problema>
E preencher <Observacao>
E clicar em "Salvar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | Modo    | ProprioDeTerceiro | Patrimonio | PrevisaoDeExecucao | Tipo       | Descricao             | Problema     | Observacao               | MensagemDeSucesso |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Offline | Próprio/Sublocado | 64049      | 04/05/2023 13:30   | Preventiva | Manutenção Preventiva | Sem problema | Prevenção de equipamento | Concluído         |



@Cenario23
@Manual
@LerBarCode
Esquema do Cenario: Ler código de barras de um patrimônio para abrir uma Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando clicar em "Mais"
E selecionar "Ler BarCode"
E realiza leitura do código de barras
Entao abre a tela de criação da Ordem de Manutenção

Exemplos:
| Empresa    | Almoxarifado         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA |



@Cenario24
@Manual
@LerBarCode
Esquema do Cenario: Ler código de barras de um patrimônio na tela de criação de uma Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E clicar em "Mais"
E selecionar "Criar OM"
Quando clicar "Ler BarCode"
E realiza leitura do código de barras
Entao preenche os dados do patrimônio na tela

Exemplos:
| Empresa    | Almoxarifado         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA |



@Cenario25
@Manual
@LerBarCode
Esquema do Cenario: Ler código de barras de um patrimônio não cadastrado
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E clicar em "Mais"
E selecionar "Criar OM"
Quando clicar "Ler BarCode"
E realiza leitura do código de barras
Entao apresenta a <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | MensagemDeRetorno                              |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Patrimônio do código de barras não localizado! |



@Cenario26
@Manual
@LerQrCode
Esquema do Cenario: Ler QrCode de um patrimônio para abrir uma Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando clicar em "Mais"
E selecionar "Ler QrCode"
E realiza leitura do QrCode
Entao abre a tela de criação da Ordem de Manutenção

Exemplos:
| Empresa    | Almoxarifado         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA |



@Cenario27
@Manual
@LerQrCode
Esquema do Cenario: Ler QrCode de um patrimônio na tela de criação de uma Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E clicar em "Mais"
E selecionar "Criar OM"
Quando clicar "Ler QrCode"
E realiza leitura do QrCode
Entao preenche os dados do patrimônio na tela

Exemplos:
| Empresa    | Almoxarifado         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA |



@Cenario28
@Manual
@LerQrCode
Esquema do Cenario: Ler QrCode de um patrimônio não cadastrado
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E clicar em "Mais"
E selecionar "Criar OM"
Quando clicar "Ler QrCode"
E realiza leitura do QrCode
Entao apresenta a <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | MensagemDeRetorno                    |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Patrimônio do QrCode não localizado! |



@Cenario29
@Manual
@AbrirMapa
Esquema do Cenario: Visualizar mapa da posição do equipamento da Ordem de Manutenção após registrar posição
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir "Registrar Posição do Equipamento"
E clicar em "voltar"
Quando selecionar "Mais"
E clicar em "Abrir Mapa"
Entao abri o mapa da posição
E visualiza a localização do equipamento

Exemplos:
| Empresa   | Almoxarifado         |
| MATRIZ BH | 1.10 - ESTOQUE VENDA |



@Cenario30
@Manual
@AbrirMapa
Esquema do Cenario: Visualizar mapa da posição do equipamento da Ordem de Manutenção não registrado posição
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
Quando selecionar "Mais"
E clicar em "Abrir Mapa"
Entao abri o mapa da posição
E não visualiza a localização do equipamento

Exemplos:
| Empresa | Almoxarifado         |
| VITÓRIA | 1.10 - ESTOQUE GERAL |



@Cenario31
@Manual
@CalendarioDePreventivasOM
Esquema do Cenario: Visualizar o calendário de preventivas na criação da Ordem de Manutenção do tipo Próprio/Sublocado
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
Quando clicar em "Mais"
E selecionar "Calendário de Preventivas"
Entao abre a tela de Calendário de Preventivas
E apresenta as informações do Programa de Manutenção Preventiva

Exemplos:
| Empresa    | Almoxarifado         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA |



@Cenario32
@Manual
@CalendarioDePreventivasOM
Esquema do Cenario: Visualizar o calendário de preventivas de uma Ordem de Manutenção criada do tipo Próprio/Sublocado
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando clicar em "Mais"
E selecionar "Calendário de Preventivas"
Entao abre a tela de Calendário de Preventivas
E apresenta as informações do Programa de Manutenção Preventiva

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao                          |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Betoneira Rental 400 Litros Trifásica 220V |



@Cenario33
@Manual
@CalendarioDePreventivasOM
Esquema do Cenario: Visualizar o calendário de preventivas de uma Ordem de Manutenção criada sem programa de manutenção definido para o equipamento
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando clicar em "Mais"
E selecionar "Calendário de Preventivas"
Entao apresenta a <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao                          | MensagemDeRetorno                                                 |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Betoneira Rental 400 Litros Trifásica 220V | Não existe programa de manutenção definido para este equipamento! |



@Cenario34
@Manual
@CalendarioDePreventivasOM
Esquema do Cenario: Visualizar o calendário de preventivas de uma Ordem de Manutenção criada sem unidade de medição no cadastro de produto
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando clicar em "Mais"
Entao não exibe a opção de "Calendário de Preventivas"

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao                          |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Betoneira Rental 400 Litros Trifásica 220V |



@Cenario35
@Manual
@CalendarioDePreventivasOM
Esquema do Cenario: Visualizar o calendário de preventivas na criação da Ordem de Manutenção do tipo Próprio/Sublocado no modo offline
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar <Modo>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E clicar em "Mais"
E selecionar "Calendário de Preventivas"
Entao abre a tela de Calendário de Preventivas
E apresenta as informações do Programa de Manutenção Preventiva

Exemplos:
| Empresa    | Modo    | Almoxarifado         |
| BHLOCADORA | Offline | 1.10 - ESTOQUE VENDA |



@Cenario36
@Manual
@BaixarModeloOM
Esquema do Cenario: Baixar modelo de relatório na criação da Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E clicar em "Mais"
Quando selecionar "Baixar Modelo"
E clicar em "Modelo"
E selecionar <OpcoesRelatorios>
E clicar em "Selecionar"
E clicar em "Baixar"
Entao baixa o modelo do relatório para visualização
E apresenta a opção de download

Exemplos:
| Empresa   | Almoxarifado         | OpcoesRelatorios |
| MATRIZ BH | 1.10 - ESTOQUE VENDA | Modelo E-mail    |



@Cenario37
@Manual
@BaixarModeloOM
Esquema do Cenario: Baixar modelo de relatório na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E clicar em "Mais"
Quando selecionar "Baixar Modelo"
E clicar em "Modelo"
E selecionar <OpcoesRelatorios>
E clicar em "Selecionar"
E clicar em "Baixar"
Entao baixa o modelo do relatório para visualização
E apresenta a opção de download

Exemplos:
| Empresa   | Almoxarifado         | OrdemDeManutencao | OpcoesRelatorios |
| MATRIZ BH | 1.10 - ESTOQUE VENDA | Bebedouro         | Modelo E-mail    |



@Cenario38
@Manual
@BaixarModeloOM
Esquema do Cenario: Baixar modelo de relatório na Ordem de Manutenção criada com controle de assinatura
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E clicar em "Mais"
Quando selecionar "Baixar Modelo"
E clicar em "Modelo"
E selecionar <OpcoesRelatorios>
E clicar em "Selecionar"
E clicar em "Controlar Assinatura do Documento"
E clicar em "Baixar"
Entao baixa o modelo do relatório para visualização
E apresenta a opção de download

Exemplos:
| Empresa   | Almoxarifado         | OrdemDeManutencao | OpcoesRelatorios |
| MATRIZ BH | 1.10 - ESTOQUE VENDA | Bebedouro         | Modelo E-mail    |



@Cenario39
@Manual
@BaixarModeloOM
Esquema do Cenario: Baixar modelo de relatório na Ordem de Manutenção sem relatório cadastrado
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E clicar em "Mais"
Quando selecionar "Baixar Modelo"
E clicar em "Modelo"
Entao não habilita a opção de "Selecionar"

Exemplos:
| Empresa   | Almoxarifado         | OrdemDeManutencao      |
| MATRIZ BH | 1.10 - ESTOQUE VENDA | Betoneira 120 Lts Mono |



@Cenario40
@Manual
@BaixarModeloOM
Esquema do Cenario: Fechar a baixa do modelo de relatório na Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E clicar em "Mais"
Quando selecionar "Baixar Modelo"
E clicar em "Fechar"
Entao fecha a tela de "Baixar modelo em PDF"

Exemplos:
| Empresa   | Almoxarifado         | OrdemDeManutencao |
| MATRIZ BH | 1.10 - ESTOQUE VENDA | Bebedouro         |



@Cenario41
@Manual
@BaixarModeloOM
Esquema do Cenario: Baixar modelo de relatório na criação da Ordem de Manutenção no modo offline
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar <Modo>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E clicar em "Mais"
E selecionar "Baixar Modelo"
E clicar em "Modelo"
E selecionar <OpcoesRelatorios>
E clicar em "Selecionar"
E clicar em "Baixar"
Entao baixa o modelo do relatório para visualização
E apresenta a opção de download

Exemplos:
| Empresa   | Almoxarifado         | Modo    | OpcoesRelatorios |
| MATRIZ BH | 1.10 - ESTOQUE VENDA | Offline | Modelo E-mail    |



@Cenario42
@Manual
@EnviarEmailOM
Esquema do Cenario: Enviar e-mail de relatório na criação da Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E clicar em "Mais"
Quando selecionar "Enviar E-mail"
E clicar em "Modelo"
E inserir <Modelo>
E clicar em "Selecionar"
E inserir <Email>
E inserir <CopiaEmail>
E inserir <Assunto>
E inserir <MensagemEmail>
E clicar em "Enviar"
Entao envia o email para os destinatários
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | Modelo     | Email                       | CopiaEmail                | Assunto            | MensagemEmail                                                                                | MensagemDeSucesso                            |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Modelo OM2 | renan.caetano@sisloc.com.br | omar.junior@sisloc.com.br | BHLOCADORA-OM-2128 | SEGUE ORDEM DE MANUTENÇÃO 2128, REFERENTE AO EQUIPAMENTO Bomba de Mangote CR 2" Weber / 727. | Modelo de OM enviada por e-mail com sucesso! |



@Cenario43
@Manual
@EnviarEmailOM
Esquema do Cenario: Enviar e-mail de relatório na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E clicar em "Mais"
Quando selecionar "Enviar E-mail"
E clicar em "Modelo"
E inserir <Modelo>
E clicar em "Selecionar"
E inserir <Email>
E inserir <Assunto>
E inserir <MensagemEmail>
E clicar em "Enviar"
Entao envia o email para os destinatários
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | Modelo     | Email                       | Assunto            | MensagemEmail                                                                                | MensagemDeSucesso                            |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX | Modelo OM2 | renan.caetano@sisloc.com.br | BHLOCADORA-OM-2128 | SEGUE ORDEM DE MANUTENÇÃO 2128, REFERENTE AO EQUIPAMENTO Bomba de Mangote CR 2" Weber / 727. | Modelo de OM enviada por e-mail com sucesso! |



@Cenario44
@Manual
@EnviarEmailOM
Esquema do Cenario: Enviar e-mail de relatório com controle de Assinatura na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E clicar em "Mais"
Quando selecionar "Enviar E-mail"
E clicar em "Modelo"
E inserir <Modelo>
E clicar em "Selecionar"
E inserir <Email>
E inserir <CopiaEmail>
E inserir <Assunto>
E inserir <MensagemEmail>
E selecionar "Controlar Assinatura do Documento"
E clicar em "Enviar"
Entao envia o email para os destinatários
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | Modelo     | Email                       | CopiaEmail                | Assunto            | MensagemEmail                                                                                | MensagemDeSucesso                            |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX | Modelo OM2 | renan.caetano@sisloc.com.br | omar.junior@sisloc.com.br | BHLOCADORA-OM-2128 | SEGUE ORDEM DE MANUTENÇÃO 2128, REFERENTE AO EQUIPAMENTO Bomba de Mangote CR 2" Weber / 727. | Modelo de OM enviada por e-mail com sucesso! |



@Cenario45
@Manual
@EnviarEmailOM
Esquema do Cenario: Enviar e-mail de relatório sem informar dados na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E clicar em "Mais"
Quando selecionar "Enviar E-mail"
E inserir <Assunto>
E inserir <MensagemEmail>
E clicar em "Enviar"
Entao não envia o email para os destinatários
E apresenta a <MensagemDeRetorno1>
E apresenta a <MensagemDeRetorno2>

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | Assunto            | MensagemEmail                                                                                | MensagemDeRetorno1  | MensagemDeRetorno2  |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX | BHLOCADORA-OM-2128 | SEGUE ORDEM DE MANUTENÇÃO 2128, REFERENTE AO EQUIPAMENTO Bomba de Mangote CR 2" Weber / 727. | Modelo obrigatório! | E-mail obrigatório! |                                  



@Cenario46
@Manual
@EnviarEmailOM
Esquema do Cenario: Cancelar o envio do e-mail de relatório na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E clicar em "Mais"
Quando selecionar "Enviar E-mail"
E clicar em "Modelo"
E inserir <Modelo>
E clicar em "Selecionar"
E inserir <Email>
E inserir <CopiaEmail>
E inserir <Assunto>
E inserir <MensagemEmail>
E selecionar "Controlar Assinatura do Documento"
E clicar em "Cancelar"
Entao não envia o email para os destinatários

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | Modelo     | Email                       | CopiaEmail                | Assunto            |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX | Modelo OM2 | renan.caetano@sisloc.com.br | omar.junior@sisloc.com.br | BHLOCADORA-OM-2128 |



@Cenario47
@Manual
@EnviarEmailOM
Esquema do Cenario: Falha ao enviar e-mail de relatório na criação da Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E clicar em "Mais"
Quando selecionar "Enviar E-mail"
E clicar em "Modelo"
E inserir <Modelo>
E clicar em "Selecionar"
E inserir <Email>
E inserir <Assunto>
E inserir <MensagemEmail>
E clicar em "Enviar"
Entao apresenta a <MensagemDeRetorno>
E não envia o email para os destinatários

Exemplos:
| Empresa    | Almoxarifado         | Modelo     | Email                       | Assunto            | MensagemEmail                                                                                | MensagemDeRetorno                                      |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Modelo OM2 | renan.caetano@sisloc.com.br | BHLOCADORA-OM-2128 | SEGUE ORDEM DE MANUTENÇÃO 2128, REFERENTE AO EQUIPAMENTO Bomba de Mangote CR 2" Weber / 727. | Atenção: E-mail não enviado. Falha ao enviar o e-mail! |



@Cenario48
@Manual
@EnviarEmailOM
Esquema do Cenario: Enviar e-mail de relatório na criação da Ordem de Manutenção com e-mail destinatário inválido
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E clicar em "Mais"
Quando selecionar "Enviar E-mail"
E clicar em "Modelo"
E inserir <Modelo>
E clicar em "Selecionar"
E inserir <Email>
E inserir <Assunto>
E inserir <MensagemEmail>
E clicar em "Enviar"
Entao apresenta a <MensagemDeRetorno>
E não envia o email para os destinatários

Exemplos:
| Empresa    | Almoxarifado         | Modelo     | Email                       | Assunto            | MensagemEmail                                                                                | MensagemDeRetorno                  |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Modelo OM2 | renan.caetano.sisloc.com.br | BHLOCADORA-OM-2128 | SEGUE ORDEM DE MANUTENÇÃO 2128, REFERENTE AO EQUIPAMENTO Bomba de Mangote CR 2" Weber / 727. | O e-mail do destinatário inválido! |



@Cenario49
@Manual
@EnviarEmailOM
Esquema do Cenario: Enviar e-mail de relatório na criação da Ordem de Manutenção no modo offline
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar <Modo>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E clicar em "Mais"
E selecionar "Enviar E-mail"
E clicar em "Modelo"
E inserir <Modelo>
E clicar em "Selecionar"
E inserir <Email>
E inserir <CopiaEmail>
E inserir <Assunto>
E inserir <MensagemEmail>
E clicar em "Enviar"
Entao envia o email para os destinatários
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | Modo    | Modelo     | Email                       | CopiaEmail                | Assunto            | MensagemEmail                                                                                | MensagemDeSucesso                            |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Offline | Modelo OM2 | renan.caetano@sisloc.com.br | omar.junior@sisloc.com.br | BHLOCADORA-OM-2128 | SEGUE ORDEM DE MANUTENÇÃO 2128, REFERENTE AO EQUIPAMENTO Bomba de Mangote CR 2" Weber / 727. | Modelo de OM enviada por e-mail com sucesso! |



@Cenario50
@Manual
@InformarPendenciaOM
Esquema do Cenario: Adicionar pendência na criação da Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E clicar em "Mais"
Quando selecionar "Informar Pendência"
E clicar em "Situação Execução"
E inserir <SituacaoExecucao>
E inserir <DataPrevistaSaida>
E clicar em "Gerar Pendência"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | SituacaoExecucao | DataPrevistaSaida | MensagemDeSucesso |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Reparo           | 10/05/2023        | Pendência gerada! |



@Cenario51
@Manual
@InformarPendenciaOM
Esquema do Cenario: Adicionar pendência na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E clicar em "Mais"
Quando selecionar "Informar Pendência"
E clicar em "Situação Execução"
E inserir <SituacaoExecucao>
E inserir <DataPrevistaSaida>
E clicar em "Gerar Pendência"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | SituacaoExecucao | DataPrevistaSaida | MensagemDeSucesso |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX | Reparo           | 10/05/2023        | Pendência gerada! |



@Cenario52
@Automatizar
@InformarPendenciaOM
Esquema do Cenario: Cancelar a adição da pendência na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E clicar em "Mais"
Quando selecionar "Informar Pendência"
E clicar em "Situação Execução"
E inserir <SituacaoExecucao>
E inserir <DataPrevistaSaida>
E clicar em "Tela OM"
Entao não grava os dados

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | SituacaoExecucao | DataPrevistaSaida |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX | Reparo           | 10/05/2023        |



@Cenario53
@Manual
@FinalizarPendenciaOM
Esquema do Cenario: Finalizar a pendência na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E clicar em "Mais"
Quando selecionar "Informar Pendência"
E clicar em "Situação Execução"
E clicar em "Finalizar Pendência"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | MensagemDeSucesso     |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX | Pendência finalizada! |



@Cenario54
@Automatizar
@FinalizarPendenciaOM
Esquema do Cenario: Cancelar finalização da pendência na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E clicar em "Mais"
Quando selecionar "Informar Pendência"
E clicar em "Situação Execução"
E clicar em "Finalizar Pendência"
E clicar em "Tela OM"
Entao não grava os dados

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX |



@Cenario55
@Manual
@InformarPendenciaOM
Esquema do Cenario: Adicionar pendência na criação da Ordem de Manutenção no modo offline
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar <Modo>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E clicar em "Mais"
E selecionar "Informar Pendência"
E clicar em "Situação Execução"
E inserir <SituacaoExecucao>
E inserir <DataPrevistaSaida>
E clicar em "Gerar Pendência"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | Modo    | SituacaoExecucao | DataPrevistaSaida | MensagemDeSucesso |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Offline | Reparo           | 10/05/2023        | Pendência gerada! |



@Cenario56
@Manual
@AdicionarPecaOM
Esquema do Cenario: Adicionar peça na criação da Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
Quando selecionar a aba "Peças"
E selecionar "Adicionar Peça"
E inserir <Buscar>
E clicar na peça escolhida
E selecionar <Defeito>
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | Buscar                | Defeito | MensagemDeSucesso                  |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | 6205 - Rolamento 6205 | Mau uso | 6205 - Rolamento 6205 adicionados! |



@Cenario57
@Manual
@AdicionarPecaOM
Esquema do Cenario: Adicionar peça na criação da Ordem de Manutenção sem peça cadastrada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
Quando selecionar a aba "Peças"
E selecionar "Adicionar Peça"
Entao apresenta a <MensagemDeRetorno>

Exemplos:
| Empresa  | Almoxarifado        | MensagemDeRetorno                                |
| IPATINGA | 422 Joãozinho Almox | Nenhum resultado para os parâmetros pesquisados! |



@Cenario58
@Manual
@AdicionarPecaOM
Esquema do Cenario: Adicionar peça na criação da Ordem de Manutenção sem confirmação
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
Quando selecionar a aba "Peças"
E selecionar "Adicionar Peça"
E inserir <Buscar>
E clicar na peça escolhida
E selecionar <Defeito>
E clicar em "Cancelar"
E clicar na tela da OM cadastrada
Entao não grava os dados

Exemplos:
| Empresa    | Almoxarifado         | Buscar                | Defeito |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | 6205 - Rolamento 6205 | Mau uso |



@Cenario59
@Manual
@AdicionarPecaOM
Esquema do Cenario: Adicionar peça na criação de uma OM
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Peças"
E selecionar "Adicionar Peça"
E inserir <Buscar>
E clicar na peça escolhida
E selecionar <Defeito>
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao     | Buscar                | Defeito | MensagemDeSucesso                  |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Mangote Vibrador 63mm | 6205 - Rolamento 6205 | Mau uso | 6205 - Rolamento 6205 adicionados! |



@Cenario60
@Manual
@RequisitarPecaOM
Esquema do Cenario: Requisitar peça de uma OM
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Peças"
E clicar em <Peca>
E selecionar "Requisitar"
E inserir <Quantidade>
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa | Almoxarifado          | OrdemDeManutencao              | Peca                              | Quantidade | MensagemDeRetorno                  |
| MATRIZ  | 1.10 - ESTOQUE VENDAs | Motor Vibrador Honda GX-160 QX | 98079-5585C - Vela Ignição GX-440 | 1          | 1 Vela Ignição GX-440 requisitada! |



@Cenario61
@Manual
@DevolverPecaOM
Esquema do Cenario: Devolver peça requisitada de uma OM 
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Peças"
E clicar em <Peca>
E selecionar "Devolver"
E inserir <Quantidade>
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeRetorno>

Exemplos:
| Empresa | Almoxarifado          | OrdemDeManutencao              | Peca                              | Quantidade | MensagemDeRetorno                 |
| MATRIZ  | 1.10 - ESTOQUE VENDAs | Motor Vibrador Honda GX-160 QX | 98079-5585C - Vela Ignição GX-440 | 1          | 1 Vela Ignição GX-440 devolvivda! |



@Cenario62
@Manual
@CancelarRequisicaoPecaOM
Esquema do Cenario: Cancelar requisição de peça de uma OM
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Peças"
E clicar em <Peca>
E selecionar "Requisitar"
E inserir <Quantidade>
E clicar em "Confirmar"
Entao não grava os dados

Exemplos:
| Empresa | Almoxarifado          | OrdemDeManutencao              | Peca                              | Quantidade |
| MATRIZ  | 1.10 - ESTOQUE VENDAs | Motor Vibrador Honda GX-160 QX | 98079-5585C - Vela Ignição GX-440 | 1          |



@Cenario63
@Manual
@CancelarDevolucaoPecaOM
Esquema do Cenario: Cancelar devolução de peça requisitada de uma OM 
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Peças"
E clicar em <Peca>
E selecionar "Devolver"
E inserir <Quantidade>
E clicar em "Cancelar"
Entao não grava os dados

Exemplos:
| Empresa | Almoxarifado          | OrdemDeManutencao              | Peca                              | Quantidade |
| MATRIZ  | 1.10 - ESTOQUE VENDAs | Motor Vibrador Honda GX-160 QX | 98079-5585C - Vela Ignição GX-440 | 1          |



@Cenario64
@Manual
@AdicionarPecaOM
Esquema do Cenario: Adicionar peça na criação da Ordem de Manutenção no modo offline
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar <Modo>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E selecionar a aba "Peças"
E selecionar "Adicionar Peça"
E inserir <Buscar>
E clicar na peça escolhida
E selecionar <Defeito>
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | Modo    | Buscar                | Defeito | MensagemDeSucesso                  |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Offline | 6205 - Rolamento 6205 | Mau uso | 6205 - Rolamento 6205 adicionados! |



@Cenario65
@Manual
@RegistrarPosicaoDoEquipOM
Esquema do Cenario: Registrar posição do equipamento na criação da Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E clicar em "Mais"
Quando selecionar "Registrar Posição do Equipamento"
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | MensagemDeSucesso                                    |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | A posição do equipamento foi registrada com sucesso! |



@Cenario66
@Automatizar
@RegistrarPosicaoDoEquipOM
Esquema do Cenario: Adicionar pendência na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E clicar em "Mais"
Quando selecionar "Informar Pendência"
E preencher os dados 
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | MensagemDeSucesso                |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX | Pendência adicionada com sucesso |



@Cenario67
@Automatizar
@RegistrarPosicaoDoEquipOM
Esquema do Cenario: Cancelar a adição da pendência na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E clicar em "Mais"
Quando selecionar "Informar Pendência"
E clicar em "Fechar"
Entao não grava os dados

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX |



@Cenario68
@Manual
@RegistrarPosicaoDoEquipOM
Esquema do Cenario: Registrar posição do equipamento na criação da Ordem de Manutenção no modo offline
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar <Modo>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E clicar em "Mais"
E selecionar "Registrar Posição do Equipamento"
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | Modo    | MensagemDeSucesso                                    |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Offline | A posição do equipamento foi registrada com sucesso! |



@Cenario69
@Manual
@AdicionarServicoOM
Esquema do Cenario: Adicionar serviço na criação da Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
Quando selecionar a aba "Serviços"
E selecionar "Adicionar Serviço"
E inserir <Buscar>
E clicar na peça escolhida
E inserir <InformarQuantidade>
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | Buscar                            | InformarQuantidade | MensagemDeSucesso                                   |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | SERVIÇO DE MONTAGEM E DESMONTAGEM | 1                  | Serviço SERVIÇO DE MONTAGEM E DESMONTAGEM inserido! |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | RETIFICA CABEÇOTE                 | 2                  | Serviço RETIFICA CABEÇOTE inserido!                 |



@Cenario70
@Manual
@AdicionarServicoOM
Esquema do Cenario: Adicionar serviço na criação da Ordem de Manutenção informando a quantidade 0
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
Quando selecionar a aba "Serviços"
E selecionar "Adicionar Serviço"
E inserir <Buscar>
E clicar na peça escolhida
E inserir <InformarQuantidade>
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | Buscar                            | InformarQuantidade | MensagemDeRetorno                   |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | SERVIÇO DE MONTAGEM E DESMONTAGEM | 0                  | Coloque uma quantidade maior que 0! |



@Cenario71
@Manual
@AdicionarServicoOM
Esquema do Cenario: Adicionar serviço na criação da Ordem de Manutenção sem inserir dados
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
Quando selecionar a aba "Serviços"
E selecionar "Adicionar Serviço"
E clicar na tela da OM cadastrada
Entao não grava os dados

Exemplos:
| Empresa    | Almoxarifado         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | 



@Cenario72
@Manual
@AdicionarServicoOM
Esquema do Cenario: Adicionar serviço na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Serviços"
E selecionar "Adicionar Serviço"
E inserir <Buscar>
E clicar na peça escolhida
E inserir <InformarQuantidade>
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | Buscar                            | InformarQuantidade | MensagemDeSucesso                                   |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX | SERVIÇO DE MONTAGEM E DESMONTAGEM | 1                  | Serviço SERVIÇO DE MONTAGEM E DESMONTAGEM inserido! |



@Cenario73
@Manual
@ExecutarServicoOM
Esquema do Cenario: Executar serviço criado na Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Serviços"
E selecionar <Servico>
E clicar em "Executar"
Entao executa o serviço criado

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | Servico                            |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX | SERVIÇO DE MONTAGEM E DESMONTAGEM  |



@Cenario74
@Manual
@PausarServicoOM
Esquema do Cenario: Pausar serviço em execução na Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Serviços"
E selecionar <Servico>
E clicar em "Pausar"
Entao pausa o serviço criado

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | Servico                            |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX | SERVIÇO DE MONTAGEM E DESMONTAGEM  |



@Cenario75
@Manual
@PararServicoOM
Esquema do Cenario: Parar serviço em execução na Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Serviços"
E selecionar <Servico>
E clicar em "Stop"
E inserir <Quantidade>
E inserir <Horas>
Entao para o serviço criado

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | Servico                           | Quantidade | Horas |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX | SERVIÇO DE MONTAGEM E DESMONTAGEM | 1          | 03:42 |



@Cenario76
@Manual
@ApontarServicoOM
Esquema do Cenario: Apontar serviço na Ordem de Manutenção com horas trabalhadas "Intervalo por Técnico"
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Serviços"
E selecionar <Servico>
E clicar em "Apontar"
E inserir <Quantidade>
E clicar em "+"
E inserir <DataInicio>
E inserir <DataTermino>
E clicar em "Confirmar"
Entao aponta o serviço criado
E grava os dados

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | Servico                           | Quantidade | DataInicio       | DataTermino      |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX | SERVIÇO DE MONTAGEM E DESMONTAGEM | 2          | 16/05/2023,10:59 | 16/05/2023,16:35 |



@Cenario77
@Manual
@ApontarServicoOM
Esquema do Cenario: Apontar serviço na Ordem de Manutenção com horas trabalhadas "Horas por OM"
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Serviços"
E selecionar <Servico>
E clicar em "Apontar"
E inserir <Quantidade>
E clicar em "+"
E inserir <Horas>
E clicar em "Confirmar"
Entao aponta o serviço criado
E grava os dados

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | Servico                           | Quantidade | Horas |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX | SERVIÇO DE MONTAGEM E DESMONTAGEM | 2          | 00:00 |



@Cenario78
@Manual
@ApontarServicoOM
Esquema do Cenario: Apontar serviço na Ordem de Manutenção com horas trabalhadas "Horas por Técnico"
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Serviços"
E selecionar <Servico>
E clicar em "Apontar"
E inserir <Quantidade>
E clicar em "+"
E inserir <Horas>
E clicar em "Confirmar"
Entao aponta o serviço criado
E grava os dados

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | Servico                           | Quantidade | Horas |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX | SERVIÇO DE MONTAGEM E DESMONTAGEM | 2          | 00:00 |



@Cenario79
@Manual
@ExcluirServicoOM
Esquema do Cenario: Excluir serviço na Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Serviços"
E selecionar <Servico>
E clicar em "Apontar"
E clicar em "Excluir Serviço"
E clicar em "Confirmar"
Entao exclui o serviço criado
E apresenta a <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | Servico                           | MensagemDeRetorno                                   |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX | SERVIÇO DE MONTAGEM E DESMONTAGEM | Serviço SERVIÇO DE MONTAGEM E DESMONTAGEM excluído! |



@Cenario80
@Manual
@CancelarApontarServicoOM
Esquema do Cenario: Cancelar apontamento de serviço na Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Serviços"
E selecionar <Servico>
E clicar em "Apontar"
E clicar em "Cancelar"
Entao cancela o apontamento de serviço criado

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | Servico                           |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Motor Vibrador Honda GX-160 QX | SERVIÇO DE MONTAGEM E DESMONTAGEM |



@Cenario81
@Manual
@AdicionarServicoOM
Esquema do Cenario: Adicionar serviço na criação da Ordem de Manutenção no modo offline
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar <Modo>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E selecionar a aba "Serviços"
E selecionar "Adicionar Serviço"
E inserir <Buscar>
E clicar na peça escolhida
E inserir <InformarQuantidade>
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | Modo    | Buscar                            | InformarQuantidade | MensagemDeSucesso                                   |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Offline | SERVIÇO DE MONTAGEM E DESMONTAGEM | 1                  | Serviço SERVIÇO DE MONTAGEM E DESMONTAGEM inserido! |



@Cenario82
@Manual
@AdicionarInfoOM
Esquema do Cenario: Adicionar informações na criação da Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
Quando selecionar a aba "Info"
E inserir <Descricao>
E inserir <Problema>
E inserir <Observacao>
Entao grava os dados

Exemplos:
| Empresa    | Almoxarifado         | Descricao             | Problema                | Observacao                                                   |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Equipamento retornado | Equipamento com defeito | Voltará para Obra, equipamento será testado em nossa oficina |



@Cenario83
@Manual
@AdicionarInfoOM
Esquema do Cenario: Adicionar informações na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Info"
E inserir <Descricao>
E inserir <Problema>
E inserir <Observacao>
Entao grava os dados

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao     | Descricao             | Problema                | Observacao                                                   |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Mangote Vibrador 63mm | Equipamento retornado | Equipamento com defeito | Voltará para Obra, equipamento será testado em nossa oficina |



@Cenario84
@Manual
@AdicionarInfoOM
Esquema do Cenario: Adicionar informações por voz na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Info"
E inserir <Descricao>
E inserir <Problema>
E inserir <Observacao>
Entao grava os dados

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao     | Descricao             | Problema                | Observacao                                                   |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Mangote Vibrador 63mm | Equipamento retornado | Equipamento com defeito | Voltará para Obra, equipamento será testado em nossa oficina |



@Cenario85
@Automatizar
@CancelarInfoOM
Esquema do Cenario: Cancelar informações inseridas na Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
Quando selecionar a aba "Info"
E clicar em "Cancelar" no campo "Descrição"
E clicar em "Confirmar"
E clicar em "Cancelar" no campo "Problema"
E clicar em "Confirmar"
E clicar em "Cancelar" no campo "Observação"
E clicar em "Confirmar"
Entao grava os dados

Exemplos:
| Empresa    | Almoxarifado         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA |



@Cenario86
@Automatizar
@CancelarInfoOM
Esquema do Cenario: Cancelar exclusão de informações inseridas na Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
Quando selecionar a aba "Info"
E clicar em "Cancelar" no campo "Descrição"
E clicar em "Cancelar"
E clicar em "Cancelar" no campo "Problema"
E clicar em "Cancelar"
E clicar em "Cancelar" no campo "Observação"
E clicar em "Cancelar"
Entao cancela a exclusão dos dados

Exemplos:
| Empresa | Almoxarifado         |
| Matriz  | 1.10 - ESTOQUE VENDA |



@Cenario87
@Manual
@AdicionarInfoOM
Esquema do Cenario: Adicionar informações na criação da Ordem de Manutenção no modo offline
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar <Modo>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E selecionar a aba "Info"
E inserir <Descricao>
E inserir <Problema>
E inserir <Observacao>
Entao grava os dados

Exemplos:
| Empresa    | Almoxarifado         | Modo    | Descricao             | Problema                | Observacao                                                   |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Offline | Equipamento retornado | Equipamento com defeito | Voltará para Obra, equipamento será testado em nossa oficina |



@Cenario88
@Manual
@AdicionarFotoOM
Esquema do Cenario: Adicionar foto na criação da Ordem de Manutenção
E esteja logado com usuário com acesso a manutenção no Sisloc
E que esteja logado com usuário funcionário no Services Mobile
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
Quando selecionar a aba "Fotos"
E clicar em "Foto"
E clicar em "Capture"
Entao grava os dados
E mostra a imagem na aba "Fotos"
E grava foto no processo "Arquivos" dentro <OM> no Sisloc 

Exemplos:
| Empresa    | Almoxarifado         | OM    |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | 18122 |



@Cenario89
@Manual
@AdicionarImagemOM
Esquema do Cenario: Adicionar imagem na criação da Ordem de Manutenção
E esteja logado com usuário com acesso a manutenção no Sisloc
E que esteja logado com usuário funcionário no Services Mobile
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
Quando selecionar a aba "Fotos"
E clicar em "Imagem"
E seleciona uma imagem
E clicar em "Abrir"
Entao grava os dados
E mostra a imagem na aba "Fotos"
E grava foto no processo "Arquivos" dentro <OM> no Sisloc 

Exemplos:
| Empresa    | Almoxarifado         | OM    | 
| BHLOCADORA | 1.10 - ESTOQUE VENDA | 18122 |



@Cenario90
@Manual
@AdicionarFotoOM
Esquema do Cenario: Adicionar foto na Ordem de Manutenção criada
E esteja logado com usuário com acesso a manutenção no Sisloc
E que esteja logado com usuário funcionário no Services Mobile
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Fotos"
E clicar em "Foto"
E clicar em "Capture"
Entao grava os dados
E mostra a imagem na aba "Fotos"
E grava foto no processo "Arquivos" dentro <OM> no Sisloc 

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao     | OM    | 
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Mangote Vibrador 63mm | 18122 |



@Cenario91
@Manual
@AdicionarImagemOM
Esquema do Cenario: Adicionar imagem na Ordem de Manutenção criada
E esteja logado com usuário com acesso a manutenção no Sisloc
E que esteja logado com usuário funcionário no Services Mobile
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Fotos"
E clicar em "Imagem"
E seleciona uma imagem
E clicar em "Abrir"
Entao grava os dados
E mostra a imagem na aba "Fotos"
E grava foto no processo "Arquivos" dentro <OM> no Sisloc 

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao     | OM    |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Mangote Vibrador 63mm | 18122 |



@Cenario92
@Automatizar
@CancelarInsercaoFotoOM
Esquema do Cenario: Cancelar a inserção da foto na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Fotos"
E clicar em "Foto"
E clicar em "Cancelar"
Entao não grava os dados

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao     |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Mangote Vibrador 63mm |



@Cenario93
@Manual
@ExcluirFotoImagemOM
Esquema do Cenario: Excluir foto/imagem na Ordem de Manutenção criada
E esteja logado com usuário com acesso a manutenção no Sisloc
E que esteja logado com usuário funcionário no Services Mobile
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Fotos"
E selecionar a foto/imagem 
E clicar em "Excluir"
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>
E exclui foto da <OM> no Sisloc

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao     | MensagemDeSucesso          | OM    |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Mangote Vibrador 63mm | Foto deletada com sucesso! | 18122 |



@Cenario94
@Automatizar
@CancelarExclusaoFotoImagemOM
Esquema do Cenario: Cancelar a exclusão da foto/imagem na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Fotos"
E selecionar a foto/imagem 
E clicar em "Excluir"
E clicar em "Cancelar"
Entao não grava os dados
E retornar para a tela anterior

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao     |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Mangote Vibrador 63mm |



@Cenario95
@Manual
@DescricaoFotoImagemOM
Esquema do Cenario: Inserir descrição na foto/imagem na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Fotos"
E selecionar a imagem 
E clicar em "Descrição"
E inserir <Descricao>
E clicar em "Salvar"
Entao grava os dados

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao     | Descricao                         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Mangote Vibrador 63mm | Imagem de equipamento com defeito |



@Cenario96
@Manual
@DescricaoFotoImagemOM
Esquema do Cenario: Inserir por voz a descrição na foto/imagem na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Fotos"
E selecionar a imagem 
E clicar em "Descrição"
E clicar em "Voz"
E clicar em "Salvar"
Entao grava os dados

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao     |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Mangote Vibrador 63mm |



@Cenario97
@Automatizar
@CancelarDescricaoFotoImagemOM
Esquema do Cenario: Cancelar a descrição na foto/imagem na Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar a aba "Fotos"
E selecionar a imagem 
E clicar em "Descrição"
E clicar em "Cancelar"
E clicar em "Salvar"
Entao grava os dados

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao     |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Mangote Vibrador 63mm |



@Cenario98
@Manual
@AdicionarFotoOM
Esquema do Cenario: Adicionar foto na criação da Ordem de Manutenção no modo offline
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar <Modo>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E selecionar a aba "Fotos"
E clicar em "Foto"
E clicar em "Capture"
Entao grava os dados
E mostra a imagem na aba "Fotos"

Exemplos:
| Empresa    | Almoxarifado         | Modo    |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Offline |



@Cenario99
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Concluir execução da Ordem de Manutenção informando Horas máquina parada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
Quando selecionar "Concluir Execução"
E inserir <Horas>
E inserir <Minutos>
E inserir <Segundos>
E inserir <MedidorAtual>
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | Horas | Minutos | Segundos | MedidorAtual | MensagemDeSucesso |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | 07    | 43      | 59       | 7,43         | Concluído!        |



@Cenario100
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Concluir execução da Ordem de Manutenção criada sem informar Horas máquina parada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
Quando selecionar "Concluir Execução"
E inserir <MedidorAtual>
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | MedidorAtual | MensagemDeSucesso |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | 7,43         | Concluído!        |



@Cenario101
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Concluir execução da Ordem de Manutenção criada com preenchimento de checklist obrigatório
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar "Concluir Execução"
E inserir <MedidorAtual>
E clicar em "Confirmar"
E apresenta a <MensagemDeRetorno>
E preenche os dados do checklist
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao                     | MedidorAtual | MensagemDeRetorno                                                               | MensagemDeSucesso |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Compactador de Percussão BOMAG BT60/4 | 7,43         | Preenchimento de checklist é obrigatório para o patrimônio "64036-101540555920" | Concluído!        | 



@Cenario102
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Concluir execução da Ordem de Manutenção de um checklist não encontrado e continuar sem checklist
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar "Concluir Execução"
E inserir <Horas>
E inserir <Minutos>
E inserir <Segundos>
E inserir <MedidorAtual>
E clicar em "Confirmar"
E apresenta a <MensagemDeRetorno1>
E clicar em "Continuar Sem Checklist"
E inserir <Motivo>
E clicar em "OK"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao               | Horas | Minutos | Segundos | MedidorAtual | MensagemDeRetorno1                                                     | Motivo                            | MensagemDeSucesso |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Betoneira 320 Lts C/Carregador  | 07    | 43      | 59       | 7,43         | Checklist não encontrado! Deseja criar o checklist para o patrimônio?  | Não haverá checklist para essa OM | Concluído!        |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Placa Vibratória Wacker VPY1750 | 07    | 43      | 59       | 7,43         | Checklist não encontrado! Deseja criar o checklist para o equipamento? | Não haverá checklist para essa OM | Concluído!        |



@Cenario103
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Concluir execução da Ordem de Manutenção de um checklist não encontrado e criar checklist
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar "Concluir Execução"
E inserir <Horas>
E inserir <Minutos>
E inserir <Segundos>
E inserir <MedidorAtual>
E clicar em "Confirmar"
E apresenta a <MensagemDeRetorno>
E clicar em "Criar checklist"
E inserir dados do checklist
E clicar em "Executar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | Horas | Minutos | Segundos | MedidorAtual | MensagemDeRetorno         | MensagemDeSucesso |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Betoneira 320 Lts C/Carregador | 07    | 43      | 59       | 7,43         | Checklist não encontrado! | Concluído!        |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Placa Vibratória Wacker VPY1750 | 07    | 43      | 59       | 7,43         | Checklist não encontrado! | Concluído!        |



@Cenario104
@Automatizar
@ConcluirExecucaoOM
Esquema do Cenario: Concluir execução da Ordem de Manutenção criada com patrimônio não encontrado
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar "Concluir Execução"
E inserir <MedidorAtual>
E clicar em "Confirmar"
Entao apresenta a <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao                     | MedidorAtual | MensagemDeSucesso                               |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Compactador de Percussão BOMAG BT60/4 | 7,43         | Patrimônio '64036-101504555920' não encontrado! |



@Cenario105
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Concluir execução da Ordem de Manutenção com valor de medição menor que registrado
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar "Concluir Execução"
E inserir <Horas>
E inserir <Minutos>
E inserir <Segundos>
E inserir <MedidorAtual>
E clicar em "Confirmar"
Entao não grava os dados
E apresenta a <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao              | Horas | Minutos | Segundos | MedidorAtual | MensagemDeRetorno                                                                                                  |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Betoneira 320 Lts C/Carregador | 07    | 43      | 59       | 10           | Não é possível lançar medidor retroativo. Valor de medição informado é menor do que o já registrado no patrimônio. |



@Cenario106
@Automatizar
@ConcluirExecucaoOM
Esquema do Cenario: Cancelar a conclusão da execução da Ordem de Manutenção criada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
Quando selecionar "Concluir Execução"
E inserir <Horas>
E inserir <Minutos>
E inserir <Segundos>
E inserir <MedidorAtual>
E clicar em "Cancelar"
Entao não grava os dados

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao                     | Horas | Minutos | Segundos | MedidorAtual |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Compactador de Percussão BOMAG BT60/4 | 07    | 43      | 59       | 7,43         |



@Cenario107
@Automatizar
@ConcluirExecucaoOM
Esquema do Cenario: Estornar a conclusão da execução da Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E selecionar "Concluir Execução"
E inserir <Horas>
E inserir <Minutos>
E inserir <Segundos>
E inserir <MedidorAtual>
E clicar em "Confirmar"
E gravar os dados
Quando clicar em "Estornar Conclusão"
E clicar em "Confirmar"
Entao estorna a gravação dos dados
E apresenta a <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | Horas | Minutos | Segundos | MedidorAtual | MensagemDeRetorno    |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | 07    | 43      | 59       | 7,43         | Conclusão estornada! |



@Cenario108
@Automatizar
@ConcluirExecucaoOM
Esquema do Cenario: Cancelar o estorno da conclusão de execução da Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E selecionar "Concluir Execução"
E inserir <MedidorAtual>
E clicar em "Confirmar"
E gravar os dados
Quando clicar em "Estornar Conclusão"
E clicar em "Cancelar"
Entao não estorna a gravação dos dados

Exemplos:
| Empresa    | Almoxarifado         | MedidorAtual |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | 7,43         |



@Cenario109
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Entregar equipamento após a conclusão da execução da Ordem de Manutenção gravando assinatura
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E selecionar "Concluir Execução"
E inserir <MedidorAtual>
E clicar em "Confirmar"
E gravar os dados
Quando clicar em "Entregar Equipamento"
E clicar em "Confirmar"
E inserir <Descricao>
E inserir <Responsavel>
E clicar em "Gravar e continuar Entrega"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | MedidorAtual | Descricao              | Responsavel | MensagemDeSucesso  |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | 7,43         | Entrega de equipamento | Admin TST   | Entrega realizada! |



@Cenario110
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Entregar equipamento após a conclusão da execução da Ordem de Manutenção e coletar assinatura
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E selecionar "Concluir Execução"
E inserir <MedidorAtual>
E clicar em "Confirmar"
E gravar os dados
Quando clicar em "Entregar Equipamento"
E clicar em "Confirmar"
E inserir <Descricao>
E inserir <Responsavel>
E clicar em "Coletar Assinatura"
E clicar em "Confirmar"
Entao grava os dados

Exemplos:
| Empresa    | Almoxarifado         | MedidorAtual | Descricao              | Responsavel |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | 7,43         | Entrega de equipamento | Admin TST   |



@Cenario111
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Entregar equipamento após a conclusão da execução da Ordem de Manutenção e cancelar a coleta assinatura
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E selecionar "Concluir Execução"
E inserir <MedidorAtual>
E clicar em "Confirmar"
E gravar os dados
Quando clicar em "Entregar Equipamento"
E clicar em "Confirmar"
E inserir <Descricao>
E inserir <Responsavel>
E clicar em "Coletar Assinatura"
E clicar em "Limpar"
Entao não grava os dados

Exemplos:
| Empresa    | Almoxarifado         | MedidorAtual | Descricao              | Responsavel |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | 7,43         | Entrega de equipamento | Admin TST   |



@Cenario112
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Entregar equipamento após a conclusão da execução da Ordem de Manutenção e editar assinatura coletada
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E selecionar "Concluir Execução"
E inserir <MedidorAtual>
E clicar em "Confirmar"
E gravar os dados
Quando clicar em "Entregar Equipamento"
E clicar em "Confirmar"
E inserir <Descricao>
E inserir <Responsavel>
E clicar em "Coletar Assinatura"
E clicar em "Confirmar"
E clicar em "Editar Assinatura"
E clicar em "Confirmar"
Entao grava os dados

Exemplos:
| Empresa    | Almoxarifado         | MedidorAtual | Descricao              | Responsavel |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | 7,43         | Entrega de equipamento | Admin TST   |



@Cenario113
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Entregar equipamento após a conclusão da execução da Ordem de Manutenção sem informar campos obrigatórios
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E selecionar "Concluir Execução"
E inserir <MedidorAtual>
E clicar em "Confirmar"
E gravar os dados
Quando clicar em "Entregar Equipamento"
E clicar em "Confirmar"
E clicar em "Gravar e continuar Entrega"
Entao não grava os dados
E apresenta a <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | MedidorAtual | Descricao              | Responsavel | MensagemDeRetorno                                       |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | 7,43         | Entrega de equipamento | Admin TST   | Descrição e responsável da assinatura são obrigatórios! |



@Cenario114
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Entregar equipamento após a conclusão da execução da Ordem de Manutenção sem coletar assinatura
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E selecionar "Concluir Execução"
E inserir <MedidorAtual>
E clicar em "Confirmar"
E gravar os dados
Quando clicar em "Entregar Equipamento"
E clicar em "Confirmar"
E inserir <Descricao>
E inserir <Responsavel>
E clicar em "Coletar Assinatura"
E clicar em "Confirmar"
E clicar em "Gravar e Coletar nova assinatura"
Entao grava os dados
E apresenta a <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | MedidorAtual | Descricao | Responsavel | MensagemDeRetorno              |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | 7,43         | Teste TST | Admin TST   | Assinatura Teste TST coletada! |



@Cenario115
@Automatizar
@ConcluirExecucaoOM
Esquema do Cenario: Cancelar a entrega de equipamento após a conclusão da execução da Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E selecionar "Concluir Execução"
E inserir <MedidorAtual>
E clicar em "Confirmar"
E gravar os dados
Quando clicar em "Entregar Equipamento"
E clicar em "Cancelar"
Entao não grava os dados

Exemplos:
| Empresa    | Almoxarifado         | MedidorAtual |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | 7,43         |



@Cenario116
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Concluir execução da Ordem de Manutenção criada e enviar relatório da OM por e-mail
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E selecionar "Concluir Execução"
E inserir <MedidorAtual>
E clicar em "Confirmar"
E gravar os dados
Quando clicar em "Entregar Equipamento"
E inserir os dados
E clicar em "Gravar e Coletar nova assinatura"
E clicar em "Sim"
E inserir dados de envio do e-mail
E clicar em "Enviar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao                     | MedidorAtual | MensagemDeSucesso  |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Compactador de Percussão BOMAG BT60/4 | 7,43         | Entrega realizada! |



@Cenario117
@Automatizar
@ConcluirExecucaoOM
Esquema do Cenario: Concluir execução da Ordem de Manutenção criada e não enviar relatório da OM por e-mail
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E selecionar "Concluir Execução"
E inserir <MedidorAtual>
E clicar em "Confirmar"
E gravar os dados
Quando clicar em "Entregar Equipamento"
E inserir os dados
E clicar em "Gravar e Coletar nova assinatura"
E clicar em "Não"
Entao grava os dados
E apresenta a <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao                     | MedidorAtual | MensagemDeSucesso  |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Compactador de Percussão BOMAG BT60/4 | 7,43         | Entrega realizada! |



@Cenario118
@Automatizar
@ConcluirExecucaoOM
Esquema do Cenario: Estornar a entrega de equipamento após a conclusão da execução da Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E selecionar "Concluir Execução"
E inserir <MedidorAtual>
E clicar em "Confirmar"
E gravar os dados
E inserir dados de envio do e-mail
E clicar em "Enviar"
Quando clicar em "Estornar Entrega"
E clicar em "Confirmar"
Entao estorna a gravação dos dados
E apresenta a <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | MedidorAtual | MensagemDeRetorno  |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | 7,43         | Entrega estornada! |



@Cenario119
@Automatizar
@ConcluirExecucaoOM
Esquema do Cenario: Cancelar o estorno da entrega de equipamento após a conclusão da execução da Ordem de Manutenção
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E selecionar "Concluir Execução"
E inserir <MedidorAtual>
E clicar em "Confirmar"
E gravar os dados
E inserir dados de envio do e-mail
E clicar em "Enviar"
Quando clicar em "Estornar Entrega"
E clicar em "Cancelar"
Entao não estorna a gravação dos dados

Exemplos:
| Empresa    | Almoxarifado         | MedidorAtual |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | 7,43         |



@Cenario120
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Concluir execução da Ordem de Manutenção no modo offline
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
Quando selecionar <Modo>
E selecionar "Ordem De Manutenção"
E selecionar "Criar OM"
E inserir os dados de cadastro
E clicar em "Salvar"
E selecionar "Concluir Execução"
E inserir <Horas>
E inserir <Minutos>
E inserir <Segundos>
E inserir <MedidorAtual>
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa    | Almoxarifado         | Modo    | Horas | Minutos | Segundos | MedidorAtual | MensagemDeSucesso |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Offline | 07    | 43      | 59       | 7,43         | Concluído!        |



@Cenario121
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Campos customizados 
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar <OM>
E selecionar aba "Serviços"
Quando clicar "+"
E clicar "Preencher campos customizados"
E preenhcer os campos 
E clicar "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | OM  | MensagemDeRetorno         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | aqs | Compos salvos com sucesso |



@Cenario122
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Editar campos customizados 
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar <OM>
E selecionar aba "Serviços"
Quando clicar "+"
E clicar "Preencher campos customizados"
E clicar "Editar"
E preencher os dados 
E clicar "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | OM  | MensagemDeRetorno         |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | aqs | Compos salvos com sucesso |



@Cenario123
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Concluir OM sem preencher campos customizados obrigatórios
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar <OM>
E esteja com parâmentro de preenchimento de campos obrigatórios habilitado
E não esteja com campos customizados obrigatórios preenchidos
Quando clicar "Concluir Execução"
Entao apresenta <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | OM  | MensagemDeRetorno                                                                           |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | aqs | É necessário preencher os campos customizados obrigatórios para concluir a execução da OM'. |



@Cenario124
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Concluir OM sem preencher todos os campos customizados 
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar <OM>
E não esteja com todos os campos customizados preenchidos
Quando clicar "Concluir Execução"
Entao apresenta <MensagemDeRetorno>

Exemplos:
| Empresa    | Almoxarifado         | OM  | MensagemDeRetorno                                                                   |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | aqs | 'É necessário preencher todos os campos customizados para concluir a execução da OM |



@Cenario125
@Manual
@VisualizarChecklist
Esquema do Cenário: Visualizar checklist relacionados 
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar <OM>
Quando clicar "+"
E clicar "Visualizar checklist"
Então apresenta checklist vinculado a ordem de manutenção 

Exemplos:
| Empresa | Almoxarifado         | OM     |
| Matriz  | 1.10 - ESTOQUE VENDA | 018089 |



@Cenario126
@Manual
@VisualizarChecklist
Esquema do Cenário: Visualizar checklist relacionados sem checklist
E que esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar <OM>
E não possua checklist relacionados 
Quando clicar "+"
E clicar "Visualizar checklist"
Então apresenta tela de checklist vazia 

Exemplos:
| Empresa | Almoxarifado         | OM     |
| Matriz  | 1.10 - ESTOQUE VENDA | 018089 |



@Cenario127
@Manual
@ChecklistLevantamento
Esquema do Cenario: Criar o checklist de equipamento de levantamento da OM pelo Services 
E que esteja logado com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar <Empresa>
E esteja com parâmetro <Realizar levantamento PeloServices Mobile> no Services Web
E esteja com parâmetro <Checklist Levantamento OM> habilitado no Sisloc 
E <Produto> no Sisloc esteja com <Formulario> checklist preenchido 
E esteja no <Modo>
Quando selecionar Ordem de Manutenção 
E selecionar "+ Criar OM"
E preencher os dados 
E clicar "Salvar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>
E cria <Checklist> de levantamento da OM  

Exemplos:
| Empresa | Realizar levantamento PeloServices Mobile | Checklist Levantamento OM | Produto                     | Formulario            | Modo    | Checklist | MensagemDeSucesso   |
| MATRIZ  | Habilitado                                | Sim                       | PG100 Acabadora de Concreto | CHECKLIST OPERACIONAL | Online  | 123       | Processo concluído! |
| MATRIZ  | Habilitado                                | Sim                       | PG100 Acabadora de Concreto | -                     | Offline | -         | Processo concluído! |
| MATRIZ  | Desabilitado                              | Não                       | PG100 Acabadora de Concreto | CHECKLIST OPERACIONAL | Online  | -         | Processo concluído! |
| MATRIZ  | Desabilitado                              | Não                       | PG100 Acabadora de Concreto | -                     | Offline | -         | Processo concluído! |



@Cenario128
@Manual
@ChecklistLevantamento
Esquema do Cenario: Criar o checklist de equipamento de levantamento da OM pelo Sisloc 
E que esteja logado com usuário funcionário
E esteja logado no Sisloc com usuário funcionário
E selecionar <Empresa>
E esteja com parâmetro <Realizar levantamento PeloServices Mobile> no Services Web
E esteja com parâmetro <Checklist Levantamento OM> habilitado no Sisloc 
E <Produto> no Sisloc esteja com <Formulario> checklist preenchido 
E esteja com <Ordem de Manutencao> criada no Sisloc 
E esteja no <Modo>
Quando selecionar Ordem de Manutenção no Services Mobile 
Entao exibe <Checklist> de levantamento da OM  

Exemplos:
| Empresa | Realizar levantamento PeloServices Mobile | Checklist Levantamento OM | Produto                     | Formulario            | Ordem de Manutencao | Modo    | Checklist |
| MATRIZ  | Habilitado                                | Sim                       | PG100 Acabadora de Concreto | CHECKLIST OPERACIONAL | 18089               | Online  | 1234      |
| MATRIZ  | Desabilitado                              | Não                       | PG100 Acabadora de Concreto | -                     | 18089               | Offline | 1234      |



@Cenario129
@Automatizar
@OrdemDeManutencao
Esquema do Cenario: Criar Ordem de Manutenção e realizar levantamento pelo Services Mobile 
E que esteja logado com usuário funcionário
E esteja com parâmetro "Realizar levantamento pelo Services Mobile" habilitado
E esteja no <Modo>
E selecionar <Empresa>
E selecionar <Almoxarifado>
E clicar "Criar OM"
E preencher os dados
E clicar "Salvar"
Quando preencher checklist de levantamento
E clicar em "Concluir levantamento"
Entao grava checklist de levantamento

Exemplos:
| Modo    | Empresa    | Almoxarifado         |
| Online  | BHLOCADORA | 1.10 - ESTOQUE VENDA |



@Cenario130
@Manual
@OrdemDeManutencao
Esquema do Cenario: Criar Ordem de Manutenção pelo services e fazer levantamento de serviços
E que esteja logado com usuário funcionário
E esteja com parâmetro "Realizar levantamento pelo Services Mobile" habilitado
E esteja no <Modo>
E <OM> esteja no status "Oficina fazendo levantamento dos serviços e peças"
E selecionar aba "Serviços"
Quando clicar "+ Opções"
E selecionar "Adicionar Serviço"
E preencher os dados 
E clicar "Confirmar"
Então grava serviço na ordem de manutenção 
E apresenta <MensagemDeSucesso>

Exemplos:
| Modo    | OM   | MensagemDeSucesso                  |
| Online  | 1234 | Serviço Teste inserido com sucesso |



@Cenario131
@Manual
@OrdemDeManutencao
Esquema do Cenario: Criar Ordem de Manutenção pelo services e fazer levantamento de peças
E que esteja logado com usuário funcionário
E esteja com parâmetro "Realizar levantamento pelo Services Mobile" habilitado
E esteja no <Modo>
E <OM> esteja no status "Oficina fazendo levantamento dos serviços e peças"
E selecionar aba "Peças"
Quando clicar "+ Opções"
E selecionar "Adicionar Peça"
E preencher os dados 
E clicar "Confirmar"
Então adiciona peça na ordem de manutenção 
E apresenta <MensagemDeSucesso>

Exemplos:
| Modo    | OM   | MensagemDeSucesso                 |
| Online  | 1234 | Peça Teste adicionada com sucesso |



@Cenario132
@Manual
@OrdemDeManutencao
Esquema do Cenario: Ordem de manutenção com equipamento em perfeito estado de conserção e uso
E que esteja logado com usuário funcionário
E esteja com parâmetro "Realizar levantamento pelo Services Mobile" habilitado
E esteja no <Modo>
E <OM> esteja no status "Equipamento em perfeito estado de conservação e uso"
E selecionar <Aba>
Quando selecionar "+ Opções"
E selecionar <Opcao>
E preencher os dados 
E clicar "Confirmar"
Então não grava os dados
E apresenta <MensagemDeRetorno>

Exemplos:
| Modo    | OM   | Aba     | MensagemDeRetorno                                                                       |
| Online  | 1234 | Serviço | Equipamento da OM 1234 - Equipamento Teste está em perfeito estado de conservação e uso |
| Offline | 1234 | Peças   | Equipamento da OM 1234 - Equipamento Teste está em perfeito estado de conservação e uso |



@Cenario133
@Manual
@OrdemDeManutencao
Esquema do Cenario: Ordem de manutenção com status oficina executando ordem de manutenção
E esteja logado no Força de Vendas com usuário funcionário
E esteja com parâmetro "Realizar levantamento pelo Services Mobile" desabilitado
E esteja no <Modo>
E <OM> esteja no status "Oficina executando ordem de manutenção"
E selecionar <Aba> 
Quando clicar <Registro>
Então botão de adicionar fica bloqueado 

Exemplos:
| Modo    | OM   | Aba     | Registro      |
| Online  | 1234 | Serviço | Serviço teste |
| Offline | 1234 | Peças   | Peça teste    |



@Cenario134
@Manual
@OrdemDeManutencao
Esquema do Cenario: Ordem de manutenção com status oficina executando ordem de manutenção
E esteja logado no Força de Vendas com usuário funcionário
E esteja com parâmetro "Realizar levantamento pelo Services Mobile" Habilitado
E esteja no <Modo>
E <OM> esteja no status "Oficina executando ordem de manutenção"
E selecionar <Aba> 
Quando clicar <Registro>
Então permite alterar quantidade prevista 

Exemplos:
| Modo    | OM   | Aba     | Registro      |
| Online  | 1234 | Serviço | Serviço teste |
| Offline | 1234 | Peças   | Peça teste    |



@Cenario135
@Manual
@OrdemDeManutencao
Esquema do Cenario: Validação checklist operacional e de equipamento 
E que esteja logado com usuário funcionário
E esteja com parâmetro "Realizar levantamento pelo Services Mobile" habilitado
E esteja com formulário checklist do cadastro do produto relacionado na OM preenchido 
E esteja com módulo "Checklist Operacional" do Sisloc desabilitado
E <Contem> formuálrio com validação "Ordem de Manutenção - Concluir Levantamento" cadastrado no Sisloc 
E esteja com parâmetro "Checklist Operacional - Ordem de Manutenção" da empresa logada desabilitado 
E selecionar <OM>
E esteja com "checklist de equipamento de levantamento da OM" com <Status>
E esteja no <Modo>
Quando clicar "Concluir levamentamento"
Então valida checklist de quipamento de levantamento da OM 
E apresenta <MensagemDeRetorno>

Exemplos:
| Contem | OM   | Modo   | Status    | MensagemDeRetorno                                            |
| Sim    | 1234 | Online | Concluído | Levantamento concluído com sucesso                           |
| Não    | 1234 | Online | Pendente  | Necessário concluir checklist de equipamento de levantamento |



@Cenario136
@Manual
@OrdemDeManutencao
Esquema do Cenario: Estornar conclusão de levantamento de peças e serviços da OM criada pelo Services Mobile
E que esteja logado com usuário funcionário
E esteja com parâmetro "Realizar levantamento pelo Services Mobile" habilitado
E selecionar <OM>
E esteja com levamentamento concluído 
E esteja no <Modo>
Quando clicar "Estornar Levantamento"
E clicar "Confirmar"
Então estorna conclusão do levamentamento 
E apresenta <MensagemDeSucesso>

Exemplos:
| Modo    | OM   | MensagemDeSucesso                  |
| Online  | 1234 | Levantamento estornado com sucesso |



@Cenario137
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Concluir execução da Ordem de Manutenção com vinculo de checklist automático 
E que esteja logado com usuário funcionário
E esteja com parâmetro de vinculo automatico de checklist habilitado 
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E esteja com checklist de equipamento concluído 
E esteja com checklist operacional concluído
Quando selecionar "Concluir Execução"
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>
E vincula o checklist de equiapmento ao checklist operacional

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao                     | MensagemDeSucesso |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Compactador de Percussão BOMAG BT60/4 | Concluído!        | 



@Cenario138
@Manual
@ConcluirExecucaoOM
Esquema do Cenario: Concluir execução da Ordem de Manutenção com mais de um checklist operacional com vinculo de checklist automático 
E que esteja logado com usuário funcionário
E esteja com parâmetro de vinculo automatico de checklist habilitado 
E selecionar <Empresa>
E selecionar <Almoxarifado>
E selecionar "Ordem De Manutenção"
E selecionar <OrdemDeManutencao>
E esteja com checklist de equipamento concluído 
E esteja com mais de um checklist operacional concluído
Quando selecionar "Concluir Execução"
E selecionar <ChecklistOP>
E clicar em "Confirmar"
Entao grava os dados
E apresenta a <MensagemDeSucesso>
E vincula o checklist de equiapmento ao checklist operacional

Exemplos:
| Empresa    | Almoxarifado         | OrdemDeManutencao                     | ChecklistOP | MensagemDeSucesso |
| BHLOCADORA | 1.10 - ESTOQUE VENDA | Compactador de Percussão BOMAG BT60/4 | 123         | Concluído!        |



@Cenario139
@Manual
@Parametros
Esquema do Cenario: Restringir requisiação de peças pelo cadastro de equipamento e serviços  
E que esteja logado com usuário funcionário
E esteja  <Configurado> no Sisloc parâmetro "Restringir requisição de peças pelo cadastro de equipamento e serviços" 
E esteja com <Peca> associada ao cadastro do produto
E selecionar <Empresa>
E selecionar "Ordem De Manutenção" 
E selecionar <Almoxarifado>
E selecionar <OrdemDeManutencao>
E selecionar "Peças"
E clicar "+"
Quando clicar "Adicionar Peça"
Entao exibe peças de acordo com <Parametro> 

Exemplos:
| Configurado  | Peca       | Empresa | Almoxarifado         | OrdemDeManutencao | Parametro                                            |
| Habilitado   | Teste peça | Matriz  | 1.10 - ESTOQUE VENDA | Aqs teste         | Exibe apenas peças associadas ao cadastro do produto |
| Desabilitado |            | Matriz  | 1.10 - ESTOQUE VENDA | Aqs teste         | Exibe apenas peças associadas ao cadastro do produto |



@Cenario140
@Manual
@Parametros
Esquema do Cenario: Restrição de material na OM padrão para a peça	  
E que esteja logado com usuário funcionário
E esteja  <Configurado> no Sisloc parâmetro "Restrição de material na OM padrão para a peça"
E selecionar <Empresa>
E selecionar "Ordem De Manutenção" 
E selecionar <Almoxarifado>
E selecionar <OrdemDeManutencao>
E selecionar "Peças"
E clicar "+"
Quando clicar "Adicionar Peça"
Entao exibe peças de acordo com <Parametro> 
E exibe <MensagemRetorno> 

Exemplos:
| Configurado             | Empresa | Almoxarifado         | OrdemDeManutencao | Parametro                                                              | MensagemDeRetorno                                                                                                                                                       |
| Liberar uma requisiação | Matriz  | 1.10 - ESTOQUE VENDA | Aqs teste         | Exibir todas as peças cadastradas no sistema para inserção no processo | Pelo motivo abaixo, esta operação não pôde ser executada:- Material [20007039 - Abraçadeira [Diametro]] necessita de liberação da troca de peça para novas requisições. |
| Restringir requisições  | Matriz  | 1.10 - ESTOQUE VENDA | Aqs teste         | Não exibe peças para requidição                                        |
| Sem restrições          | Matriz  | 1.10 - ESTOQUE VENDA | Aqs teste         | Exibe todas as peças associadas ao cadastro do produto                 |



@Cenario141
@Manual
@Parametros
Esquema do Cenario: Restringir serviços pelo cadastro de serviços	  
E que esteja logado com usuário funcionário
E esteja  <Configurado> no Sisloc parâmetro "Restringir serviços pelo cadastro de serviços"
E esteja com <Equipamento> no cadastro de Serviço.
E selecionar <Empresa>
E selecionar "Ordem De Manutenção" 
E selecionar <Almoxarifado>
E selecionar <OrdemDeManutencao>
E selecionar "Serviços"
E clicar "+"
Quando clicar "Adicionar Serviço"
Entao exibe serviços de acordo com <Parametro> 

Exemplos:
| Configurado  | Equipamento | Empresa | Almoxarifado         | OrdemDeManutencao | Parametro |
| Habilitado   | PG100G      | Matriz  | 1.10 - ESTOQUE VENDA | Aqs teste         | TESTE     |
| Desabilitado | PG100G      | Matriz  | 1.10 - ESTOQUE VENDA | Aqs teste         | TESTE     |
| Habilitado   |             | Matriz  | 1.10 - ESTOQUE VENDA | Aqs teste         |           |



@Cenario142
@Manual
@Parametros
Esquema do Cenario: Impedir quantidade prevista e/ou orçada de serviço menor que 1 (um)	
E que esteja logado com usuário funcionário
E esteja  <Configurado> no Sisloc parâmetro "Impedir quantidade prevista e/ou orçada de serviço menor que 1 (um)"
E selecionar <Empresa>
E selecionar "Ordem De Manutenção" 
E selecionar <Almoxarifado>
E selecionar <OrdemDeManutencao>
E selecionar "Serviços"
E clicar "+"
Quando clicar "Adicionar Serviço"
Entao exibe serviços de acordo com <Parametro> 

Exemplos:
| Configurado  | Empresa | Almoxarifado         | OrdemDeManutencao | Parametro |
| Habilitado   | Matriz  | 1.10 - ESTOQUE VENDA | Aqs teste         |           |
| Desabilitado | Matriz  | 1.10 - ESTOQUE VENDA | Aqs teste         |           |



@Cenario143
@Manual
@Parametros
Esquema do Cenario: Não preencher quantidade gasta para serviços automaticamente	
E que esteja logado com usuário funcionário
E esteja  <Configurado> no Sisloc parâmetro "Não preencher quantidade gasta para serviços automaticamente	"
E selecionar <Empresa>
E selecionar "Ordem De Manutenção" 
E selecionar <Almoxarifado>
E selecionar <OrdemDeManutencao>
E selecionar "Serviços"
E clicar "+"
Quando clicar "Adicionar Serviço"
E preenche <Quantidade> no <Servico>
Entao grava as quantidades corretamente

Exemplos:
| Configurado  | Empresa | Almoxarifado         | OrdemDeManutencao | Quantidade | Servico   |
| Habilitado   | Matriz  | 1.10 - ESTOQUE VENDA | Aqs teste         | 1          | Teste aqs |
| Desabilitado | Matriz  | 1.10 - ESTOQUE VENDA | Aqs teste         | 1          | Teste aqs |



@Cenario144
@Manual
@Parametros
Esquema do Cenario: Serviço OM: descrição serviço	
E que esteja logado com usuário funcionário
E esteja  <Configurado> no Sisloc parâmetro "Serviço OM: descrição serviço"
E selecionar <Empresa>
E selecionar "Ordem De Manutenção" 
E selecionar <Almoxarifado>
E selecionar <OrdemDeManutencao>
E selecionar "Serviços"
E clicar "+"
Quando clicar "Adicionar Serviço"
E selecionar serviço 
Entao grava o serviço com a descrição de acordo com <Parametro> 

Exemplos:
| Configurado        | Empresa | Almoxarifado         | OrdemDeManutencao | Parametro            |
| Nome               | Matriz  | 1.10 - ESTOQUE VENDA | Aqs teste         | Nome do Servico      |
| Descrição completa | Matriz  | 1.10 - ESTOQUE VENDA | Aqs teste         | Descrição do Servico |



@Cenario145
@Manual
@Parametros
Esquema do Cenario: Restrição de material na OM padrão para a peça produto sem estoque
E que esteja logado com usuário funcionário
E esteja  <Configurado> no Sisloc parâmetro "Restrição de material na OM padrão para a peça"
E <Peca> esteja sem estoque
E selecionar <Empresa>
E selecionar "Ordem De Manutenção" 
E selecionar <Almoxarifado>
E selecionar <OrdemDeManutencao>
E selecionar "Peças"
E clicar "+"
Quando clicar "Adicionar Peça"
Entao exibe peças de acordo com <Parametro> 
E exibe <MensagemRetorno> 

Exemplos:
| Configurado             | Peca      | Empresa | Almoxarifado         | OrdemDeManutencao | Parametro                                                              | MensagemDeRetorno                                                                                                                                                       |
| Liberar uma requisiação | Teste aqs | Matriz  | 1.10 - ESTOQUE VENDA | Aqs teste         | Exibir todas as peças cadastradas no sistema para inserção no processo | Pelo motivo abaixo, esta operação não pôde ser executada:- Material [20007039 - Abraçadeira [Diametro]] necessita de liberação da troca de peça para novas requisições. |
| Restringir requisições  | Teste aqs | Matriz  | 1.10 - ESTOQUE VENDA | Aqs teste         | Não exibe peças para requidição                                        |
| Sem restrições          | Teste aqs | Matriz  | 1.10 - ESTOQUE VENDA | Aqs teste         | Exibe todas as peças associadas ao cadastro do produto                 |



@Cenario146
@Manual
@OrdemDeManutencao
Esquema do Cenario: Visualizar Ordem de manutenção criada no Sisloc na tela de Listagem 
E crie <om> no Sisloc
E <om> tenha contato 
E selecionar <Empresa> no Services Mobile 
E selecionar <Almoxarifado>
E clicar em "Ir para listagem"
E fazer <pesquisa>
Quando clicar <OrdemDeManutencao>
Entao apresenta cliente com o <contato>

Exemplos:
| om    | Empresa | Almoxarifado         | pesquisa | OrdemDeManutencao | contato                        |
| 18828 | Matriz  | 1.10 - ESTOQUE VENDA | 18828    | 18828             | contato adidioncado criando om |



@Cenario147
@Manual
@OrdemDeManutencao
Esquema do Cenario: Alterar contato da Ordem de manutenção no Sisloc 
E selecionar <Empresa> no Services Mobile 
E selecionar <Almoxarifado>
E tenha <om> com <contato> no Services
Quando alterar o contato na om no Sisloc 
Entao atualiza o <contatoalterado> na <om>

Exemplos:
| Empresa | Almoxarifado         | om    | contato       | contatoalterado              | om    |
| Matriz  | 1.10 - ESTOQUE VENDA | 18828 | contato teste | alteraçãoo de contato online | 18828 |



@Cenario148
@Manual
@OrdemDeManutencao
Esquema do Cenario: Visualizar Ordem de manutenção sem contato criada no Sisloc na tela de Listagem 
E crie <om> no Sisloc
E <om> não tenha contato 
E selecionar <Empresa> no Services Mobile 
E selecionar <Almoxarifado>
E clicar em "Ir para listagem"
E fazer <pesquisa>
Quando clicar <OrdemDeManutencao>
Entao apresenta cliente sem o <contato>

Exemplos:
| om    | Empresa | Almoxarifado         | pesquisa | OrdemDeManutencao | contato |
| 18828 | Matriz  | 1.10 - ESTOQUE VENDA | 18828    | 18828             |         |



@Cenario149
@Manual
@OrdemDeManutencao
Esquema do Cenario: Alterar contato da Ordem de manutenção no Sisloc com services offline 
E selecionar <Empresa> no Services Mobile 
E selecionar <Almoxarifado>
E tenha <om> com <contato> no Services
E esteja no modo offline
Quando alterar o contato na om no Sisloc 
E conectar mobile a internet
Entao atualiza o <contatoalterado> na <om>

Exemplos:
| Empresa | Almoxarifado         | om    | contato       | contatoalterado              | om    |
| Matriz  | 1.10 - ESTOQUE VENDA | 18828 | contato teste | alteraçãoo de contato online | 18828 |

