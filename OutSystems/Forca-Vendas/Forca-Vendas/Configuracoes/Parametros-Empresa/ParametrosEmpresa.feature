#language: pt
#ParametrosEmpresas 
#ForcaDeVendas


Funcionalidade: Configuração de parâmetros para o Força de Vendas 
  Como um usuário do Força de Vendas 
  Eu quero configurar os parâmetros de comportamento do Força de Vendas  
  Para utilizar o sistema da forma adequada ao parâmetro 
 

Dado Esteja logado no Força de Vendas 


@Cenario1
@Automatico
@ParametrosEmpresa
Cenario: Configurar valor combustivel 
E esteja logado como funcionário     
E selecionar "configurações"
E selecionar "Parâmetros Empresa"
E selecionar <Empresa>
E estiver na aba "Dados"
Quando preencher <ValorCombustivel>
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemRetorno>

Exemplos: 
| Empresa   | ValorCombustivel | MensagemSalvamento              |
| MATRIZ BH | 5,00             | Informações salvaas com sucesso |



@Cenario2
@Manual
@ParametrosEmpresas
Cenario: Configurar autentique 
E esteja logado como funcionário     
E selecionar "configurações"
E selecionar "Parâmetros Empresa"
E selecionar <Empresa>
E estiver na aba "Dados"
Quando clicar "Integrar Documentos com Autentique"
E preenhcer os dados 
E clicar salvar 
Entao apresenta <MensagemRetorno>

Exemplos: 
| Empresa   | MensagemRetorno                |
| MATRIZ BH | Informações salvas com sucesso |



@Cenario3
@Automatico
@ConfigurarEmail
Cenario: Configurar email
E esteja logado como funcionário     
E selecionar "configurações"
E selecionar "Parâmetros Empresa"
E selecionar <Empresa>
E esteja na aba "Config.Email"
Quando clicar "Editar configurações"
E preenhcer os dados 
E clicar salvar 
Entao apresenta <MensagemRetorno>

Exemplos: 
| Empresa   | MensagemRetorno                  |
| MATRIZ BH | Parêmetros gravados com sucesso! |



@Cenario4
@Automatico
@ParametrosEmpresas
Cenario: Testar configurações 
E esteja logado como funcionário     
E selecionar "configurações"
E selecionar "Parâmetros Empresa"
E selecionar <Empresa>
E esteja na aba "Config.Email"
Quando clicar "Testar configurações"
E clicar "Teste Email"
E preencher <EmailRemetente>
E preencher <EmailDestinatario> 
E clicar enviar 
Entao apresenta <MensagemRetorno>

Exemplos: 
| Empresa   | EmailRemetente                  | EmailDestinatario       | MensagemRetorno            |
| MATRIZ BH | daniel.fioravante@sisloc.com.br | samuel.silva@sisloc.com | Email enviado com sucesso! |



@Cenario5
@Automatico
@ParametrosEmpresas
Cenario: Testar configurações 
E esteja logado como funcionário     
E selecionar "configurações"
E selecionar "Parâmetros Empresa"
E selecionar <Empresa>
E esteja na aba "Config.Email"
Quando clicar "Testar configurações"
E clicar "Teste calendário Outlook"
E preencher <EmailEnvio>
E clicar enviar 
Entao apresenta <MensagemRetorno>

Exemplos: 
| Empresa   | EmailEnvio              | MensagemRetorno            |
| MATRIZ BH | samuel.silva@sisloc.com | Email enviado com sucesso! |



@Cenario6
@Automatico
@ParametrosEmpresas
Cenario: Proposta
E esteja logado como funcionário     
E selecionar "configurações"
E selecionar "Parâmetros Empresa"
E selecionar <Empresa>
Quando clicar  na aba "Proposta"
E preenhcer <TabelaDePrecoLocacao>
E preenhcer <TabelaDePrecoVenda>
E selecionar <ModeloDaProposta>
E preenhcer template
E clicar "Salvar"
Entao apresenta <MensagemRetorno>

Exemplos: 
| Empresa   | TabelaDePrecoLocacao | TabelaDePrecoVenda | ModeloDaProposta | MensagemRetorno           |
| MATRIZ BH | AQS                  | Tabela padrão      | Default Jasper   | Dados salvos com sucesso! |
