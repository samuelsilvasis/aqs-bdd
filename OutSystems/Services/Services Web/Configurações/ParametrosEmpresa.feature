#language: pt
#ParametrosEmpresas 
#ServicesWeb


Funcionalidade: Configuração de parâmetros para o Services
  Como um usuário do Services Web
  Eu quero configurar os parâmetros de compotamento do Services 
  Para utilizar o sistema da forma adequada ao parâmetro 
 

Dado Esteja logado no Services Web 


@Cenario1
@Manual
@ParametrosEmpresasEmail
Esquema do Cenario: Cadastrar documento 
E selecionar <Empresa> 
E clicar "configurações"
E clicar "Parâmetros Empresa"
E estiver na aba "Config.Email"
Quando clicar "Editar Configurações"
E estiver no <Parametro>
E estiver <Configurado>
E preencher dados de envio de email 
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos: 
| Empresa   | Parametro                   | Configurado | MensagemDeSucesso                |
| MATRIZ BH | Enviar via Sisloc Messenger | Marcado     | Parâmetros gravados com sucesso! |
| MATRIZ BH | Enviar via Sisloc Messenger | Desmarcado  | Parâmetros gravados com sucesso! |
| MATRIZ BH | Usar SSL/TLS                | Marcado     | Parâmetros gravados com sucesso! |
| MATRIZ BH | Usar SSL/TLS                | Desmarcado  | Parâmetros gravados com sucesso! |
| MATRIZ BH | Usar credenciais padrão     | Marcado     | Parâmetros gravados com sucesso! |
| MATRIZ BH | Usar credenciais padrão     | Desmarcado  | Parâmetros gravados com sucesso! |



@Cenario2
@Manual
@ParametrosEmpresasEmail
Esquema do Cenario: testar envio email 
E selecionar <Empresa>  
E clicar "configurações"
E clicar "Parâmetros Empresa"
E estiver na aba "Config.Email"
Quando clicar "Testar Configurações"
E esteja na <Aba>
E preencher os dados
E clicar "Enviar"
Entao envia email 
E apresenta <MensagemDeSucesso>

Exemplos: 
| Empresa   | Aba                      | MensagemDeSucesso                            |
| MATRIZ BH | Teste Email              | Email enviado. Verifique a caixa de entrada! |
| MATRIZ BH | Teste Calendário Outlook | Email enviado. Verifique a caixa de entrada! |



@Cenario3
@Automatizar
@ParametrosEmpresasServices
Esquema do Cenario: Parâmetros Autentique
E selecionar <Empresa>
E selecionar "Configuração"
E selecionar "Parâmetros Empresa"
E esteja na aba "Services"
E clicar em "Ações" em Parâmetros Autentique
E <Configurar> a opção "Integrar Documentos com Autentique"
Quando selecionar <Parametro>
E <Preencher> parâmetro 
E clicar em "Salvar"
Entao grava os dados 
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa   | Configurar | Parametro        | Preencher                                                        | MensagemDeSucesso      |
| MATRIZ BH | Marcado    | Token Autentique | 90d7ebbe8fa0624b384c72d685048373e81f678d1ec185ee4f09defadd9d2d6b | Parâmetros atualizados |
| MATRIZ BH | Marcado    | Email Autentique | rodrigo.ferreira@sisloc.com.br                                   | Parâmetros atualizados |
| MATRIZ BH | Desmarcado | -                | -                                                                | Parâmetros atualizados |



@Cenario4
@Automatizar
@ParametrosEmpresasServices
Esquema do Cenario: Parâmetros Assinatura eletrônica Checklist
E selecionar <Empresa>
E selecionar "Configuração"
E selecionar "Parâmetros Empresa"
E esteja na aba "Services"
E clicar em "Ações" em Assinatura eletrônica
Quando <Configurar> a opção "assinatura eletrônica Checklist"
E selecionar <Tipo>
E preencher <Quantidade>
E clicar em "Salvar"
Entao grava os dados 
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa   | Configurar | Tipo                                                     | Quantidade | MensagemDeSucesso      |
| MATRIZ BH | Marcado    | Assinatura eletrônica Checklist de Equipamento           | 1          | Parâmetros atualizados |
| MATRIZ BH | Marcado    | Assinatura eletrônica checklist Operacional de Devolução | 1          | Parâmetros atualizados |
| MATRIZ BH | Desmarcado | -                                                        | -          | Parâmetros atualizados |



@Cenario5
@Automatizar
@ParametrosEmpresasServices
Esquema do Cenario: Parâmetros Assinatura eletrônica Remessa ou Devolução
E selecionar <Empresa>
E selecionar "Configuração"
E selecionar "Parâmetros Empresa"
E esteja na aba "Services"
E clicar em "Ações" em Assinatura eletrônica
Quando <Configurar> o <Parametro>
E preencher <Quantidade>
E clicar em "Salvar"
Entao grava os dados 
E apresenta a <MensagemDeSucesso>

Exemplos:
| Empresa   | Configurar | Parametro                       | Quantidade | MensagemDeSucesso      |
| MATRIZ BH | Marcado    | Assinatura eletrônica Remessa   | 1          | Parâmetros atualizados |
| MATRIZ BH | Desmarcado | Assinatura eletrônica Remessa   | -          | Parâmetros atualizados |
| MATRIZ BH | Marcado    | Assinatura eletrônica Devolução | 2          | Parâmetros atualizados |
| MATRIZ BH | Desmarcado | Assinatura eletrônica Devolução | -          | Parâmetros atualizados |



@Cenario6
@Automatizar
@ParametrosEmpresasServices
Esquema do Cenario: Parâmetros Whatsapp
E selecionar <Empresa>
E selecionar "Configuração"
E selecionar "Parâmetros Empresa"
E esteja na aba "Services"
E clicar em "Ações" em "Notificações WhatsApp"
Quando <Configurar> a opção "Notificar os clientes sobre a rota por WhatsApp"
E preencher <Numero>
E <Selecionar> o <Parametro>
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos: 
| Empresa   | Configurar | Numero      | Selecionar | Parametro                                          | MensagemDeSucesso      |
| MATRIZ BH | Marcado    | 31989897878 | Marcado    | Notificar os clientes sobre a atividade de remessa | Parâmetros atualizados |
| MATRIZ BH | -          | -           | -          | -                                                  | Parâmetros atualizados |



@Cenario7
@Automatizar
@ParametrosEmpresasServices
Esquema do Cenario: Textos dos parâmetros Whatsapp
E selecionar <Empresa>
E selecionar "Configuração"
E selecionar "Parâmetros Empresa"
E esteja na aba "Services"
E clicar em "Ações" em "Notificações WhatsApp"
E esteja marcado a opção "Notificar os clientes sobre a rota por WhatsApp"
E esteja com <Numero> preenchido
Quando marcar o <Parametro>
E preencher <Texto>
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos: 
| Empresa   | Numero      | Parametro                                          | Texto                                             | MensagemDeSucesso      |
| MATRIZ BH | 31989897878 | Notificar os clientes sobre a atividade de remessa | Modelo mensagem WhatsApp motorista está a caminho | Parâmetros atualizados |



@Cenario7
@Automatizar
@ParametrosEmpresasServices
Esquema do Cenario: Outros parâmetros Services
E selecionar <Empresa>
E selecionar "Configuração"
E selecionar "Parâmetros Empresa"
E esteja na aba "Services"
Quando clicar "Ações" em "Outros"
E <Configurar> o <Parametro> 
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos: 
| Empresa   | Configurar | Parametro                                  | MensagemDeSucesso      |
| MATRIZ BH | Marcado    | Realizar levantamento pelo Services Mobile | Parâmetros atualizados |
