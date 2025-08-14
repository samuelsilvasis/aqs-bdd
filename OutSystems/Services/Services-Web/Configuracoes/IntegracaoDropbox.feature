#language: pt
#IntegracaoDropbox
#ServicesWeb


Funcionalidade: Configurar integração dropbox
  Como um usuário do Services Web
  Eu quero adicionar configurar ção do dropbox 
  Para compartilhar dados com a integração


Dado Esteja logado no Services Web 


@Cenario1
@Manual
@IntegracaoDropbox
Esquema do Cenario: Configuração Dropbox 
E selecionar "Configurações"
Quando selecionar "Integração Dropbox"
E inserir <APIKey>
E inserir <APPsecret>
E clicar "Salvar Credênciais"
Entao grava os dados 



@Cenario2
@Manual
@IntegracaoDropbox
Esquema do Cenario: Autorização Dropbox 
E selecionar "Configurações"
E selecionar "Integração Dropbox"
E esteja com  <APIKey>
E esteja com  <APPsecret>
Quando inserir  <AcessCode>
E clicar "Finalizar Configuração"
Entao grava os dados 
E gera <TokenAcesso>


@Cenario3
@Manual
@IntegracaoDropbox
Cenario: Refazer configuração Dropbox 
E selecionar "Configurações"
E selecionar "Integração Dropbox"
Quando clicar "Refazer Configurações"
E clicar "Sim"
Entao abre tela de configuração  

