#language: pt
#RotaStatus
#ServicesMobile


Funcionalidade: Gerenciar rotas de atividades criadas pelo Services
  Como um usuário do Services Mobile 
  Eu quero gerenciar e manter rotas
  Para utilizar nas atividades criadas pelo Services


Dado esteja logado no Services Mobile 


@Cenario1 
@Automatizar
@RotaStatusLiberada
Esquema do Cenario: Executar uma atividade pendente em uma rota liberada
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E possua <StatusRota1>
E possua <SituacaoAtividade>
Quando clicar na <Rota>
E clicar na <Atividade>
E clicar em "IrAgora"
Entao direciona para o Mapa
E grava o <StatusAtividade>
E grava o <StatusRota2>
E exibe botão "Estornar"
E exibe botão "Check In"

Exemplos:
| Empresa   | SituacaoAtividade | Rota  | Atividade          | StatusRota1            | StatusAtividade | StatusRota2 |
| Matriz BH | Pendente          | 00360 | 1º TESTE ATIVIDADE | Liberada para Execucao | Em Deslocamento | Em Execucao |



@Cenario2 
@Automatizar
@RotaEstornoEmDeslocamento
Esquema do Cenario: Estornar uma atividade com status "Em Deslocamento"
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E possua <StatusRota1>
E possua <SituacaoAtividade>
Quando clicar em "Estornar"
Entao atualiza o <StatusAtividade>
E atualiza o <StatusRota2>
E retorna com botão "Ir Agora"

Exemplos:
| Empresa   | StatusRota1 |SituacaoAtividade | Rota  | Atividade          | SituacaoRota | StatusAtividade | StatusRota2            |
| Matriz BH | Em Execucao| Em deslocamento   | 00360 | 1º TESTE ATIVIDADE | Em Execucao  | Pendente        | Liberada para Execucao |



@Cenario3
@Automatizar
@RotaCheckin
Esquema do Cenario: Clicar em "Check In" para iniciar atividade
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
E clicar em "IrAgora"
Quando clicar em "Check In"
Entao status da atividade grava "Em execução"
E habilita seção "Fotos"
E habilita seção "Arquivos"
E exibe botões  "Cancelar", "Estornar Check-In", "Adiar", "Check Out"

Exemplos:
| Empresa   | Rota  | Atividade          |
| Matriz BH | 00361 | 1° TESTE ATIVIDADE |
 


@Cenario4
@Automatizar
@RotaEstornarCheckin
Esquema do Cenario: Estornar Check In da atividade
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
E clicar em "Check In"
Quando clicar estornar "Check In" 
Entao status da atividade grava "Em Deslocamento"
E exibe botão "Estornar"
E exibe botão "Check In"

Exemplos:
| Empresa   | Rota  | Atividade          |
| Matriz BH | 00378 | 1° TESTE ATIVIDADE |



@Cenario5
@Automatizar
@RotaAdiar
Esquema do Cenario: Adiar uma atividade
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
E clicar em "IrAgora"
E clicar em "Check In"
Quando clicar "Adiar"
E preenche a confirmação
E confirmar confirmação 
Entao status da atividade grava "Adiado"
E exibe botão "Estornar Adiamento"

Exemplos:
| Empresa   | Rota  | Atividade          |
| Matriz BH | 00378 | 1° TESTE ATIVIDADE |



@Cenario6
@Automatizar
@EstornarAdiamento
Esquema do Cenario: Estornar adiamento de uma atividade
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
E clicar em "IrAgora"
E clicar em "Check In"
E clicar em "Adiar"
Quando clicar "Estornar Adiamento"
Entao status da atividade grava "Em execução"
E exibe botões  "Cancelar", "Estornar Check-In", "Adiar", "Check Out"

Exemplos:
| Empresa   | Rota  | Atividade          |
| Matriz BH | 00378 | 1° TESTE ATIVIDADE |



@Cenario7
@Automatizar
@CheckOut
Esquema do Cenario: Realizar check out de uma atividade
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
E clicar em "IrAgora"
E clicar em "Check In"
Quando clicar em "Check Out"
E preenche a confirmação 
E confirmar check out
Entao status da atividade grava "Concluído"
E exibe botão "Estornar Check-Out"

Exemplos:
| Empresa   | Rota  | Atividade          |
| Matriz BH | 00379 | 1°Nova Atividade   |



@Cenario8
@Automatizar
@EstornarCheckOut
Esquema do Cenario: Realizar estorno de check out de uma atividade
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
E clicar em "IrAgora"
E clicar em "Check In"
E clicar em "Check Out"
Quando clicar "Estornar Check-Out" 
Entao status da atividade grava "Em execução"
E exibe botões  "Cancelar", "Estornar Check-In", "Adiar", "Check Out"

Exemplos:
| Empresa   | Rota  | Atividade          |
| Matriz BH | 00378 | 1° TESTE ATIVIDADE |



@Cenario9
@Automatizar
@EstornarCompleto
Esquema do Cenario: Realizar estorno de todo processo da atividade
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
E clicar em "IrAgora"
E clicar em "Check In"
E clicar "Check Out"
E clicar "Estornar Check-Out"
E clicar "Estornar Check-In"
E clicar "Estornar" 
Entao grava <StatusAtividade> 
E grava <StatusRota> 
E exibe botão "Ir Agora"

Exemplos:
| Empresa   | Rota  | Atividade          | StatusAtividade        | StatusRota |
| Matriz BH | 00378 | 1° TESTE ATIVIDADE | Liberada para Execução | Pendente   |



@Cenario10
@Automatizar
@Cancelar
Esquema do Cenario: Realizar cancelamento de uma atividade
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
E clicar em "IrAgora"
E clicar em "Check In"
Quando clicar "Cancelar" 
E preencher responsável
E confirmar cancelamento 
Entao grava <StatusAtividade> 
E grava <StatusRota> 
E exibe botão "Estornar Cancelamento"

Exemplos:
| Empresa   | Rota  | Atividade          | StatusAtividade | StatusRota  |
| Matriz BH | 00378 | 1° TESTE ATIVIDADE | Cancelado       | Em Execução |



@Cenario11
@Automatizar
@EnderecoFinalCancelado
Esquema do Cenario: Ir para endereço final da rota com a situação cancelada
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E possua <StatusRota>
E possua <SituacaoAtividade>
Quando clicar "Ir Para Endereço Final"
Entao abre mapa com localização do endereço Final

Exemplos:
| Empresa   | Rota  | SituacaoAtividade | StatusRota  |
| Matriz BH | 00379 | Cancelado         | Em Execução |



@Cenario12
@Automatizar
@EnderecoFinalConcluido
Esquema do Cenario: Ir para endereço final da rota com a situação concluída
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E possua <StatusRota>
E possua <SituacaoAtividade>
Quando clicar "Ir Para Endereço Final"
Entao abre mapa com localização do endereço Final

Exemplos:
| Empresa   | Rota  | SituacaoAtividade | StatusRota |
| Matriz BH | 00379 | Concluído         | Concluído  |



@Cenario13
@Automatizar
@ConcluirRota
Esquema do Cenario: Concluir rota 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E possua <StatusRota1>
E possua <SituacaoAtividade>
Quando clicar "Concluir Rota"
Entao então grava <StatusRota2>
E exibe botão "Estornar"

Exemplos:
| Empresa   | Rota  | SituacaoAtividade | StatusRota1 | StatusRota2 |
| Matriz BH | 00379 | Concluído         | Em Execucao | Concluído   |



@Cenario14
@Manual
@ExibirTrajeto
Esquema do Cenario: Exibir trajeto da rota 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
Quando clicar no "Mapa"
Entao exibe trajeto da rota 

Exemplos:
| Empresa   | Rota  |
| Matriz BH | 00360 |



@Cenario15
@Manual
@LocalAtividade
Esquema do Cenario: Exibir local da atividade 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
Quando clicar na "localizacao" da <Atividade1>
Entao exibe local da <Atividade2>

Exemplos:
| Empresa   | Rota  | Atividade1         | Atividade2         |
| Matriz BH | 00360 | 1° TESTE ATIVIDADE | 1° TESTE ATIVIDADE |



@Cenario16
@Automatizar
@FiltroLimpo
Esquema do Cenario: Executar filtro sem preecher dados
E esteja logado com usuário funcionário
E esteja logado com <empresa>
E clicar em "Rotas"
E clicar em "Filtro"
E com <Liberada>
E com <EmExecucao>
E com <Concluida> 
Quando clicar "Filtrar"
Entao não deve exibir rotas 

Exemplos:
| Empresa   | Liberada   | EmExecucao | Concluida  |
| Matriz BH | Desativado | Desativado | Desativado |           



@Cenario17
@Automatizar 
@LimpaFiltros
Esquema do Cenario: Limpar filtro preenchido 
E esteja logado com usuário funcionário
E esteja logado com <empresa>
E clicar em "Rotas"
E clicar em "Filtro"
E com <Liberada>
E com <EmExecucao>
E com <Concluida> 
E com data <InicioApos1>
E com data <FimAte1>
Quando clicar "Limpar Filtros"
Entao zera <InicioApos2>
E zera <FimAte2> 

Exemplos:
| Empresa   | Liberada   | EmExecucao | Concluida  | InicioApos1 | FimAte1    | InicioApos2 | FimAte2 |
| Matriz BH | Desativado | Desativado | Desativado | 21/07/2023  | 21/07/2023 | 21/07/2023  | 21/072023        |



@Cenario18
@Automatizar
@Liberada
Esquema do Cenario: Filtrar somente rotas liberadas para execução
E esteja logado com usuário funcionário
E esteja logado com <empresa>
E clicar em "Rotas"
E clicar em "Filtro"
E com <Liberada>
E com <EmExecucao>
E com <Concluida> 
Quando clicar em "Filtrar"
Entao deve exibir somente rotas com status "Liberada para Execução" 

Exemplos:
| Empresa   | Liberada | EmExecucao | Concluida  | 
| Matriz BH | Ativado  | Desativado | Desativado |          



@Cenario19
@Automatizar
@LiberadaIncioApos
Esquema do Cenario: Filtrar rotas liberadas com data de início
E esteja logado com usuário funcionário
E esteja logado com <empresa>
E clicar em "Rotas"
E clicar em "Filtro"
E com <Liberada>
E com <EmExecucao>
E com <Concluida> 
E com data <InicioApos> 
Quando clicar "Filtrar"
Entao exibe somente rotas liberadas com data após <InicioApos2>

Exemplos:
| Empresa   | Liberada | EmExecucao | Concluida  | InicioApos | InicioApos2 |
| Matriz BH | Ativado  | Desativado | Desativado | 30/06/2023 | 30/06/2023  |



@Cenario20
@Automatizar
@LiberadaFimAte
Esquema do Cenario: Filtrar rotas liberadas com data de finalização 
E esteja logado com usuário funcionário
E esteja logado com <empresa>
E clicar em "Rotas"
E clicar em "Filtro"
E com <Liberada>
E com <EmExecucao>
E com <Concluida> 
E com data <FimAte> 
Quando clicar "Filtrar"
Entao exibe somente rotas liberadas com data de finalização ate <FimAte2>

Exemplos:
| Empresa   | Liberada | EmExecucao | Concluida  | FimAte     | FimAte2    |
| Matriz BH | Ativado  | Desativado | Desativado | 30/06/2023 | 30/06/2023 |



@Cenario21
@Automatizar
@EmExecucao 
Esquema do Cenario: Filtrar rotas em execucao  
E esteja logado com usuário funcionário
E esteja logado com <empresa>
E clicar em "Rotas"
E clicar em "Filtro"
E com <Liberada>
E com <EmExecucao>
E com <Concluida> 
Quando clicar "Filtrar"
Entao deve exibir somente rotas com status "Em Execução"

Exemplos:
| Empresa   | Liberada   | EmExecucao | Concluida  | 
| Matriz BH | Desativado | Ativado    | Desativado |           
 


@Cenario22
@Automatizar
@ExecucaoInicioApos
Esquema do Cenario: Filtrar rotas em execucao com data de início
E esteja logado com usuário funcionário
E esteja logado com <empresa>
E clicar em "Rotas"
E clicar em "Filtro"
E com <Liberada>
E com <EmExecucao>
E com <Concluida> 
E com data <InicioApos1> 
Quando clicar "Filtrar"
Entao exibe somente rotas liberadas com data após <InicioApos2>

Exemplos:
| Empresa   | Liberada   | EmExecucao | Concluida  | InicioApos1 | InicioApos2 |
| Matriz BH | Desativado | Ativado    | Desativado | 16/04/2023  | 16/04/2023  |



@Cenario23
@Automatizar
@LiberadaDataFim
Esquema do Cenario: Filtrar rotas em execucao com data de finalização 
E esteja logado com usuário funcionário
E esteja logado com <empresa>
E clicar em "Rotas"
E clicar em "Filtro"
E com <Liberada>
E com <EmExecucao>
E com <Concluida> 
E com data <FimAte1> 
Quando clicar "Filtrar"
Entao exibe somente rotas liberadas com data de finalização ate <FimAte2>

Exemplos:
| Empresa   | Liberada | EmExecucao | Concluida  | FimAte     | FimAte2    | 
| Matriz BH | Ativado  | Desativado | Desativado | 30/06/2023 | 30/06/2023 |



@Cenario24
@Automatizar
@RotaConcluida 
Esquema do Cenario: Filtrar rotas concluídas 
E esteja logado com usuário funcionário
E esteja logado com <empresa>
E clicar em "Rotas"
E clicar em "Filtro"
E com <Liberada>
E com <EmExecucao>
E com <Concluida> 
Quando clicar "Filtrar"
Entao deve exibir somente rotas com status "Concluída"

Exemplos:
| Empresa   | Liberada   | EmExecucao | Concluida |
| Matriz BH | Desativado | Desativado | Ativado   |
 


@Cenario25
@Automatizar
@ExecucaoInicioApos
Esquema do Cenario: Filtrar rotas concluídas com data de início
E esteja logado com usuário funcionário
E esteja logado com <empresa>
E clicar em "Rotas"
E clicar em "Filtro"
E com <Concluida>
E com data <InicioApos1> 
Quando clicar "Filtrar"
Entao exibe somente rotas concluidas com data após <InicioApos2>

Exemplos:
| Empresa   | Liberada   | EmExecucao | Concluida | InicioApos | InicioApos2 |
| Matriz BH | Desativado | Desativado | Ativado   | 09/07/2023 | 09/07/2023  |



@Cenario26
@Automatizar
@LiberadaDataFim
Esquema do Cenario: Filtrar rotas concluídas com data de finalização 
E esteja logado com usuário funcionário
E esteja logado com <empresa>
E clicar em "Rotas"
E clicar em "Filtro"
E com <Concluida>
E com data <FimAte1> 
Quando clicar "Filtrar"
Entao exibe somente rotas concluídas com data de finalização ate <FimAte2>

Exemplos:
| Empresa   | Liberada   | EmExecucao | Concluida | FimAte1    | FimAte2    |
| Matriz BH | Desativado | Desativado | Ativado   | 31/01/2022 | 31/01/2022 |



@Cenari27
@Automatizar
@RotaCompleto
Esquema do Cenario: Filtrar rotas com todos parâmetros marcados
E esteja logado com usuário funcionário
E esteja logado com <empresa>
E clicar em "Rotas"
E clicar em "Filtro"
E com <Liberada>
E com <EmExecucao>
E com <Concluida>
Quando clicar em "Filtrar"
Entao deve exibir todas as rotas de todos os status

Exemplos:
| Empresa   | Liberada | EmExecucao | Concluida |
| Matriz BH | Ativado  | Ativado    | Ativado   | 



@Cenario28
@Automatizar
@LiberadaExecucao
Esquema do Cenario: Filtrar rotas liberadas e em execucao 
E esteja logado com usuário funcionário
E esteja logado com <empresa>
E clicar em "Rotas"
E clicar em "Filtro"
E com <Liberada>
E com <EmExecucao>
E com <Concluida>
E com data <InicioApos1> 
E com data <FimAte1>
Quando clicar "Filtrar"
Entao deve ser exibido rotas liberadas
E rotas em execucao 
E após data <InicioApos2> 
E ate data <FimAte2> 

Exemplos:
| Empresa   | Liberada | EmExecucao | Concluida  | InicioApos1 | FimAte1    | InicioApos2 | FimAte2    |
| Matriz BH | Ativado  | Ativado    | Desativado | 01/06/2023  | 31/07/2023 | 01/06/2023  | 31/07/2023 |



@Cenario29
@Automatizar
@LiberadaConcluida
Esquema do Cenario: Filtrar rotas liberadas e concluídas  
E esteja logado com usuário funcionário
E esteja logado com <empresa>
E clicar em "Rotas"
E clicar em "Filtro"
E com <Liberada>
E com <EmExecucao>
E com <Concluida>
Quando clicar "Filtrar"
Entao deve ser exibido rotas liberadas
E rotas concluídas  
 
Exemplos:
| Empresa   | Liberada | EmExecucao | Concluida | 
| Matriz BH | Ativado  | Desativado | Ativado   |   



@Cenario30
@Automatizar
@ExecucaoConcluida
Esquema do Cenario: Filtrar rotas em execução e concluídas
E esteja logado com usuário funcionário
E esteja logado com <empresa>
E clicar em "Rotas"
E clicar em "Filtro"
E com <Liberada>
E com <EmExecucao>
E com <Concluida>
E com data <InicioApos1>
E com data <FimAte1>
Quando clicar "Filtrar"
Entao deve ser exibido rotas em execucao 
E rotas concluídas
E rotas após a data <InicioApos2>
E rotas até a data <FimAte2> 
 
Exemplos:
| Empresa   | Liberada   | EmExecucao | Concluida | InicioApos1 | FimAte1    | InicioApos2 | FimAte2    |
| Matriz BH | Desativado | Ativado    | Ativado   | 01/06/2023  | 17/07/2023 | 01/06/2023  | 17/07/2023 |



@Cenario31
@Manual
@ContatosEmailRota
Esquema do Cenario: Enviar email para o contato de uma atividade
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
E clicar em "Contatos"
Quando clicar no <Email1>  
Entao deve ser direcionado para o email 
E conter campo destinatário preenchido com <Email2>

Exemplos:
| Empresa   | Rota  | Atividade          | Email1                     | Email2                     |
| Matriz BH | 00360 | 1° Teste Atividade | samuel.silva@sisloc.com.br | samuel.silva@sisloc.com.br |



@Cenario32
@Manual
@ContatosTelefoneRota
Esquema do Cenario: Direcionar para o discador com contato preenchido
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
E clicar em "Contatos"
Quando clicar no <Numero1>  
Entao deve ser direcionado para o discador  
E conter campo numero preenchido com <Numero2>

Exemplos:
| Empresa   | Rota  | Atividade    | Numero1     | Numero2     |
| Matriz BH | 00358 | 1° Devolucao | 31988880909 | 31988880909 |



@Cenario33
@Manual
@DetalhesRota
Esquema do Cenario: Visualizar detalhes da atividade
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade1>
Quando clicar em "Detalhes"
Entao deve exibir detalhes inseridos na criação da <Atividade2>

Exemplos:
| Empresa   | Rota  | Atividade1         | Atividade2         |
| Matriz BH | 00361 | 1° TESTE ATIVIDADE | 1° TESTE ATIVIDADE |



@Cenario34
@Manual
@ProdutosRota
Esquema do Cenario: Visualizar produtos da atividade
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade1>
E tenha produtos vinculados na atividade
Quando clicar em "Produtos"
Entao deve exibir <Produto> da <Atividade2>

Exemplos:
| Empresa   | Rota  | Atividade   | Atividade2  | Produto                    |
| Matriz BH | 00358 | 1°devolução | 1°devolução | 19803016 - Perfurador Solo |



@Cenario35
@Manual
@SemProdutosRota
Esquema do Cenario: Sem produtos da atividade
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
E não tenha produtos vinculados na atividade
Quando clicar em "Produtos"
Entao deve exibir bloco em branco com mensagem "Nenhum resultado para os parâmetros pesquisados"

Exemplos:
| Empresa   | Rota  | Atividade        |
| Matriz BH | 00377 | 1°Nova Atividade |



@Cenario36
@Manual
@ObservaçãoRota
Esquema do Cenario: Visualizar observação na atividade
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade1>
E tenha observação vinculada na <Atividade1>
Quando clicar em "Observação"
Entao deve exibir detalhes inseridos na criação da <Atividade2>

Exemplos:
| Empresa   | Rota  | Atividade1         | Atividade2         |
| Matriz BH | 00361 | 1° TESTE ATIVIDADE | 1° TESTE ATIVIDADE |



@Cenario37
@Manual
@SemObservaçãoRota
Esquema do Cenario: Sem observação na atividade
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
Quando clicar na <Atividade1>
E não ter observação na <Atividade1> 
Entao não deve exibir bloco "Observação" na <Atividade2> 

Exemplos:
| Empresa   | Rota  | Atividade1       | Atividade>       | Atividade2>      |
| Matriz BH | 00379 | 1°Nova Atividade | 1°Nova Auticidde | 1°Nova Auticidde |



@Cenario38
@Manual
@AcaminhoRota
Esquema do Cenario: Iniciar atividade pendente deve disparar mensagem de Motorista a caminho configurada
E esteja com Modelo mensagem WhatsApp motorista está a caminho configurada no Services Web
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
Quando clicar em "Ir Agora"
Entao deve ser disparado mensagem para cliente 
E bloco "Motorista a caminho" nas notificações deve gravar "Disparado"

Exemplos:
| Empresa   | Rota  | Atividade |
| Matriz BH | 00358 | Devolução |



@Cenario39
@Manual
@CheckInRota
Esquema do Cenario: Ao fazer chek in deve disparar mensagem de Motorista chegou configurada
E esteja com Modelo mensagem WhatsApp motorista chegou configurada no Services WEB
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
Quando clicar em "Check In"
Entao deve ser disparado mensagem para cliente 
E bloco "Motorista chegou" nas notificações deve gravar "Disparado"

Exemplos:
| Empresa   | Rota  | Atividade |
| Matriz BH | 00358 | Devolução |



@Cenario40
@Manual
@CheckOutRota
Esquema do Cenario: Ao fazer chek out deve disparar mensagem de Atividade concluída configurada
E esteja com Modelo mensagem WhatsApp atividade concluída configurada no Services WEB
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
Quando clicar em "Check Out"
Entao deve ser disparado mensagem para cliente 
E bloco "Atividade concluída" nas notificações deve gravar "Disparado"

Exemplos:
| Empresa   | Rota  | Atividade |
| Matriz BH | 00358 | Devolução |



@Cenario41
@Manual
@SemNotificacao
Esquema do Cenario: Quando não configurado mensagens WhatsApp não deve exibir seção "Notificações" 
E não esteja com "Notificar os clientes sobre a rota por WhatsApp" configurada no Services WEB
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
Quando clicar na <Atividade1>
Entao não deve exibir seção "Notificações" na <Atividade2> 

Exemplos:
| Empresa   | Rota  | Atividade         | Atividade2        |
| Matriz BH | 00378 | 1°TESTE ATIVIDADE | 1°TESTE ATIVIDADE |



@Cenario42
@Automatizar
@RotaAbrirOM
Esquema do Cenario: Abrir uma ordem de manutenção na atividade da rota
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
E possuir ordem de manutenção
Quando clicar "Abrir Atividade"
Entao abre tela de ordem de manutenção 
E apresenta produto da manutenção

Exemplos: 
| Empresa   | Rota  | Atividade    |
| Matriz BH | 00337 | 2°Manutenção |



@Cenario43
@Automatizar
@RotaAbrirDevolucao
Esquema do Cenario: Abrir devolução na atividade da rota
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
E possuir devolução
Quando clicar "Abrir Atividade"
Entao abre tela de Devolução
E apresenta produto da devolução

Exemplos: 
| Empresa   | Rota  | Atividade   |
| Matriz BH | 00322 | 2°Devolução |



@Cenario44
@Automatizar
@RotaAbrirRemessa
Esquema do Cenario: Abrir remessa na atividade da rota
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
E possuir remessa
Quando clicar "Abrir Atividade"
Entao abre tela de Remessa
E apresenta produto da remessa

Exemplos: 
| Empresa   | Rota  | Atividade |
| Matriz BH | 00322 | 3°Remessa |



@Cenario45
@Automatizar
@RotaSemProduto
Esquema do Cenario: Não exibir função de "Abrir atividades" para produtos
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
Quando clicar na <Atividade>
Entao não exibir botão "Abrir Atividade"

Exemplos: 
| Empresa   | Rota  | Atividade        |
| Matriz BH | 00379 | 1°Nova Atividade |



@Cenario46
@Manual
@AdicionaFotosTraseira
Esquema do Cenario: Adicionar fotos na atividade com camera traseira
E esteja logado com usuário com acesso a locação no Siloc
E esteja logado com usuário funcionário no Services Mobile 
E esteja logado com <Empresa>
E clicar na <Rota>
E seja <TipoAtividade>
E clicar na <Atividade>
Quando clicar no ícone "Foto" na seção "Fotos"
Entao abre a camera para realizar captura
E clicar em "Captura"
E exibe <MensagemDeSucesso>
E grava foto capturada na seção "Fotos"
E grava foto em "Arquivo" dentro do <Processo> com <Numero> no Sisloc

Exemplos:
| Empresa   | Rota  | Atividade          | TipoAtividade | MensagemDeSucesso          | Processo | Numero    |
| Matriz BH | 00361 | 1° TESTE ATIVIDADE | Remessa       | Imagem anexada com sucesso | Remessa  | 100429-08 |



@Cenario47
@Manual
@AdicionaFotosTraseiraFlash
Esquema do Cenario: Adicionar fotos na atividade com camera traseira com flash
E esteja logado com usuário com acesso a locação no Siloc
E esteja logado com usuário funcionário no Services Mobile 
E esteja logado com <Empresa>
E clicar na <Rota>
E seja <TipoAtividade>
E clicar na <Atividade>
Quando clicar no ícone "Foto" na seção "Fotos"
Entao abre a camera para realizar captura
E clicar em "Flash"
E clicar em "Captura"
E exibe <MensagemDeSucesso>
E grava foto capturada na seção "Fotos"
E grava foto em "Arquivo" dentro do <Processo> com <Numero> no Sisloc

Exemplos:
| Empresa   | Rota  | Atividade          | TipoAtividade | MensagemDeSucesso          | Processo | Numero    |
| Matriz BH | 00361 | 1° TESTE ATIVIDADE | Remessa       | Imagem anexada com sucesso | Remessa  | 100429-08 |



@Cenario48
@Manual
@AdicionaFotosFrontal
Esquema do Cenario: Adicionar fotos na atividade com camera frontal
E esteja logado com usuário com acesso a locação no Siloc
E esteja logado com usuário funcionário no Services Mobile 
E esteja logado com <Empresa>
E clicar na <Rota>
E seja <TipoAtividade>
E clicar na <Atividade>
E clicar no ícone "Foto" na seção "Fotos"
E clicar "Reverter"
Entao abre a camera frontal para realizar captura
E clica em "Captura"
E exibe <MensagemDeSucesso>
E grava foto capturada na seção "Fotos"
E grava foto em "Arquivo" dentro do <Processo> com <Numero> no Sisloc

Exemplos:
| Empresa   | Rota  | Atividade          | TipoAtividade | MensagemDeSucesso          | Processo | Numero    |
| Matriz BH | 00361 | 1° TESTE ATIVIDADE | Remessa       | Imagem anexada com sucesso | Remessa  | 100429-08 |



@Cenario49
@Manual
@AdicionaFotosFrontalFlash
Esquema do Cenario: Não exibir botão "Flash" com camera frontal 
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
E clicar no ícone "Foto" na seção "Fotos"
E clicar "Reverter"
Entao abre a camera frontal para realizar captura
E não exibe botão "Flash"
E clica em "Captura"
E exibe <MensagemDeSucesso>
E grava foto capturada na seção "Fotos"

Exemplos:
| Empresa   | Rota  | Atividade          | MensagemDeSucesso          |
| Matriz BH | 00361 | 1° TESTE ATIVIDADE | Imagem anexada com sucesso |



@Cenario50
@Manual
@FecharCamera
Esquema do Cenario: Fechar camera na adição de fotos
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
E clicar no ícone "Foto" na seção "Fotos"
E abrir camera para realizar captura
E clicar para voltar 
Entao camera deve ser fechada 
E retornar para tela da atividade

Exemplos:
| Empresa   | Rota  | Atividade          |
| Matriz BH | 00361 | 1° TESTE ATIVIDADE |



@Cenario51
@Automatizar
@ExcluirFoto 
Esquema do Cenario: Excluir fotos da atividade
E esteja logado com usuário com acesso a locação no Siloc
E esteja logado com usuário funcionário no Services Mobile 
E esteja logado com <Empresa>
E clicar na <Rota>
E seja <TipoAtividade>
E clicar na <Atividade>
Quando clicar sobre a foto
E clicar em excluir
E clica em "CONFIRMAR" 
Entao foto deve ser excluida da seção "Fotos"
E exibe <MensagemDeSucesso>
E exclui foto em "Arquivo" dentro do <Processo> com <Numero> no Sisloc

Exemplos:
| Empresa   | Rota  | Atividade          | TipoAtividade | MensagemDeSucesso          | Processo | Numero    |
| Matriz BH | 00361 | 1° TESTE ATIVIDADE | Remessa       | Imagem anexada com sucesso | Remessa  | 100429-08 |



@Cenario52
@Automatizar
@CancelarExclusaoFoto 
Esquema do Cenario: Cancelar exclusao de foto da atividade
E esteja logado com usuário funcionário
E esteja logado com <Empresa>
E clicar na <Rota>
E clicar na <Atividade>
Quando clicar sobre a foto
E clicar em excluir
E clica em "CANCELAR" 
Entao deve retornar para foto 
E não excluí-la

Exemplos:
| Empresa   | Rota  | Atividade          |
| Matriz BH | 00361 | 1° TESTE ATIVIDADE |



@Cenario53
@Manual
@AdicionaArquivoDiretorio
Esquema do Cenario: Adicionar arquivos na atividade pelo diretorio 
E esteja logado com usuário com acesso a locação no Siloc
E esteja logado com usuário funcionário no Services Mobile 
E esteja logado com <Empresa>
E clicar na <Rota>
E seja <TipoAtividade>
E clicar na <Atividade>
Quando clicar no ícone "Arquivo" na seção "Arquivos"
E clicar em "Arquivos"
E selecionar o arquivo
E clicar em "OK" 
Entao retorna para atividade 
E exibe <MensagemDeSucesso>
E grava foto em "Arquivo" dentro do <Processo> com <Numero> no Sisloc

Exemplos:
| Empresa   | Rota  | Atividade          | TipoAtividade | MensagemDeSucesso          | Processo | Numero    |
| Matriz BH | 00361 | 1° TESTE ATIVIDADE | Remessa       | Imagem anexada com sucesso | Remessa  | 100429-08 |
