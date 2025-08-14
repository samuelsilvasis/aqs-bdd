#language: pt
#IntegracaoRDStation
#ForcaDeVendas


Funcionalidade: Configurar  integração dos processos do RD Station no Força de Vendas
  Como um usuário do Força de Vendas 
  Eu quero adicionar integração com RD Station  
  Para sincronizar dados entre as plataformas 


Dado Esteja logado no Força de Vendas 


@Cenario1
@Manual
@IntegracaoRDStationMarketing
Esquema do Cenario: Criar um aplicativo RD Station 
Dado que esteja logado ao Força de Vendas com usuário funcionário
E selecionar "Configurações"
Quando selecionar "Integração RD Station"
E clicar "Ativar Configuração"
E inserir <ClientID>
E inserir <ClientSecret>
E clicar "Salvar App Auth"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos: 
| ClientID                             | ClientSecret                     | MensagemDeSucesso        |
| c7f0c31a-9213-478f-a300-8952232ba127 | 01b9ef2c371d459a9418b73ad8c5aea6 | Dados salvos com sucesso |



@Cenario2
@Manual
@IntegracaoRDStationMarketing
Esquema do Cenario: Editar um aplicativo RD Station 
Dado que esteja logado ao Força de Vendas com usuário funcionário
E selecionar "Configurações"
E selecionar "Integração RD Station"
E esteja com aplicativo criado 
Quando clicar "Editar"
E inserir <ClientID>
E inserir <ClientSecret>
E clicar "Salvar App Auth"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos: 
| ClientID                             | ClientSecret                     | MensagemDeSucesso        |
| c7f0c31a-9213-478f-a300-8952232ba127 | 01b9ef2c371d459a9418b73ad8c5aea6 | Dados salvos com sucesso |



@Cenario3
@Manual
@IntegracaoRDStationMarketing
Cenario: Forçar Atualizção Token
Dado que esteja logado ao Força de Vendas com usuário funcionário
E esteja logado com usuário perfil
E selecionar "Configurações"
E selecionar "Integração RD Station"
E esteja com aplicativo criado 
Quando clicar "Forçar Atualização Token"
Entao atualiza token 



@Cenario4
@Manual
@IntegracaoRDStationMarketing
Cenario: Limpar validação token 
Dado que esteja logado ao Força de Vendas com usuário funcionário
E esteja logado com usuário perfil
E selecionar "Configurações"
E selecionar "Integração RD Station"
E esteja com aplicativo criado 
Quando clicar "Limpar Validação Token"
Entao limpa preenchimento dos campos



@Cenario5
@Manual
@IntegracaoRDStationMarketing
Esquema do Cenario: Preenchimento em branco na configuração da aplicação RD Station 
Dado que esteja logado ao Força de Vendas com usuário funcionário
E selecionar "Configurações"
E selecionar "Integração RD Station"
E esteja com aplicativo criado 
Quando clicar "Editar"
E inserir <ClientID>
E inserir <ClientSecret>
E clicar "Salvar App Auth"
Entao grava os dados 
E apresenta <MensagemDeRetorno>

Exemplos: 
| ClientID | ClientSecret | MensagemDeSucesso                |
|          |              | Cliente ID precisa ser informado |



@Cenario6
@Manual
@IntegracaoRDStationMarketing
Esquema do Cenario: Definir usuário responsável pela integração 
Dado que esteja logado ao Força de Vendas com usuário funcionário
E selecionar "Configurações"
E selecionar "Integração RD Station"
E esteja com aplicativo criado 
Quando clicar "Usuário integração RD Station"
E inserir <Usuario>
Entao grava os dados 

Exemplos: 
| Usuario |
| aqs     |



@Cenario7
@Manual
@IntegracaoRDStationMarketing
Dado que esteja logado ao Força de Vendas com usuário funcionário
Cenario: Gerar token de acesso 
E selecionar "Configurações"
E selecionar "Integração RD Station"
E esteja com aplicativo criado 
E esteja com usuário informado 
Quando clicar "Autorizar"
Entao valida tokne no site da RD Station



@Cenario8
@Manual
@IntegracaoRDStationMarketing
Esquema do Cenario:  Informar token publico e privado
Dado que esteja logado ao Força de Vendas com usuário funcionário
E selecionar "Configurações"
E selecionar "Integração RD Station"
E esteja com aplicativo criado 
E esteja com usuário informado 
Quando estiver no bloco "Informar token público e privado"
E preencher <TokenPublico>
E preencher <TokenPrivado> 
E clicar "Salvar"
Entao grava os dados 

Exemplos: 
| TokenPublico                     | TokenPrivado                     |
| cd14d38963ab5bb6cc5d3342fbc673dd | 45d1cb2c51962fd195d9b79d0987688d |



@Cenario9
@Manual
@IntegracaoRDStationMarketing
Esquema do Cenario:  Testar configuração
Dado que esteja logado ao Força de Vendas com usuário funcionário
E selecionar "Configurações"
E selecionar "Integração RD Station"
E esteja com aplicativo criado 
E esteja com usuário informado
E estiver no bloco "Configurar Webhook RD Station"
Quando clicar "Testar"
Entao grava os dados
E exibe integração completa



@Cenario10
@Manual
@IntegracaoRDStationMarketing
Dado que esteja logado ao Força de Vendas com usuário funcionário
Cenario:  Simular importação 
E selecionar "Configurações"
E selecionar "Integração RD Station"
E na aba "Sincronização" 
E esteja com o arquivo de com os dados do RD Station
Quando clicar "SIMULAR IMPORTAÇÃO"
E selecionar o arquivo
E clicar "Enviar"
Entao exibe alteração 



@Cenario11
@Manual
@IntegracaoRDStationMarketing
Esquema do Cenario:  Importar sem simular 
Dado que esteja logado ao Força de Vendas com usuário funcionário
E selecionar "Configurações"
E selecionar "Integração RD Station"
E na aba "Sincronização" 
E esteja com o arquivo de com os dados do RD Station
Quando clicar "SIMULAR IMPORTAÇÃO"
E selecionar o arquivo
E clicar "Enviar"
Entao grava os dados 
E apresenta <MensagemDeSucesso> 

Exemplos: 
| MensagemDeSucesso             |
| Arquivo importado com sucesso |



@Cenario12
@Manual
@IntegracaoRDStationMarketing
Esquema do Cenario: Configurar Mapeamento RD Station
Dado que esteja logado ao Força de Vendas com usuário funcionário
E selecionar "Configurações"
E selecionar "Integração RD Station"
Quando selecionar <Aba>
E selecionar <ProspeccaoDesqualificada>
E selecionar <ProspeccaoQualificar>
E selecionar <Conta>
E selecionar <OportunidadeSemProposta>
E selecionar <OportunidadePerdida>
E selecionar <OportunidadeComProposta>
E selecionar <PrpostaAprovada> 
E selecionar <PropostaPerdida>
E clicar "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso> 

Exemplos: 
| Aba                  | ProspeccaoDesqualificada | ProspeccaoQualificar | Conta            | OportunidadeSemProposta | OportunidadePerdida  | OportunidadeComProposta | PrpostaAprovada | PropostaPerdida      | MensagemDeSucesso            |
| RD Station Marketing | Lead Inativo             | Lead                 | Lead Qualificado | Cliente                 | Oportunidade Perdida | Oportunidade            | Venda           | Oportunidade Perdida | Mapeamento salvo com sucesso |



@Cenario13
@Manual
@IntegracaoRDStationCRM
Esquema do Cenario: Configurar Mapeamento RD Station CRM
Dado que esteja logado ao Força de Vendas com usuário funcionário
E selecionar "Configurações"
E selecionar "Integração RD Station"
Quando selecionar <Aba> 
E selecionar <ProspeccaoDesqualificada>
E selecionar <ProspeccaoQualificar>
E selecionar <Conta>
E selecionar <OportunidadeSemProposta>
E selecionar <OportunidadePerdida>
E selecionar <OportunidadeComProposta>
E selecionar <PrpostaAprovada> 
E selecionar <PropostaPerdida>
E clicar "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso> 

Exemplos: 
| Aba            | ProspeccaoDesqualificada | ProspeccaoQualificar | Conta         | OportunidadeSemProposta | OportunidadePerdida  | OportunidadeComProposta | PropostaAprovada | PropostaPerdida  | MensagemDeSucesso            |
| RD Station CRM | Contato feito            | Sem contato          | 	Apresentação | Apresentação            | Contato feito        | Proposta enviada        | Proposta enviada | Proposta enviada | Mapeamento salvo com sucesso |



@Cenario14
@Manual
@IntegracaoRDStationCRM
Esquema do Cenario: Criar de Prospecção sincronizar Lead "Sem Contato" no RD Station
Dado que esteja logado ao Força de Vendas com usuário funcionário
E esteja logado no RD Station 
E selecionar "Processos"
E selecionar "Prospecção"
Quando clicar em "+Prospecção"
E preencher os campos disponíveis
E clicar em "Salvar"
E clicar "Produto"
E selecionar <Produto>
E clicar "+Adicionar"
E clicar "Concluir Elaboração"
Entao grava prospecção a qualificar
E apresenta <MensagemDeSucesso>
E e grava Lead como "Sem Contato" no RD station

Exemplos:
| Produto                                | MensagemDeSucesso             |
| PG100G -  Acabadora de Concreto PG100G | Prospeccão criada com sucesso |



@Cenario15
@Manual
@IntegracaoRDStationCRM
Esquema do Cenario: Criar Lead na etapa "Sem contato" no RD Station e sincronizar prospecção a qualificar no Força de Vendas
Dado que esteja logado ao Força de Vendas com usuário funcionário 
E esteja logado no RD Station 
Quando criar Lead na etapa "Sem contato"
E sincronizar com Força de Vendas
Entao grava prospecção a qualificar
E apresenta <MensagemDeSucesso>

Exemplos:
| MensagemDeSucesso                |
| Importação realizada com sucesso |



@Cenario16
@Automatizar
@IntegracaoRDStationCRM
Esquema do Cenario: Desqualificar prospecção no Força de Vendas e sincronizar cadastro como "Contato Feito"
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no RD Station 
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja a qualificar 
Quando clicar "Desqualificar"
E preencher os dados
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemDeSucesso>
E grava Lead na etapa "Contato feito" no RD Station
E grava tag desqualificado no cadastro do RD Station
 
Exemplos:
| Prospeccao | MensagemDeSucesso                     |
| aqs 10     | Prospecção desqualificada com sucesso |



@Cenario17
@Automatizar
@IntegracaoRDStationCRM 
Esquema do Cenario: Estornar Prospecção desqualificada no Força de Vendas e sincronizar registro como "Identificação de interesse" no RD Station
Dado que esteja logado no Força de Vendas Web com usuário funcionário
E esteja logado no RD Station 
E selecionar "Processos"
E selecionar "Prospecção"
E selecionar <Prospeccao>
E esteja a Desqualificada 
Quando clicar "Estornar"
E clicar "Sim"
Entao estorna prospecção
E grava no RD Station Lead na etapa "Identificação de interesse"

Exemplos:
| Prospeccao   | 
| aqs contatos | 



@Cenario18
@Manual
@IntegracaoRDStationCRM
Esquema do Cenario: Criar conta no Força de Vendas e sincronizar no RD Station como contatos na etapa "Apresentação"
Dado  esteja logado com Força de Vendas Web com usuário funcionário
E esteja logado no RD Station 
E selecionar "Processos"
E selecionar "Conta"
Quando clicar em "+Conta"
E preencher os campos disponíveis
E clicar em "Criar"
E preencher os campos disponíveis
E clicar "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>
E cria contato no RD Station na etapa "Apresentação" 

Exemplos:
| MensagemDeSucesso        | 
| Conta criada com sucesso | 



@Cenario19
@Manual
@IntegracaoRDStationCRM
Esquema do Cenario: Criar contato na etapa "Apresentação" no RD Station e sincronizar conta no Força de Vendas
Dado que esteja logado ao Força de Vendas com usuário funcionário 
E esteja logado no RD Station 
Quando criar contato na etapa "Apresentação"
E sincronizar com Força de Vendas
Entao grava conta no Força de Vendas 
E apresenta <MensagemDeSucesso>

Exemplos:
| MensagemDeSucesso                |
| Importação realizada com sucesso |



@Cenario20
@Manual
@IntegracaoRDStationCRM
Esquema do Cenario: Criar Oportunidade para conta no Força de Vendas e sincronizar contato no RD Station na etapa "Apresentação"
Dado que esteja logado ao Força de Vendas com usuário funcionário 
E esteja logado no RD Station 
E selecionar "Processos"
E selecionar <Conta>
Quando clicar em "+Oportunidade"
E preencher os campos disponíveis
E clicar em "Criar"
E preencher os campos disponíveis
E clicar "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>
E cria contato no RD Station na etapa "Apresentação" 

Exemplos:
| Conta       | MensagemDeSucesso               |
| aqs conta 6 | Oportunidade criada com sucesso |



@Cenario21
@Manual
@IntegracaoRDStationCRM 
Esquema do Cenario: Perder oportunidade no Força de Vendas e manter contato na etapa "Apresetnação" no RD Station
Dado que esteja logado ao Força de Vendas com usuário funcionário 
E esteja logado no RD Station 
E selecionar "Processos"
E selecionar "Oportunidade"
E selecionar <Oportunidade>
E esteja com status "Sem Proposta"
Quando clicar "Perdida"
E clicar "Sim"
Entao grava oportunidade como perdida
E apresenta <MensagemDeSucesso>
E contato no RD Station se mantem na etapa "Apresentação"

Exemplos:
| Oportunidade | MensagemDeSucesso                           |
| aqs conta 6  | Perda da oportunidade executado com sucesso |



@Cenario22
@Manual
@IntegracaoRDStationCRM 
Esquema do Cenario: Oportunidade Perdida
Dado que esteja logado ao Força de Vendas com usuário funcionário 
E esteja logado no RD Station 
E selecionar "Processos"
E selecionar "Oportunidade"
E selecionar <Oportunidade>
E esteja com status "Perdida"
Quando clicar "Estornar Perda"
E clicar "Sim"
Entao estorna perda da oportunidade 
E contato no RD Station se mantem na etapa "Apresentação"

Exemplos:
| Oportunidade | 
| aqs conta 6  | 



@Cenario23
@Manual
@IntegracaoRDStationCRM 
Esquema do Cenario: Criar Proposta no Força de Vendas e contato seja sincronizado na etapa "Apresentação" no RD Station
Dado que esteja logado ao Força de Vendas com usuário funcionário 
E esteja logado no RD Station 
E selecionar "Processos"
E selecionar "Proposta"
Quando clicar em "+Proposta"
E preencher os campos disponíveis
E clicar em "Salvar"
E clicar "Produto"
E selecionar <Produto>
E clicar "+Adicionar"
E clicar "Concluir Elaboração"
Entao grava proposta com status "Em elaboração"
E apresenta <MensagemDeSucesso>
E contato no RD Station sincroniza para etapa "Apresentação"

Exemplos:
| Produto                                | MensagemDeSucesso              |
| PG100G -  Acabadora de Concreto PG100G | Proposta criado(a) com sucesso |



@Cenario24
@Manual
@IntegracaoRDStationCRM 
Esquema do Cenario: Aprovar Proposta e sincronizar contato no RD Station para etapa "Proposta Enviada"
Dado que esteja logado ao Força de Vendas com usuário funcionário 
E esteja logado no RD Station 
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
E apresenta <MensagemDeSucesso>
E contato no RD Station sincroniza para etapa "Proposta Enviada"

Exemplos:
| Proposta | MensagemDeSucesso                                                            |
| 5769-02  | Proposta Oportunidade aqs aprovada com sucesso! Clique em Ok para prosseguir |



@Cenario25
@Manual
@IntegracaoRDStationCRM 
Esquema do Cenario: Marcar proposta perdidade no Força de Vendas e sincronizar contato no RD Station na etapa "Apresentação"
Dado que esteja logado ao Força de Vendas com usuário funcionário 
E esteja logado no RD Station 
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja em negociação
Quando clicar "Proposta Perdida"
E preencher os dados
E clicar "Salvar"
Entao grava proposta como perdida
E contato no RD Station sincroniza para etapa "Apresentação"

Exemplos:
| Proposta | 
| 5950-01  | 



@Cenario26
@Manual
@IntegracaoRDStationCRM 
Esquema do Cenario: Estornar Proposta perdida no Força de Vendas e sincronizar contato no RD Station na etapa "Proposta envia"
Dado que esteja logado ao Força de Vendas com usuário funcionário 
E esteja logado no RD Station 
E selecionar "Processos"
E selecionar "Proposta"
E selecionar <Proposta>
E esteja com status "Perdida"
Quando clicar "Estornar Perda"
E clicar "Sim"
Entao estorna perda da proposta 
E contato no RD Station sincroniza para etapa "Proposta Enviada"

Exemplos:
| Proposta | 
| 5950-01  | 