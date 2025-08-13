#language: pt
#ControleDeAssinatura
#ForcaDeVendasWeb


Funcionalidade: Exibe e controla a assinatura dos documentos pelo Autentique.
  Como um usuário do Forca de Vendas Web 
  Eu quero gerenciar as assinaturas 
  Para utiliza-las nas validações de processos do sistema  


Dado  esteja logado com Força de Vendas Web com usuário funcionário


@Cenario1
@Automatizar
@ControleDeAssinatura
Esquema do Cenario: Cadastrar testemunhas  
E selecionar "Processos"
E selecionar "Controle de Assinatura"
Quando clicar em "Cadastrar Testemunhas"
E preencher os campos disponíveis
E clicar em "Salvar"
Entao grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| MensagemDeSucesso             |
| Testemunha criada com sucesso |



@Cenario2
@Automatizar
@ControleDeAssinatura
Esquema do Cenario: Informar as partes
E selecionar "Processos"
E selecionar "Controle de Assinatura"
E selecionar <Documento>
E Documento esteja com <Status>
E selecionar "Seta"
Quando clicar "Informar as partes"
E clicar "+ Signatário/Testemunha"
E preencher os dados 
E marcar <Parametro>
E clicar "Salvar"
Então grava os dados 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Documento | Status      | Parametro  | MensagemDeSucesso            |
| 001751-01 | Não enviado | Signatário | Signatário salvo com sucesso |



@Cenario3
@Automatizar
@ControleDeAssinatura
Esquema do Cenario: Editar partes informadas
E selecionar "Processos"
E selecionar "Controle de Assinatura"
E selecionar <Documento>
E Documento esteja com <Status>
E selecionar "Seta"
E selecionar "Informar as partes"
E tenha registros 
Quando clicar "Editar" no <Registro>
E preencher os dados 
E marcar <Parametro>
E clicar "Salvar"
Então grava os dados 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Documento | Status      | Registro                   | Parametro  | MensagemDeSucesso            |
| 001751-01 | Não enviado | samuel.silva@sisloc.com.br | Signatário | Signatário salvo com sucesso |



@Cenario4
@Automatizar
@ControleDeAssinatura
Esquema do Cenario: Excluir partes informadas
E selecionar "Processos"
E selecionar "Controle de Assinatura"
E selecionar <Documento>
E Documento esteja com <Status>
E selecionar "Seta"
E selecionar "Informar as partes"
E tenha registros 
Quando clicar "Excluir" no <Registro>
E clicar "Sim"
Então exclui os dados 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Documento | Status      | Registro                   | MensagemDeSucesso               |
| 001751-01 | Não enviado | samuel.silva@sisloc.com.br | Signatário excluído com sucesso |



@Cenario5
@Automatizar
@ControleDeAssinatura
Esquema do Cenario: Enviar e assinar documento
E selecionar "Processos"
E selecionar "Controle de Assinatura"
E selecionar <Documento>
E Documento esteja com <Status>
E selecionar "Seta"
Quando clicar em "Enviar e Assinar"
Então envia documento para email vinculado
E grava <NovoStatus>
E apresenta <MensagemDeSucesso>

Exemplos:
| Documento | MensagemDeSucesso                        | Status      | NovoStatus |
| 001751-01 | Documento enviado e assinado com sucesso | Não Enviado | Aguardando |



@Cenario6
@Automatizar
@ControleDeAssinatura
Esquema do Cenario: Assinar documento
E selecionar "Processos"
E selecionar "Controle de Assinatura"
E selecionar <Documento>
E Documento esteja com <Status>
E selecionar "Seta"
Quando clicar em "Addinar documento"
Então assina documento 
E grava <NovoStatus>
E apresenta <MensagemDeSucesso>

Exemplos:
| Documento | MensagemDeSucesso              | Status     | NovoStatus |
| 001751-01 | Documento assinado com sucesso | Aguardando | Enviado    |



@Cenario7
@Automatizar
@ControleDeAssinatura
Esquema do Cenario: Sincornizar documento 
E selecionar "Processos"
E selecionar "Controle de Assinatura"
E selecionar <Documento>
Quando clicar em "Sincronizar Documento"
Então sincroniza documento com Autentique
E apresenta <MensagemDeSucesso>

Exemplos:
| Documento | MensagemDeSucesso                                                                                    |
| 001687-01 | Status Documento 001687 - 01: Aguardando rafael.barros@sisloc.com.br Assinou em: 02/04/2024 15:36:35 |



@Cenario8
@Automatizar
@ControleDeAssinatura
Esquema do Cenario: Imprimir documento
E selecionar "Processos"
E selecionar "Controle de Assinatura"
E selecionar <Documento>
Quando clicar em "Imprimir Documento"
Então abre documento para impressão

Exemplos:
| Documento |
| 001687-01 |



@Cenario9
@Automatizar
@ControleDeAssinatura
Esquema do Cenario: Excluir Documento
E selecionar "Processos"
E selecionar "Controle de Assinatura"
E selecionar <Documento>
Quando clicar em "Excluir Documento"
E clicar "Sim"
Então exclui documento 
E apresenta <MensagemDeSucesso>

Exemplos:
| Documento | MensagemDeSucesso              |
| 001687-01 | Documento excluído com sucesso |



@Cenario10
@Automatizar
@ControleDeAssinatura
Esquema do Cenario: Excluir Documento sem sincronia com Autentique 
E não esteja sincornizado com Autentique
E selecionar "Processos"
E selecionar "Controle de Assinatura"
E selecionar <Documento>
Quando clicar em "Excluir Documento"
E clicar "Sim"
Então não exclui documento 
E apresenta <MensagemDeRetorno>

Exemplos:
| Documento | MensagemDeRetorno                                                                                         |
| 001687-01 | Ocorreu um erro ao remover o documento do autentique. Sincronize o documento e tente novamente novamente. |



@Cenario11
@Automatizar
@ControleDeAssinatura
Esquema do Cenario: Enviar documentos selecionados 
E selecionar "Processos"
E selecionar "Controle de Assinatura"
E selecionar <Documentos>
Quando clicar em "Enviar documentos selecionados"
Então envia documentos 
E apresenta <MensagemDeSucesso>

Exemplos:
| Documento           | MensagemDeSucesso              |
| 001687-01,001672-01 | Processo concluído com sucesso |


@Cenario12
@Automatizar
@ControleDeAssinatura
Esquema do Cenario: Sincornizar documentos selecionados
E selecionar "Processos"
E selecionar "Controle de Assinatura"
E selecionar <Documentos>
Quando clicar em "Sincornizar documentos selecionados"
Então sincroniza documentos 
E apresenta <MensagemDeSucesso>

Exemplos:
| Documento           | MensagemDeSucesso              |
| 001687-01,001672-01 | Processo concluído com sucesso |



@Cenario13
@Automatizar
@ControleDeAssinatura
Esquema do Cenario: Assinar documentos selecionados   
E selecionar "Processos"
E selecionar "Controle de Assinatura"
E selecionar <Documentos>
Quando clicar em "Assinar documentos selecionados"
Então assina os documentos selecionados
E apresenta <MensagemDeSucesso>

Exemplos:
| Documento           | MensagemDeSucesso              |
| 001687-01,001672-01 | Processo concluído com sucesso |



@Cenario14
@Automatizar
@ControleDeAssinatura
Esquema do Cenario: Gerar URL de envio do webhook
E selecionar "Processos"
E selecionar "Controle de Assinatura"
E selecionar <Documentos>
Quando clicar em "Gerar URL de envio do webhook"
Então abre tela com URL do webhook

Exemplos:
| Documento           | 
| 001687-01,001672-01 | 



@Cenario15
@Automatizar
@ControleDeAssinatura
Cenario: Pesquisar um documento
E selecionar "Processos"
E selecionar "Controle de Assinatura"
Quando inserir pesquisa
E clicar na "Lupa"
Entao exibe dados pesquisados



@Cenario16
@Automatizar
@ControleDeAssinatura
Cenario: Atualizar listagem de documentos
E selecionar "Processos"
E selecionar "Controle de Assinatura"
Quando clicar "Limpar resultados"
Entao limpa listagem de documentos



@Cenario17
@Automatizar
@ControleDeAssinatura
Cenario: Filtrar documento
E selecionar "Processos"
E selecionar "Controle de Assinatura"
Quando clicar "Filtros"
E preencher os campos 
E clicar "Filtrar"
Entao exibe dados filtrados  

