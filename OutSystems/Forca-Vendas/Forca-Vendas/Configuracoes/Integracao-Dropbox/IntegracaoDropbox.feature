#language: pt
#IntegracaoDropbox
#Força de Vendas


Funcionalidade: Configurar integração dropbox
  Como um usuário do Força de Vendas
  Eu quero adicionar configuração do dropbox 
  Para compartilhar dados com a integração


Dado Esteja logado no Força de Vendas 


@Cenario1
@Manual
@IntegracaoDropbox
Esquema do Cenario: Configuração Dropbox 
E selecionar <Empresa>
E selecionar "Configurações"
Quando selecionar "Integração Dropbox"
E inserir <APIKey>
E inserir <APPsecret>
E clicar "Salvar Credênciais"
Entao grava os dados 

Exemplos: 
| Empresa | APPKey          | APPsecret       | 
| Matriz  | 35lwst8pws6f4x7 | hcpoptq0k7g4pti | 



@Cenario2
@Manual
@IntegracaoDropbox
Esquema do Cenario: Gerar autorização 
E selecionar <Empresa>
E selecionar "Configurações"
E esteja com configuração do aplicativo realizada 
Quando clicar "Realizar Autorização"
E clicar "Finalizar Configuração"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos: 
| Empresa | APPKey          | APPsecret       | MensagemDeSucesso              |
| Matriz  | 35lwst8pws6f4x7 | hcpoptq0k7g4pti | Configuração salva com sucesso |



@Cenario3
@Manual
@IntegracaoDropbox
Cenario: Refazer configuração Dropbox 
E selecionar "Configurações"
E selecionar "Integração Dropbox"
Quando clicar "Refazer Configurações"
E clicar "Sim"
Entao abre tela de configuração  