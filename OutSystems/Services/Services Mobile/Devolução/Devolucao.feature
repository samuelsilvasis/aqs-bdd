#language: pt
#Devolucao
#ServicesMobile


Funcionalidade: Gerenciar devolução de equipamentos locados
  Como um usuário do Services Mobile 
  Eu quero gerenciar a devolução dos equipamentos de locação 
  Para controlar a locação dos equipamentos 


Dado esteja logado no Services Mobile 


@Cenario1
@Automatizar
@AbrirDevolucao
Esquema do Cenario: Abrir devolucao 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E selecionar "Devolucao"
Quando clicar <Devolucao>
Então exibe os detalhes 
E exibe os equipamentos 

Exemplos: 
| Empresa | Devolucao |
| Matriz  | 004860-02 |



@Cenario2 
@Automatizar
@ListarDevolucoes
Esquema do Cenario: Listar devolucoes por cliente 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
Quando clicar em "Ir para listagem"
Entao apresenta listagem das devolucoes agupadas por cliente

Exemplos: 
| Empresa | 
| Matriz  |



@Cenario3
@Automatizar
@CheckInDevolucao
Esquema do Cenario: Realizar check-In na devolucao do equipamento 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar em <Devolucao> 
E esteja com <Status>
Quando clicar em "Check-In"
E clicar em "CONFIRMAR"
Entao grava os dados 
E apresenta <MensagemDeSucesso> 

Exemplos: 
| Empresa | Devolucao | Status   | MensagemDeSucesso              |
| Matriz  | 4860-02   | Pendente | Check-In realizado com sucesso |



@Cenario4
@Automatizar
@CancelarCheckInDevolucao
Esquema do Cenario: Cancelar check-In na devolucao do equipamento 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar em <Devolucao> 
E esteja com <Status>
E clicar em "Check-In"
Quando clicar em "CANCELAR"
Entao cancela o check-in

Exemplos: 
| Empresa | Status   |Devolucao |
| Matriz  | Pendente |4860-02   |



@Cenario5
@Automatizar 
@EstornoCheckInDevolucao
Esquema do Cenario: Fazer estorno do check-in da devolucao
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar em <Devolucao> 
E esteja com <Status>
E clicar em "Check-In"
E clicar em "CONFIRMAR"
Quando clicar em "Estornar Check-In"
E clicar em "Confirmar"
Entao grava os dados 
E exibe <MensagemDeSucesso> 

Exemplos: 
| Empresa | Devolucao | Status       | MensagemDeSucesso                         |
| Matriz  | 4860-02   | Em andamento | Estorno do check-In realizado com sucesso |



@Cenario6
@Automatizar
@CancelarEstornocheckinDevolucao
Esquema do Cenario: Cancelar estonro do check-In na devolucao
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar em <Devolucao> 
E esteja com <Status>
E clicar em "Check-In"
Quando clicar em "Estornar Check-In"
E clicar em "CANCELAR" 
Entao mantem os dados sem alteração  

Exemplos: 
| Empresa | Status       | Devolucao |
| Matriz  | Em andamento | 4860-02   | 



@Cenario7
@Automatizar
@CheckOutDevolucao
Esquema do Cenario: Realizar check-out da devolucao 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar em <Devolucao> 
E esteja com <Status>
Quando clicar em "Check-Out"
E clicar em "Check-out"
E preenche os dados
E clicar em "CONFIRMAR"
Entao grava os dados 
E apresenta <MensagemDeSucesso> 

Exemplos: 
| Empresa | Devolucao | Status       | MensagemDeSucesso               |
| Matriz  | 4860-02   | Em andamento | Check-Out realizado com sucesso |



@Cenario8
@Automatizar 
@EstornoCheckOutDevolucao
Esquema do Cenario: Fazer estorno do check-out da devolucao
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar em <Devolucao> 
E esteja com <Status>
Quando clicar em "Estornar Check-Out"
E clicar em "Confirmar"
Entao grava os dados 
E exibe <MensagemDeSucesso> 

Exemplos: 
| Empresa | Devolucao | Status    | MensagemDeSucesso                          |
| Matriz  | 4860-02   | Concluído | Estorno do check-Out realizado com sucesso |

                                                                     
                                                                 
@Cenario9
@Automatizar 
@CancelarEstornoCheckOutDevolucao
Esquema do Cenario: Fazer estorno do check-out da devolucao
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar em <Devolucao> 
E esteja com <Status>
Quando clicar em "Estornar Check-Out"
E clicar em "Cancelar"
Entao não altera os dados 

Exemplos: 
| Empresa | Status    | Devolucao |
| Matriz  | Concluído | 4860-02   |



@Cenario10
@Automatizar 
@DevolucaoRota 
Esquema do Cenario: Executar devolucao com rota 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar em <Devolucao> 
E <Devolucao> tenha rota
E clicar em "Ir Agora"
E clicar em "Check In"
Quando clicar em "Abrir Atividade"
Entao abre <DevolucaoAtividade> 

Exemplos: 
| Empresa | Devolucao | DevolucaoAtividade |
| Matriz  | 4860-01   | 4860-01            |



@Cenario11
@Automatizar
@DevolucaoOffline
Esquema do Cenario: Executar devolucao offline  
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E esteja no modo offline 
Quando clicar em "Devolucao"
Entao apresenta <MensagemDeRetorno> 

Exemplos: 
| Empresa | MensagemDeRetorno               |
| Matriz  | Módulo disponível apenas online |



@Cenario12
@Automatizar
@DevolucaoOfflineRota
Esquema do Cenario: Executar devolucao offline com rota  
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E esteja no modo offline 
E tenha rota 
E <Devolucao> tenha rota
E clicar em "Ir Agora"
E clicar em "Check In"
Quando clicar em "Abrir Atividade"
Entao abre atividade da remessa 
E apresenta dados da <DevolucaoRota1>

Exemplos: 
| Empresa | Devolucao | DevolucaoRota1 |
| Matriz  | 4860-02   | 4860-02        |



@Cenario13
@Manual
@BaixaComprovante
Esquema do Cenario: Baixar comprovante de entrega 
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Devolucao> 
E e clicar em "+"
Quando clicar em "Baixar Comprovante de Entrega"
E clicar em "Modelo"
E seleciona modelo
E clicar em "Baixar" 
Entao  é baixado arquivo de comprovante 
E abre local do arquivo

Exemplos:
| Empresa | Devolucao |
| Matiz   | 4860-02   |



@Cenario14
@Manual
@BaixaComprovanteOffline
Esquema do Cenario: Baixar comprovante de entrega offline
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E esteja no modo offline
E clicar em <Devolucao> 
E e clicar em "+"
Quando clicar em "Baixar Comprovante de Entrega"
E clicar em "Modelo"
E seleciona modelo
E clicar em "Baixar" 
Entao  é exibido <MensagemDeSucesso>

Exemplos:
| Empresa | Devolucao | MensagemDeSucesso                     |
| Matiz   | 4860-02   | Não é possível baixar no modo offline |



@Cenario15
@Automatizar
@FecharBaixaComprovante
Esquema do Cenario: Fechar download do comprovante de entrega 
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Devolucao> 
E e clicar em "+"
E clicar em "Baixar Comprovante de Entrega"
Quando clicar em "Fechar"
Entao  é retornado para tela de função.

Exemplos:
| Empresa | Devolucao |
| Matiz   | 4860-02   |



@Cenario16
@Manual
@EnviarEmailDevolucao
Esquema do Cenario: Enviar email pela devolucao 
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Devolucao> 
E e clicar em "+"
Quando clicar em "Enviar E-mail"
E preencher os campos 
E clicar "Enviar"
Entao email é enviado 

Exemplos:
| Empresa | Devolucao |
| Matiz   | 4860-02   |



@Cenario17
@Manual
@EnviarEmailDevolucaoOffline
Esquema do Cenario: Enviar email pela devolucao em modo offline 
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E esteja no modo offline
E clicar em <Devolucao> 
E e clicar em "+"
Quando clicar em "Enviar E-mail"
E preencher os campos 
E clicar "Enviar"
Entao email não é enviado 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Devolucao | MensagemDeSucesso               |
| Matiz   | 4860-02   | Não foi possível enviar o emial |



@Cenario18
@Manual
@FecharEnvioEmailDevolucao
Esquema do Cenario: Fechar envio email pela devolucao
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Devolucao> 
E e clicar em "+"
E clicar em "Enviar E-mail"
Quando clicar em "Fechar"  
Entao envio de email é fechado 

Exemplos:
| Empresa | Devolucao |
| Matiz   | 4860-02   |



@Cenario19
@Automatizar
@OcorrenciaDevolucao
Esquema do Cenario: Fazer ocorrência na devolucão
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Devolucao> 
E e clicar em "+"
Quando clicar em "Ocorrência(s)"
E clicar em "Nova Ocorrência"
E preencher os dados
E clicar em "Salvar"  
Entao  Ocorrência é salva 
E exibe <MensagemDeSucesso>

Exemplos:
| Empresa | Devolucao | MensagemDeSucesso                       |
| Matiz   | 4860-02   | Ocorrência "Teste" inserida com sucesso |



@Cenario20
@Automatizar
@FecharOcorrenciaDevolucao
Esquema do Cenario: Fechar ocorrência na devolucao 
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Devolucao> 
E e clicar em "+"
E clicar em "Ocorrência(s)"
Quando clicar em "Fechar"  
Entao Ocorrência é fechada  

Exemplos:
| Empresa | Devolucao |
| Matiz   | 4860-02   |



@Cenario21
@Automatizar
@ExcluirOcorrenciaDevolucao
Esquema do Cenario: Excluir ocorrência na devolucao
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Devolucao> 
E e clicar em "+"
E clicar em "Ocorrência(s)"
Quando clicar na "Lixeira"  
E clicar em "CONFIRMAR"
Entao ocorrência é excluída
E apresenta <MensagemDeSucesso>

Exemplos:
| Empresa | Devolucao | MensagemDeSucesso               |
| Matiz   | 4860-02   | Ocorrência excluída com sucesso |



@Cenario22
@Manual
@InserirFotoDevolucao
Esquema do Cenario: Inserir foto na devolucao
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Devolucao>
E <Devolucao> esteja com situação "Em Andamento"
E clicar em "Fotos"
E clicar em "Imagem"
Quando clicar em "Capture"
Entao foto é capturada 
E exibe <MensagemDeSucesso> 

Exemplos:
| Empresa | Devolucao | MensagemDeSucesso          |
| Matriz  | 4860-02   | Imagem Anexada com sucesso |



@Cenario23
@Manual
@InserirFotoDevolucaoFrontal
Esquema do Cenario: Inserir foto na devolução com câmera frontal
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Remessa>
E <Remessa> esteja com situação "Em Andamento"
E clicar em "Fotos"
E clicar em "Imagem"
E clicar em "Reverter"
Quando clicar em "Capture"
Entao foto é capturada 
E exibe <MensagemDeSucesso> 

Exemplos:
| Empresa | Devolucao | MensagemDeSucesso          |
| Matriz  | 4860-02   | Imagem Anexada com sucesso |



@Cenario24
@Manual
@FecharCameraDevolucao 
Esquema do Cenario: Inserir foto na devolução
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Devolucao>
E <Devolucao> esteja com situação "Em Andamento"
E clicar em "Fotos"
E clicar em "Imagem"
Quando clicar em "Voltar"
Entao câmera é encerrada 
E retorna para tela das fotos anexadas 

Exemplos:
| Empresa | Devolucao |
| Matriz  | 4860-02   | 



@Cenario25
@Automatizar
@ExcluirFotoDevolucao
Esquema do Cenario: Excluir foto na devolução 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Devolucao>
E clicar em "Fotos"
E clicar sobre a "Imagem"
Quando clicar na "Lixeira"
E clicar em "CONFIRMAR"
Entao Imagem é excluída
E exibe <MensagemDeSucesso> 

Exemplos:
| Empresa | Devolucao | MensagemDeSucesso           |
| Matriz  | 4860-02   | Imagem excluída com sucesso |



@Cenario26
@Automatizar
@CancelarExclusaoFotoRemessa 
Esquema do Cenario: Cancelar exclusão de foto na devolução 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Remessa>
E clicar em "Fotos"
E clicar sobre a "Imagem"
E clicar na "Lixeira"
Quando clicar em "CANCELAR"
Entao Imagem não é excluída

Exemplos:
| Empresa | Remessa | 
| Matriz  | 4860-03 | 



@Cenario27
@Manual
@InserirFotoRemessaOffline
Esquema do Cenario: Inserir foto na devolução
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E esteja no modo offline
E clicar na <Remessa>
E <Remessa> esteja com situação "Em Andamento"
E clicar em "Fotos"
E clicar em "Imagem"
Quando clicar em "Capture"
Entao foto é capturada 
E exibe <MensagemDeSucesso> 

Exemplos:
| Empresa | Remessa | MensagemDeSucesso          |
| Matriz  | 4860-03 | Imagem Anexada com sucesso |



@Cenario28
@Automatizar
@ExcluirFotoRemessaOffline 
Esquema do Cenario: Excluir foto na devolução 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E esteja no modo offline 
E clicar na <Remessa>
E clicar em "Fotos"
E clicar sobre a "Imagem"
Quando clicar na "Lixeira"
E clicar em "CONFIRMAR"
Entao Imagem é excluída
E exibe <MensagemDeSucesso> 

Exemplos:
| Empresa | Remessa | MensagemDeSucesso           |
| Matriz  | 4860-03 | Imagem excluída com sucesso |



@Cenario29
@Manual
@ArquivosFotoDevolucao
Esquema do Cenario: Inserir foto em arquivos na devolucao
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Devolucao> 
E e clicar em "Arquivos"
Quando clicar em "Câmera"
E capturar foto
E clicar em "Ok" 
Entao imagem é anexada na devolucao 

Exemplos:
| Empresa | Devolucao |
| Matiz   | 4860-02   |



@Cenario30
@Manual
@FecharArquivosFotoDevolucao 
Esquema do Cenario: Fechar camera em arquivos da devolucao
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Devolucao> 
E e clicar em "Arquivos"
E clicar em "Câmera"
E capturar foto
E clicar em "Repetir"
Quando clicar para voltar 
Entao deve ser retornado para listagem dos arquivos 

Exemplos:
| Empresa | Devolucao |
| Matiz   | 4860-02   |



@Cenario31
@Manual
@ArquivosVideoDevolucao 
Esquema do Cenario: Inserir vídeo em arquivos na devolucao
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Devolucao> 
E e clicar em "Arquivos"
Quando clicar em "Filmadora"
E capturar vídeo
E clicar em "Ok" 
Entao vídeo é anexado na devolucao
E apresenta <MensagemDeSucesso>

Exemplos:
| Empresa | Devolucao | MensagemDeSucesso           |
| Matiz   | 4860-02   | Arquivo anexado com sucesso |



@Cenario32
@Manual
@FecharArquivosVideoDevolucao
Esquema do Cenario: Fechar filmadora em arquivos da devolucao
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Devolucao> 
E e clicar em "Arquivos"
E clicar em "Filmadora"
E capturar vídeo 
E clicar em "Repetir"
Quando clicar para voltar 
Entao deve ser retornado para listagem dos arquivos 

Exemplos:
| Empresa | Devolucao |
| Matiz   | 4860-02   |



@Cenario33
@Automatizar
@ExcluirArquivosDevolucao
Esquema do Cenario: Fechar filmadora em arquivos da devolucao
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Devolucao> 
E e clicar em "Arquivos"
Quando clicar na "Lixeira" 
E clicar em "Confirmar" 
Entao imagem é excluída 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Devolucao | MensagemDeSucesso            |
| Matiz   | 4860-02   | Arquivo excluído com sucesso |



@Cenario34
@Automatizar
@CancelarExclusaoArquivosDevolucao 
Esquema do Cenario: Fechar filmadora em arquivos da devolucao
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Devolucao> 
E e clicar em "Arquivos"
Quando clicar na "Lixeira" 
E clicar em "CANCELAR" 
Entao imagem não é excluída 

Exemplos:
| Empresa | Devolucao |
| Matiz   | 4860-02   |



@Cenario35
@Manual
@ArquivosFotoDevolucaoOffline  
Esquema do Cenario: Inserir foto em arquivos na devolucao
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E esteja no modo offline
E clicar em <Devolucao> 
E e clicar em "Arquivos"
Quando clicar em "Câmera"
E capturar foto
E clicar em "Ok" 
Entao imagem é anexada na devolucao 
E apresenta <MensagemDeSucesso>

Exemplos:
| Empresa | Devolucao | MensagemDeSucesso           |
| Matiz   | 4860-02   | Arquivo anexado com sucesso |



@Cenario36
@Automatizar
@ExcluirArquivosDevolucaoOffline
Esquema do Cenario: Fechar filmadora em arquivos da devolucão
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E esteja no modo offline
E clicar em <Devolucao> 
E e clicar em "Arquivos"
Quando clicar na "Lixeira" 
E clicar em "Confirmar" 
Entao imagem é excluída 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Devolucao | MensagemDeSucesso            |
| Matiz   | 4860-02   | Arquivo excluído com sucesso |



@Cenario37
@Automatizar
@DevolucaoRecepcao
Esquema do Cenario: Selecionar equipamento Patrimoniado 
E esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar "Devolução"
Quando clicar "Recepção de equipamentos" 
E clicar em "Patrimoniado"
E inserir <Pesquisa>
E clicar <Ficha> 
Entao exibe equipamentos liberados para devolução 

Exemplos:
| Empresa | Pesquisa | Ficha   |
| Matiz   | 4962     | 4962-01 |



@Cenario38
@Automatizar
@DevolucaoRecepcao
Esquema do Cenario: Selecionar equipamento Patrimoniado pelo BarCode/QrCode
E esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar "Devolução"
Quando clicar "Recepção de equipamentos" 
E clicar em "Patrimoniado"
E clicar "BarCode/QrCode"
E capturar imagem 
Entao exibe <Ficha> E equipamentos liberados para devolucão

Exemplos:
| Empresa | Ficha   |
| Matiz   | 4962-01 |



@Cenario39
@Automatizar
@DevolucaoRecepcao
Esquema do Cenario: Selecionar equipamento não Patrimoniado 
E esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar "Devolução"
Quando clicar "Recepção de equipamentos" 
E clicar em "Não Patrimoniado"
E inserir <Ficha>
E inserir <Cliente>
E inserir <PeriodoDe>
E inserir <PeriodoAte>
E inserir <Descricao>
E clicar "Filtrar"
Entao exibe equipamentos liberados para devolução 

Exemplos:
| Empresa | Ficha   | Cliente   | PeriodoDe  | PeriodoAte | Descricao             |
| Matiz   | 4962-01 | aqs conta | 20/04/2024 | 20/05/2024 | Acabadora de Concreto |



@Cenario40
@Automatizar
@DevolucaoRecepcao
Esquema do Cenario: Selecionar Rotas na Devolução
E esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar "Devolução"
Quando clicar "Devolução Rotas" 
E clicar <Devolucao>
Entao exibe devolução no Rotas 

Exemplos:
| Empresa | Devolucao |
| Matiz   | 4962-01   |



@Cenario41
@Automatizar
@DevolucaoRecepcao
Esquema do Cenario: Devolução Operacional fazer recepção de equipamento patrimoniado previamente cadastrado
E esteja logado com usuário funcionário
E selecionar <Empresa>
E esteja com devolução criada no Sisloc para <Equipamento>
E selecionar "Devolução"
E selecionar "Devolução Operacional" 
E selecinar "Patrimoniado"
E clicar "+"
Quando inserir <Pesquisa>
Entao vincula equipamento na devolução 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento           | Pesquisa | MensagemDeSucesso            |
| Matiz   | Acabadora de Concreto | PG-30    | Devolução criada com Sucesso |



@Cenario42
@Automatizar
@DevolucaoRecepcao
Esquema do Cenario: Fazer recepção de equipamento patrimoniado 
E esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar "Devolução"
E selecionar "Devolução Operacional" 
E selecinar "Patrimoniado"
E clicar "+"
Quando inserir <Pesquisa>
E clicar "Sim"
E inserir <Quantidade> 
E clicar "Finalizar"
Entao cria devolucão para <Equipamento>  
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Quantidade | Pesquisa | Equipamento           | MensagemDeSucesso            |
| Matiz   | 1          | PG-30    | Acabadora de Concreto | Devolução criada com Sucesso |



@Cenario43
@Automatizar
@DevolucaoRecepcao
Esquema do Cenario: Fazer recepção de equipamento não patrimoniado com devolução previamente criada  
E esteja logado com usuário funcionário
E selecionar <Empresa>
E esteja com devolucão criada no Sisloc para <Equipamento>
E selecionar "Devolução"
E selecionar "Devolução Operacional" 
E selecinar "Não Patrimoniado"
E clicar "+"
Quando inserir <Pesquisa>
Entao vincula equipamento na devolução
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento           | Pesquisa | Quantidade | MensagemDeSucesso            |
| Matiz   | Acabadora de Concreto | PG-30    | 1          | Devolução criada com Sucesso |



@Cenario44
@Automatizar
@DevolucaoRecepcao
Esquema do Cenario: Fazer recepção de equipamento não patrimoniado   
E esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar "Devolução"
E selecionar "Devolução Operacional" 
E selecinar "Não Patrimoniado"
E clicar "+"
Quando inserir <Pesquisa>
E clicar "Sim"
E inserir <Quantidade>
E clicar "Finalizar"
Entao cria devolução para equipamento 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento           | Pesquisa | Quantidade | MensagemDeSucesso            |
| Matiz   | Acabadora de Concreto | PG-30    | 1          | Devolução criada com Sucesso |



@Cenario45
@Automatizar
@DevolucaoRecepcao
Esquema do Cenario: Aprovar Devolução  
E esteja logado com usuário funcionário
E selecionar <Empresa>
E esteja com <Equipamento> selecionado 
E esteja com <Status>
Quando clicar "Aprovar Devolução"
Entao aprova devolução  
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento           | Status        | MensagemDeSucesso              |
| Matiz   | Acabadora de Concreto | Ag. devolução | Devolução aprovada com Sucesso |



@Cenario46
@Automatizar
@DevolucaoRecepcao
Esquema do Cenario: Estornar aprovação da devolução  
E esteja logado com usuário funcionário
E selecionar <Empresa>
E esteja com <Equipamento> selecionado 
E esteja com <Status>
Quando clicar "Estornar aprovação"
Entao estorna aprovação da devolução  
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento           | Status        | MensagemDeSucesso                          |
| Matiz   | Acabadora de Concreto | Ag. devolução | Estorno da Devolução realizada com sucesso |



@Cenario47
@Automatizar
@DevolucaoRecepcao
Esquema do Cenario: Fazer recepção da Devolução com checklist de equipamento obrigatório com checklist operacional
E esteja logado com usuário funcionário
E esteja com parâmetro de vinculação de checklsit automático 
E selecionar <Empresa>
E esteja com <Status>
E esteja configurado com checklsit obrigatório
Quando clicar "Fazer recepção"
E preencher formulário de checklist de equipamento para execução 
E preencher formulário de checklist operacional para execução  
E clicar "Concluir"
Então conclui recepção 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento           | Status        | MensagemDeSucesso               |
| Matiz   | Acabadora de Concreto | Ag. devolução | Devolução concluída com sucesso |



@Cenario48
@Automatizar
@DevolucaoRecepcao
Esquema do Cenario: Fazer recepção da Devolução sem checklist operacional criado 
E esteja logado com usuário funcionário
E esteja configurado com checklist operacional obrigatório no Sisloc 
E selecionar <Empresa>
E esteja com <Status>
E esteja sem checklsit operacional criado 
Quando clicar "Fazer recepção"
E clicar "Preencher Chekclist Operacional"
E preecher formulário de checklist operacional para execução  
E clicar concluir 
Então conclui recepção 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento           | Status        | MensagemDeSucesso               |
| Matiz   | Acabadora de Concreto | Ag. devolução | Devolução concluída com sucesso |



@Cenario49
@Automatizar
@DevolucaoRecepcao
Esquema do Cenario: Fazer recepção da Devolução e ignorar checklist operacional  
E esteja logado com usuário funcionário
E esteja configurado com checklist operacional obrigatório no Sisloc 
E selecionar <Empresa>
E esteja com <Status>
E esteja sem checklsit operacional criado 
Quando clicar "Fazer recepção"
E clicar "Continuar sem checklist"
E preencher "Motivo"
Entao conclui recepção
E grava <Motivo> no campo "Obsercavação checklsit" da Devolucão 
E exibe <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento           | Status        | MensagemDeSucesso               |
| Matiz   | Acabadora de Concreto | Ag. devolução | Devolução concluída com sucesso |



@Cenario50
@Automatizar
@DevolucaoRecepcao
Esquema do Cenario: Estornar recepção da Devolução sem checklsit concluído 
E esteja logado com usuário funcionário 
E selecionar <Empresa>
E esteja com <Status> 
Quando clicar "Estornar Recepção"
Então estorna recepção da devolução 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Status           | MensagemDeSucesso                        |
| Matiz   | Ag. movimentação | Estrno da recepção concluída com sucesso |



@Cenario51
@Automatizar
@DevolucaoRecepcao
Esquema do Cenario: Estornar recepção da Devolução com checklsit concluído 
E esteja logado com usuário funcionário 
E selecionar <Empresa>
E esteja com <Status> 
E esteja com checklist concluído
Quando clicar "Estornar Recepção"
Então apresenta <MensagemDeRetorno> 

Exemplos:
| Empresa | Status           | MensagemDeSucesso                                                                                                                                                                                                   |
| Matiz   | Ag. movimentação | Atenção: Existe(m) registro(s) de checklist(s) relacionado(s) a esta devolução com status concluído. Antes de estornar a recepção da devolução, é necessário confirmar o estorno da conclusão deste(s) registro(s). |



@Cenario52
@Manual 
@IrPara 
Esquema do Cenario: Executar processo Ir para e iniciar o deslocamento 
E esteja logado com usuário funcionário
E esteja com <Agrupamento Ficha>
E selecionar <Empresa>
E esteja no <Modo>
E ficha possua <Endereco> 
E ficha possua <Numero>
E ficha possua <Bairro>
E ficha possua <Cidade>
E ficha possua <UF>
E clicar em "Devolucao"
E clicar "Ir para listagem"
Quando clicar <Agrupamento> 

E clicar "Ir agora"
Entao abre localização  no maps

Exemplos:
| Empresa | Agrupamento Ficha | Modo   | Endereco | Numero | Bairro  | Cidade | UF | Agrupamento                |
| Matiz   | Cliente           | Online | Praça    | 750    | Savassi | BH     | MG | aqs conta / FICHA - 004959 |


@Cenario53
@Manual 
@IrPara 
Esquema do Cenario: Processo Ir para não apresenta em devoluçoes criadas pelo services 
E esteja logado com usuário funcionário
E selecionar <Empresa>
E esteja no <Modo>
E clicar em "Devolucao"
E clicar "Recepção de Equipamentos"
E esteja com <Processo Recepcao> 
Quando clicar <Agrupamento> 
Entao não apresenta botão "Ir para"

Exemplos:
| Empresa | Agrupamento Ficha | Modo    | Processo Recepcao  | Agrupamento                |
| Matiz   | Cliente           | Online  | Identificado - aqs | aqs conta / FICHA - 004959 |
| Matiz   | Local da obra     | Offline | Identificado - aqs | aqs conta / FICHA - 004959 |
| Matiz   | Evento            | Offline | Identificado - aqs | aqs conta / FICHA - 004959 |



@Cenario54
@Manual 
@DevolucaoRecepcao
Esquema do Cenario: Alterar quantidade de itens recebidos na recepção 
E esteja logado com usuário funcionário
E esteja com nível "Itens da Devolução" <Configurado> no usuário
E selecionar <Empresa>
E selecionar "Devolção"
E clicar "Recepção de Equipamentos"
E clicar "+"
Quando clicar "Itens da Devolução"
E alterar a quantidade de itens recebidos
E clicar "Gravar"
Então grava os dados dos itens recebidos 

Exemplos:
| Configurado | Empresa | 
| Habilitado  | Matiz   | 
