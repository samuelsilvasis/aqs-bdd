#language: pt
#Remessa
#ServicesMobile


Funcionalidade: Gerenciar Remessas de equipamentos para locação
  Como um usuário do Services Mobile 
  Eu quero gerenciar Remessas dos equipamentos
  Para controlar a locação dos equipamentos 


Dado esteja logado no Services Mobile 


@Cenario1
@Automatizar
@AbrirRemessa
Esquema do Cenario: Abrir remessa sem rota 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
Quando clicar na <Remessa>
Entao abre a <Remessa> 
E exibe os detalhes 
E exibe os equipamentos 

Exemplos: 
| Empresa | Remessa   |
| Matriz  | 004825-01 |



@Cenario2 
@Automatizar
@ListarRemessas
Esquema do Cenario: Listar remessas por cliente 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
Quando clicar em "Ir para listagem"
Entao apresenta listagem de remessas agupadas por cliente

Exemplos: 
| Empresa | 
| Matriz  |



@Cenario3
@Automatizar
@CheckInRemessa
Esquema do Cenario: Realizar check-In na entrega do equipamento 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar em <Remessa> 
Quando clicar em "Check-In"
E clicar em "CONFIRMAR"
Entao grava os dados 
E apresenta <MensagemDeSucesso> 

Exemplos: 
| Empresa | Remessa | MensagemDeSucesso              |
| Matriz  | 4860-03 | Check-In realizado com sucesso |



@Cenario4
@Automatizar
@CancelarCheckInRemessa
Esquema do Cenario: Cancelar check-In na entrega do equipamento 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar em <Remessa> 
E clicar em "Check-In"
Quando clicar em "CANCELAR"
Entao cancela o check-in

Exemplos: 
| Empresa | Remessa | 
| Matriz  | 4860-03 | 



@Cenario5
@Automatizar 
@EstornoCheckInRemessa
Esquema do Cenario: Fazer estorno do check-in da remessa
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar em <Remessa> 
E clicar em "Check-In"
E clicar em "CONFIRMAR"
Quando clicar em "Estornar Check-In"
E clicar em "Confirmar"
Entao grava os dados 
E exibe <MensagemDeSucesso> 

Exemplos: 
| Empresa | Remessa | MensagemDeSucesso                         |
| Matriz  | 4860-03 | Estorno do check-In realizado com sucesso |



@Cenario6
@Automatizar
@CancelarEstornocheckinRemessa
Esquema do Cenario: Cancelar estonro do check-In na remessa
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar em <Remessa> 
E clicar em "Check-In"
Quando clicar em "Estornar Check-In"
E clicar em "CANCELAR" 
Entao mantem os dados sem alteração  

Exemplos: 
| Empresa | Remessa | 
| Matriz  | 4860-03 | 



@Cenario7
@Automatizar
@CheckOutRemessa
Esquema do Cenario: Realizar check-out da entrega 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar em <Remessa> 
E clicar em "Check-In"
E clicar em "CONFIRMAR"
Quando clicar em "Check-Out"
E clicar em "Check-out"
E preenche os dados
E clicar em "CONFIRMAR"
Entao grava os dados 
E apresenta <MensagemDeSucesso> 

Exemplos: 
| Empresa | Remessa | MensagemDeSucesso               |
| Matriz  | 4860-03 | Check-Out realizado com sucesso |



@Cenario8
@Automatizar 
@EstornoCheckOutRemessa
Esquema do Cenario: Fazer estorno do check-out da remessa
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar em <Remessa> 
E clicar em "Check-In"
E clicar em "CONFIRMAR"
E clicar em "Check-Out"
E clicar em "CONFIRMAR"
Quando clicar em "Estornar Check-Out"
E clicar em "Confirmar"
Entao grava os dados 
E exibe <MensagemDeSucesso>  

Exemplos: 
| Empresa | Remessa | MensagemDeSucesso                          |
| Matriz  | 4860-03 | Estorno do check-Out realizado com sucesso |

                                                                   
                                                                 
@Cenario9
@Automatizar 
@CancelarEstornoCheckOutRemessa
Esquema do Cenario: Fazer estorno do check-out da remessa
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar em <Remessa> 
E clicar em "Check-In"
E clicar em "CONFIRMAR"
E clicar em "Check-Out"
E clicar em "CONFIRMAR"
Quando clicar em "Estornar Check-Out"
E clicar em "Cancelar"
Entao não altera os dados 

Exemplos: 
| Empresa | Remessa | 
| Matriz  | 4860-03 | 



@Cenario10
@Automatizar 
@RemessaRota 
Esquema do Cenario: Executar remessa com rota 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar em <Remessa> 
E <Remessa> tenha rota
E clicar em "Ir Agora"
E clicar em "Check In"
Quando clicar em "Abrir Atividade"
Entao abre <RemessaAtividade> 

Exemplos: 
| Empresa | Remessa | RemessaAtividade |
| Matriz  | 4860-05 | 4860-05          |



@Cenario11
@Automatizar
@RemessaOffline
Esquema do Cenario: Executar remessa offline  
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E esteja no modo offline 
Quando clicar em "Remessa" 
Entao apresenta <MensagemDeSucesso> 

Exemplos: 
| Empresa | MensagemDeSucesso               |
| Matriz  | Check-Out realizado com sucesso |



@Cenario12
@Automatizar 
@EstornoCheckOutRemessaOffline
Esquema do Cenario: Fazer estorno do check-out da remessa offline
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E esteja no modo offline
E clicar em <Remessa> 
E clicar em "Check-In"
E clicar em "CONFIRMAR"
E clicar em "Check-Out"
E clicar em "CONFIRMAR"
Quando clicar em "Estornar Check-Out"
E clicar em "Confirmar"
Entao grava os dados 
E exibe <MensagemDeSucesso> 

Exemplos: 
| Empresa | Remessa | MensagemDeSucesso                          |
| Matriz  | 4860-03 | Estorno do check-Out realizado com sucesso |



@Cenario13
@Automatizar
@RemessaOfflineRota
Esquema do Cenario: Executar remessa offline com rota  
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E esteja no modo offline 
E tenha rota 
E <Remessa> tenha rota
E clicar em "Ir Agora"
E clicar em "Check In"
Quando clicar em "Abrir Atividade"
Entao abre atividade da remessa 
E apresenta dados da <Remessa1>

Exemplos: 
| Empresa | Remessa | Remessa1 |
| Matriz  | 4860-04 | 4860-04  |



@Cenario14
@Manual
@BaixaComprovante
Esquema do Cenario: Baixar comprovante de entrega 
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Remessa> 
E e clicar em "+"
Quando clicar em "Baixar Comprovante de Entrega"
E clicar em "Modelo"
E seleciona modelo
E clicar em "Baixar" 
Entao  é baixado arquivo de comprovante 
E abre local do arquivo

Exemplos:
| Empresa | Remessa |
| Matiz   | 4860-03 |



@Cenario15
@Automatizar
@BaixaComprovanteOffline
Esquema do Cenario: Baixar comprovante de entrega 
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E esteja no modo offline
E clicar em <Remessa> 
E e clicar em "+"
Quando clicar em "Baixar Comprovante de Entrega"
E clicar em "Modelo"
E seleciona modelo
E clicar em "Baixar" 
Entao  é exibido <MensagemDeSucesso> 

Exemplos:
| Empresa | Remessa | MensagemDeSucesso                     |
| Matiz   | 4860-03 | Não é possível baixar no modo offline |



@Cenario16
@Automatizar
@FecharBaixaComprovante
Esquema do Cenario: Fechar download do comprovante de entrega 
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Remessa> 
E e clicar em "+"
E clicar em "Baixar Comprovante de Entrega"
Quando clicar em "Fechar"
Entao  é retornado para tela de função.

Exemplos:
| Empresa | Remessa |
| Matiz   | 4860-03 |



@Cenario17
@Manual
@EnviarEmailRemessa
Esquema do Cenario: Enviar email pela remessa 
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Remessa> 
E e clicar em "+"
Quando clicar em "Enviar E-mail"
E preencher os campos 
E clicar "Enviar"
Entao email é enviado 

Exemplos:
| Empresa | Remessa |
| Matiz   | 4860-03 | 



@Cenario18
@Manual
@EnviarEmailRemessaOffline
Esquema do Cenario: Enviar email pela remessa em modo offline 
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E esteja no modo offline
E clicar em <Remessa> 
E e clicar em "+"
Quando clicar em "Enviar E-mail"
E preencher os campos 
E clicar "Enviar"
Entao email não é enviado 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Remessa | MensagemDeSucesso               |
| Matiz   | 4860-03 | Não foi possível enviar o email |



@Cenario19
@Automatizar
@FecharEnvioEmailRemessa
Esquema do Cenario: Fechar envio email pela remessa 
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Remessa> 
E e clicar em "+"
E clicar em "Enviar E-mail"
Quando clicar em "Fechar"  
Entao envio de email é fechado 

Exemplos:
| Empresa | Remessa |
| Matiz   | 4860-03 | 



@Cenario20
@Automatizar
@OcorrenciaRemessa
Esquema do Cenario: Fazer ocorrência na remessa 
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Remessa> 
E e clicar em "+"
Quando clicar em "Ocorrência(s)"
E clicar em "Nova Ocorrência"
E preencher os dados
E clicar em "Salvar"  
Entao  Ocorrência é salva 
E exibe <MensagemDeSucesso> 

Exemplos:
| Empresa | Remessa | MensagemDeSucesso                       |
| Matiz   | 4860-03 | Ocorrência "Teste" inserida com sucesso |



@Cenario21
@Automatizar
@FecharOcorrenciaRemessa
Esquema do Cenario: Fechar ocorrência na remessa 
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Remessa> 
E e clicar em "+"
E clicar em "Ocorrência(s)"
Quando clicar em "Fechar"  
Entao Ocorrência é fechada  

Exemplos:
| Empresa | Remessa |
| Matiz   | 4860-03 | 



@Cenario22
@Automatizar
@ExcluirOcorrenciaRemessa
Esquema do Cenario: Excluir ocorrência na remessa 
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Remessa> 
E e clicar em "+"
E clicar em "Ocorrência(s)"
Quando clicar na "Lixeira"  
E clicar em "CONFIRMAR"
Entao ocorrência é excluída
E apresenta <MensagemDeSucesso>

Exemplos:
| Empresa | Remessa | MensagemDeSucesso               |
| Matiz   | 4860-03 | Ocorrência excluída com sucesso |



@Cenario23
@Manual
@InserirFotoRemessa
Esquema do Cenario: Inserir foto na remessa
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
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



@Cenario24
@Manual
@InserirFotoRemessaFrontal
Esquema do Cenario: Inserir foto na remessa com câmera frontal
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
| Empresa | Remessa | MensagemDeSucesso          |
| Matriz  | 4860-03 | Imagem Anexada com sucesso |



@Cenario25
@Manual
@FecharCameraRemessa 
Esquema do Cenario: Inserir foto na remessa
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Remessa>
E <Remessa> esteja com situação "Em Andamento"
E clicar em "Fotos"
E clicar em "Imagem"
Quando clicar em "Voltar"
Entao câmera é encerrada 
E retorna para tela das fotos anexadas 

Exemplos:
| Empresa | Remessa | 
| Matriz  | 4860-03 | 



@Cenario26
@Automatizar
@ExcluirFotoRemessa 
Esquema do Cenario: Excluir foto na remessa 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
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



@Cenario27
@Automatizar
@CancelarExclusaoFotoRemessa 
Esquema do Cenario: Cancelar exclusão de foto na remessa 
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



@Cenario28
@Manual
@InserirFotoRemessaOffline
Esquema do Cenario: Inserir foto na remessa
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



@Cenario29
@Automatizar
@ExcluirFotoRemessaOffline 
Esquema do Cenario: Excluir foto na remessa 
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



@Cenario30
@Manual
@ArquivosFotoRemessa 
Esquema do Cenario: Inserir foto em arquivos na remessa
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Remessa> 
E e clicar em "Arquivos"
Quando clicar em "Câmera"
E capturar foto
E clicar em "Ok" 
Entao imagem é anexada na remessa 

Exemplos:
| Empresa | Remessa |
| Matiz   | 4860-03 |



@Cenario31
@Manual
@FecharArquivosFotoRemessa 
Esquema do Cenario: Fechar camera em arquivos da remessa
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Remessa> 
E e clicar em "Arquivos"
E clicar em "Câmera"
E capturar foto
E clicar em "Repetir"
Quando clicar para voltar 
Entao deve ser retornado para listagem dos arquivos 

Exemplos:
| Empresa | Remessa |
| Matiz   | 4860-03 |



@Cenario32
@Manual
@ArquivosVideoRemessa 
Esquema do Cenario: Inserir vídeo em arquivos na remessa
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Remessa> 
E e clicar em "Arquivos"
Quando clicar em "Filmadora"
E capturar vídeo
E clicar em "Ok" 
Entao vídeo é anexado na remessa 
E apresenta <MensagemDeSucesso>

Exemplos:
| Empresa | Remessa | MensagemDeSucesso           |
| Matiz   | 4860-03 | Arquivo anexado com sucesso |



@Cenario33
@Manual
@FecharArquivosVideoRemessa 
Esquema do Cenario: Fechar filmadora em arquivos da remessa
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Remessa> 
E e clicar em "Arquivos"
E clicar em "Filmadora"
E capturar vídeo 
E clicar em "Repetir"
Quando clicar para voltar 
Entao deve ser retornado para listagem dos arquivos 

Exemplos:
| Empresa | Remessa |
| Matiz   | 4860-03 |



@Cenario34
@Automatizar
@ExcluirArquivosRemessa 
Esquema do Cenario: Fechar filmadora em arquivos da remessa
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Remessa> 
E e clicar em "Arquivos"
Quando clicar na "Lixeira" 
E clicar em "Confirmar" 
Entao imagem é excluída 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Remessa | MensagemDeSucesso            |
| Matiz   | 4860-03 | Arquivo excluído com sucesso |



@Cenario35
@Automatizar
@CancelarExclusaoArquivosRemessa 
Esquema do Cenario: Fechar filmadora em arquivos da remessa
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Remessa> 
E e clicar em "Arquivos"
Quando clicar na "Lixeira" 
E clicar em "CANCELAR" 
Entao imagem não é excluída 

Exemplos:
| Empresa | Remessa |
| Matiz   | 4860-03 | 



@Cenario36
@Manual
@ArquivosFotoRemessaOffline  
Esquema do Cenario: Inserir foto em arquivos na remessa
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E esteja no modo offline
E clicar em <Remessa> 
E e clicar em "Arquivos"
Quando clicar em "Câmera"
E capturar foto
E clicar em "Ok" 
Entao imagem é anexada na remessa 
E apresenta <MensagemDeSucesso>

Exemplos:
| Empresa | Remessa | MensagemDeSucesso           |
| Matiz   | 4860-03 | Arquivo anexado com sucesso |



@Cenario37
@Automatizar
@ExcluirArquivosRemessaOffline
Esquema do Cenario: Fechar filmadora em arquivos da remessa
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E esteja no modo offline
E clicar em <Remessa> 
E e clicar em "Arquivos"
Quando clicar na "Lixeira" 
E clicar em "Confirmar" 
Entao imagem é excluída 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Remessa | MensagemDeSucesso            |
| Matiz   | 4860-03 | Arquivo excluído com sucesso |



@Cenario38
@Automatizar
@Remessa
Esquema do Cenario: Filtrar remessas
E esteja logado com usuário funcionário
E esteja com a empresa <Empresa>
E clicar em <Remessa> 
Quando e clicar em "Filtro" 
E opção "Pendente" esteja com <SituacaoPendente>
E opção "Andamento" esteja com <SituacaoAndamento>
E opção "Concluído" esteja com <SituacaoConcluido>
E opção "Possui Rotas" esteja com <SituacaoRota>
E preencher <DataApos>
E preencher <DataAte>
E clicar em "Filtrar" 
Entao exibe os dados filtrados

Exemplos:
| Empresa | Remessa | SituacaoPendente | SituacaoAndamento | SituacaoConcluido | SituacaoRota | DataApos   | DataAte    |
| Matiz   | 4825-01 | Marcado          | Marcado           | Marcado           | Desmarcado   | 15/06/2023 |            |
| Matiz   | 4856-01 | Marcado          | Marcado           | Marcado           | Marcado      |            | 02/08/2023 |



@Cenario39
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
E clicar em "Remessa"
E clicar "Ir para listagem"
Quando clicar <Agrupamento> 
E clicar "Ir agora"
Entao abre localização  no maps

Exemplos:
| Empresa | Agrupamento Ficha | Modo   | Endereco | Numero | Bairro  | Cidade | UF | Agrupamento                |
| Matiz   | Cliente           | Online | Praça    | 750    | Savassi | BH     | MG | aqs conta / FICHA - 004959 |

