#language: pt
#Apontamento
#ServicesMobile


Funcionalidade: Gerenciar apontamento de horas nos equipamentos
  Como um usuário do Services Mobile 
  Eu quero gerenciar o apontamento de horas nos equipamentos locados 
  Para ter controle sobre a utilização do equipamento


Dado esteja logado no Services Mobile 


@Cenario1
@Automatizar 
@Apontamento
Esquema do Cenario: Apontar horas 
E esteja logado com usuário funcionário
E selecionar <Empresa>
E clicar em <Equipamento>
E clicar na aba "Apontamentos"
E clicar na "Data"
E preencher os registros 
Quando clicar em "Apontar" 
Entao grava o dados
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento | MensagemDeSucesso    |
| Matiz   | Bebedouro   | Apontado com sucesso |



@Cenario2
@Manual 
@Apontamento
Esquema do Cenario: Apontamento em progresso 
E esteja logado com usuário funcionário
E selecionar <Empresa>
E clicar em <Equipamento>
E clicar na aba "Apontamentos"
E clicar em <Apontamento>
Quando preencher  "Horas Trabalhadas" "Início" <InicioTrabalho>
E clicar "Apontar" 
Entao grava o dados
E apontamento <Apontamento2> fica em aberto 

Exemplos:
| Empresa | Equipamento | Apontamento | InicioTrabalho | Apontamento2 |
| Matiz   | Bebedouro   | 05/09/2023  | 13:56          | 05/09/2023   |



@Cenario3
@Automatizar 
@Apontamento
Esquema do Cenario: Apontar hora trabalho fim sem informar hora início   
E esteja logado com usuário funcionário
E selecionar <Empresa>
E clicar em <Equipamento>
E clicar na aba "Apontamentos"
E clicar em <Apontamento>
E preencher  "Horas Trabalhadas" "Fim" <FimTrabalho>
Quando clicar em "Apontar"
Entao apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento | Apontamento | FimTrabalho | MensagemDeSucesso                                   |
| Matiz   | Bebedouro   | 05/09/2023  | 15:00       | Em Horas Trabalhadas o campo "Início" é obrigatório |



@Cenario4
@Automatizar 
@Apontamento
Esquema do Cenario: Adicionar Evento 
E esteja logado com usuário funcionário
E selecionar <Empresa>
E clicar em <Equipamento>
E clicar em "+"
Quando clicar em "Adicionar Evento"
E preencher os registros 
E clicar em "Salvar" 
Entao grava o dados
E cria registro na aba "Eventos" 

Exemplos:
| Empresa | Equipamento | 
| Matiz   | Bebedouro   |



@Cenario5
@Automatizar 
@Apontamento
Esquema do Cenario: Excluir Evento  
E esteja logado com usuário funcionário
E selecionar <Empresa>
E clicar em <Equipamento>
E clicar em "Eventos"
Quando clicar em <Evento>
E clicar em "Excluir" 
E clicar em "Confirmar" 
Entao excluir evento 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento | Evento            | MensagemDeSucesso    |
| Matiz   | Bebedouro   | Teste apontamento | Excluído com sucesso |



@Cenario6
@Automatizar 
@Apontamento
Esquema do Cenario: Editar Evento  
E esteja logado com usuário funcionário
E selecionar <Empresa>
E clicar em <Equipamento>
E clicar em "Eventos"
Quando clicar em <Evento>
E clicar em "Excluir" 
E clicar em "Confirmar" 
Entao excluir evento 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento | Evento            | MensagemDeSucesso        |
| Matiz   | Bebedouro   | Teste apontamento | Evento salvo com sucesso |



@Cenario7
@Automatizar 
@Apontamento
Esquema do Cenario: Adicionar evento com data "Fim" menor que "Início"  
E esteja logado com usuário funcionário
E selecionar <Empresa>
E clicar em <Equipamento>
E clicar em "Eventos"
E clicar em "+"
E clicar em "Adicionar Evento" 
Quando preencher data "Fim" menor que data "Início" 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento                  | Evento | MensagemDeSucesso                                   |
| Matiz   | Acabadora de Concreto PG100G | teste  | Horário inicial deve ser anterior ao horário final. |



@Cenario8
@Manual
@Apontamento
Esquema do Cenario: Adicionar eventos diferentes com mesma data 
E esteja logado com usuário funcionário
E selecionar <Empresa>
E clicar em <Equipamento>
E clicar em "Eventos"
E clicar em "+"
E clicar em "Adicionar Evento" 
E preencher registro para evento <aqs>
Quando preenhcer novo evento <teste> com mesmos dados que <aqs> 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento                  | aqs             | teste           | MensagemDeSucesso                                         |
| Matiz   | Acabadora de Concreto PG100G | 16:28 até 16:40 | 16:28 até 16:40 | Não podem haver intersecções entre "Eventos" do mesmo dia |



@Cenario9
@Automatizar 
@Apontamento
Esquema do Cenario: Adicionar Mobilização   
E esteja logado com usuário funcionário
E selecionar <Empresa>
E clicar em <Equipamento>
E clicar em "Adicionar Mob/Desmob"
Quando selecionar "Mobilização"
E preencher os registros
E clicar em "Salvar" 
Entao grava os dados 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento | Evento            | MensagemDeSucesso              |
| Matiz   | Bebedouro   | Teste apontamento | Mobilização criada com sucesso |



@Cenario10
@Automatizar 
@Apontamento
Esquema do Cenario: Adicionar desmobilização  
E esteja logado com usuário funcionário
E selecionar <Empresa>
E clicar em <Equipamento>
Quando selecionar "Desmobilização"
E preencher os registros
E clicar em "Salvar" 
Entao grava os dados 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento | Evento            | MensagemDeSucesso                 |
| Matiz   | Bebedouro   | Teste apontamento | Desmobilização criada com sucesso |



@Cenario11
@Automatizar 
@Apontamento
Esquema do Cenario: Excluir Mobilização
E esteja logado com usuário funcionário
E selecionar <Empresa>
E clicar em <Equipamento>
E selecionar mobilização 
Quando clicar em "Excluir"
E clicar em "Confirmar" 
Entao excluí registro  
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento | Evento            | MensagemDeSucesso                |
| Matiz   | Bebedouro   | Teste apontamento | Mobilização deletada com sucesso |



@Cenario12
@Manual
@Apontamento
Esquema do Cenario: Enviar email pelo apontamento 
E esteja logado com usuário funcionário
E selecionar <Empresa>
E clicar em <Apontamento> 
E e clicar em "+"
Quando clicar em "Enviar E-mail"
E preencher os campos 
E clicar "Enviar"
Entao email é enviado 

Exemplos:
| Empresa | Equipamento                  |
| Matiz   | Acabadoura de concreto PG100 |



@Cenario13
@Manual
@Apontamento
Esquema do Cenario: Adicionar assinatura 
E esteja logado com usuário funcionário
E selecionar <Empresa>
E clicar em <Apontamento> 
E e clicar em "+"
E clicar em "Assinatura(s)"
E clicar em "Adicionar nova assinatura"
E preencher os dados 
Quando clicar em "Coletar Assinatura"
E clicar "Gravar"
Entao grava assinatura
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento                  | MensagemDeSucesso               |
| Matiz   | Acabadoura de concreto PG100 | Assinatura inserida com sucesso |



@Cenario14
@Automatizar
@Apontamento
Esquema do Cenario: excluir assinatura 
E esteja logado com usuário funcionário
E selecionar <Empresa>
E clicar em <Apontamento> 
E e clicar em "+"
E clicar em "Assinatura(s)"
E Clicar na assinatura 
Quando clicar "Excluir"
E clicar em "Confirmar"
Entao excluí assinatura 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | Equipamento                  | MensagemDeSucesso               |
| Matiz   | Acabadoura de concreto PG100 | Assinatura deletada com sucesso |



@Cenario15
@Manual
@Apontamento
Esquema do Cenario: editar assinatura 
E esteja logado com usuário funcionário
E selecionar <Empresa>
E clicar em <Apontamento> 
E e clicar em "+"
E clicar em "Assinatura(s)"
E preencher os dados
E clicar em "Coletar Assinatura"
E clicar "Confirmar"
Quando clicar em "Editar Assinatura"
Entao retorna para coleta de assinatura

Exemplos:
| Empresa | Equipamento                  | 
| Matiz   | Acabadoura de concreto PG100 | 



@Cenario16
@Automatizar 
@ApontamentoOffline
Esquema do Cenario: Apontar horas offline
E esteja logado com usuário funcionário
E selecionar <Empresa>
E esteja no "Modo Offline"
E selecionar "Apontamento" 
Quando clicar em <Equipamento>
E selecionar "Apontamento"
E selecionar <Registro>
E preencher os dados 
E clicar "Confirmar" 
Entao grava o dados
E apresenta <MensagemDeSucesso> 
E grava processo pendente na fila de sincronização

Exemplos:
| Empresa | Equipamento | MensagemApontamento  |
| Matiz   | Bebedouro   | Apontado com sucesso |



@Cenario17
@Automatizar 
@ApontamentoOffline
Esquema do Cenario: Problema de sincronia Apontamento 
E esteja logado com usuário funcionário
E selecionar <Empresa>
E selecionar "Apontamento" 
E esteja com problemas de sincronia 
Quando clicar em "Problemas Sincronia"
Entao apresenta fila com inconsistência nos registros

Exemplos:
| Empresa | 
| Matiz   | 



@Cenario18
@Automatizar 
@ApontamentoOffline
Esquema do Cenario: Apontamento na registrados na fila de sincronização
E esteja logado com usuário funcionário
E selecionar <Empresa>
E esteja no "Modo Offline"
E esteja com <Equipamento>
E esteja com <Apontamentos>
E esteja com <Evento>
E esteja com <MobDesmob>
Quando clicar em "Modo Online"
E processar pendências 
E haver inconsistência 
Entao criar processo na fila de sincronização 

Exemplos:
| Empresa | Equipamento | Apontamento | Evento                       | MobDesmob   |
| Matiz   | Bebedouro   | 21/05/2024  | Manutenção corretiva mau uso | Mobilização |



@Cenario19
@Automatizar 
@ApontamentoOffline
Esquema do Cenario: Fila de sincronização de email da parte diaria 
E esteja logado com usuário funcionário
E selecionar <Empresa>
E esteja no "Modo Offline"
E clicar "+"
E clicar "Enviar Email"
E preencher os dados 
Quando clicar em "Enviar"
E clicar em "Modo Online"
E haver inconsistência 
Entao criar processo na fila de sincronização 

Exemplos:
| Empresa | 
| Matiz   | 



@Cenario20
@Automatizar 
@ApontamentoOffline
Esquema do Cenario: Fila de sincronização de assinatura da parte diaria 
E esteja logado com usuário funcionário
E selecionar <Empresa>
E esteja no "Modo Offline"
E clicar "+"
E clicar "Assinatura"
E preencher os dados 
Quando clicar em "Salvar"
E clicar em "Modo Online"
E haver inconsistência 
Entao criar processo na fila de sincronização 

Exemplos:
| Empresa |
| Matiz   |



@Cenario21
@Automatizar 
@ApontamentoOffline
Esquema do Cenario: Fila de sincronização da posição do equipamento na parte diaria 
E esteja logado com usuário funcionário
E selecionar <Empresa>
E esteja no "Modo Offline"
E clicar "+"
E clicar "Registrar Posição do Equipamento"
E preencher os dados 
Quando clicar em "Salvar"
E clicar em "Modo Online"
E haver inconsistência 
Entao criar processo na fila de sincronização 

Exemplos:
| Empresa |
| Matiz   |



@Cenario22
@Automatizar 
@ApontamentoOffline
Esquema do Cenario: dados da listagem e da tela de apontamentos
E esteja logado com usuário funcionário
E selecionar <Empresa>
E esteja no "Modo Offline"
Quando clicar em "Apontamento"
Entao permite operar as Funcionalidades  

Exemplos:
| Empresa |
| Matiz   |



@Cenario23
@Automatizar 
@ApontamentoOffline
Esquema do Cenario: Integrar os dados e registros de apontamentos de horas
E esteja logado com usuário funcionário
E selecionar <Empresa>
E esteja no "Modo Offline"
Quando clicar em "Apontamento"
E selecinar <Processo>
Entao permite operar as Funcionalidades  

Exemplos:
| Empresa | Processo      |
| Matiz   | Apontar horas |


