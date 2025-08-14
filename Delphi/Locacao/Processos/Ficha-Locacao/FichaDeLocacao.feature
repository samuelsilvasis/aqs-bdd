#language: pt
#FichaDeLocacao
#Delphi


Funcionalidade: Gerenciar contratos de locação 
  Como um usuário do Sisloc 
  Eu quero gerenciar os contratos de locação 
  Para realizar processos de locação dos equipamentos 


Dado que esteja logado no Sisloc com usuário com acesso a funções de locação


@Cenario1
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Adicionar checklist operacional na Ficha de Locação vinculando ao checklist de equipamento na empresa ativa 
E selecionar "Locacão"
E selecionar <FichaDeLocacao>
E selecionar <Processo>
E selecionar <Registro>
E esteja aprovado
E esteja com checklist de equipamento gerados 
E selecionar "Checklist"
E clicar "+ Adicionar"
E preencher os dados 
E clicar em "Salvar"
E clicar "Sim"
E clicar "Ok"
Quando selecionar <ChecklistOperacional>
E clicar "Vincular Checklist"
E marcar <ChecklistEquipamento>
E checklist equipamento esteja com <ST>
E clicar "Ok"
E clicar "Sim"
Então vincula checklist operacional no chekclist de equipamento
 
Exemplos:
| FichaDeLocacao | Processo  | Registro | ChecklistOperacional | ChecklistEquipamento | ST         |
| 100416         | Remessa   | 1        | 592                  | 589                  | A Executar |
| 100416         | Devolução | 1        | 594                  | 595                  | A Executar |



@Cenario2
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Vincular checklist operacional na remessa ou devolução da ficha de locação 
E selecionar "Locacão"
E selecionar <FichaDeLocacao>
E selecionar <Processo>
E selecionar <Registro>
E esteja aprovado
E esteja com checklist de equipamento gerados 
E selecionar "Checklist"
Quando selecionar <ChecklistOperacional>
E checklist operacional esteja com <StChecklistOperacional>
E clicar "Vincular Checklist"
E marcar <ChecklistEquipamento>
E checklist equipamento esteja com <StChceklistEquipamento>
E clicar "Ok"
E clicar "Sim"
Então vincula checklist operacional no chekclist de equipamento
 
Exemplos:
| FichaDeLocacao | Processo  | Registro | ChecklistOperacional | StChecklistOperacional | ChecklistEquipamento | StChceklistEquipamento |
| 100416         | Remessa   | 1        | 592                  | A Executar             | 589                  | A Executar             |
| 100416         | Devolução | 1        | 594                  | A Executar             | 595                  | A Executar             |



@Cenario3
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Vincular checklist operacional em várias empresas na remessa ou devolução da ficha de locação
E selecionar "Locacão"
E selecionar <FichaDeLocacao>
E selecionar <Processo>
E selecionar <Registro>
E esteja aprovado
E esteja com checklist de equipamento gerados 
E selecionar "Checklist"
E clicar "+ Adicionar"
E preencher os dados 
E clicar em "Salvar"
E clicar "Sim"
E clicar "Ok"
Quando selecionar <ChecklistOperacional>
E checklist operacional esteja com <StChecklistOperacional>
E clicar "Vincular Checklist"
E selecionar <Empresa>
E marcar <ChecklistEquipamento>
E checklist equipamento esteja com <StChceklistEquipamento>
E clicar "Ok"
E clicar "Sim"
Então vincula checklist operacional no chekclist de equipamento
 
Exemplos:
| FichaDeLocacao | Processo  | Registro | ChecklistOperacional | StChecklistOperacional | Empresa          | ChecklistEquipamento | StChceklistEquipamento |
| 100416         | Remessa   | 1        | 592                  | A Executar             | Matriz BH,Recife | 589                  | A Executar             |
| 100416         | Devolução | 1        | 594                  | A Executar             | Matriz BH,Recife | 595                  | A Executar             |



@Cenario4
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Desvincular checklist na remessa ou devolução da ficha de locação
E selecionar "Locacão"
E selecionar <FichaDeLocacao>
E selecionar <Processo>
E selecionar <Registro>
E esteja aprovado
E esteja com checklist de equipamento gerados 
E selecionar "Checklist"
E esteja com checklist vinculados 
Quando selecionar <ChecklistOperacional>
E checklist operacional esteja com <StChecklistOperacional>
E clicar "Desvincular Checklist"
E marcar <ChecklistEquipamento>
E checklist equipamento esteja com <StChceklistEquipamento>
E clicar "Ok"
E clicar "Sim"
Então desvincula checklist operacional no chekclist de equipamento
 
Exemplos:
| FichaDeLocacao | Processo  | Registro | ChecklistOperacional | StChecklistOperacional | ChecklistEquipamento | StChceklistEquipamento |
| 100416         | Remessa   | 1        | 592                  | A Executar             | 589                  | A Executar             |
| 100416         | Devolução | 1        | 594                  | A Executar             | 595                  | A Executar             |



@Cenario5
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Desvincular checklist pela listagem de checklist na remessa ou devolução  da ficha de locação
E selecionar "Locacão"
E selecionar <FichaDeLocacao>
E selecionar <Processo>
E selecionar <Registro>
E esteja aprovado
E esteja com checklist de equipamento gerados 
E selecionar "Checklist"
E esteja com checklist vinculados 
Quando clicar "Desvincular Checklist"
E selecionar <ChecklistOperacional>
E checklist operacional esteja com <StChecklistOperacional>
E clicar "Ok"
E clicar "Sim"
Então desvincula checklist operacional da remessa
 
Exemplos:
| FichaDeLocacao | Processo  | Registro | ChecklistOperacional | StChecklistOperacional |
| 100416         | Remessa   | 1        | 592                  | A Executar             |
| 100416         | Devolução | 1        | 594                  | A Executar             |



@Cenario6
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Desvincular checklist em várias empresa na remessa ou devolução  da ficha de locação
E selecionar "Locacão"
E selecionar <FichaDeLocacao>
E selecionar <Processo>
E selecionar <Registro>
E esteja aprovado
E esteja com checklist de equipamento gerados 
E selecionar "Checklist"
E esteja com checklist vinculados 
Quando selecionar <ChecklistOperacional>
E checklist operacional esteja com <StChecklistOperacional>
E clicar "Desvincular Checklist"
E selecionar <Empresa>
E marcar <ChecklistEquipamento>
E checklist equipamento esteja com <StChceklistEquipamento>
E clicar "Ok"
E clicar "Sim"
Então desvincula checklist operacional no chekclist de equipamento

Exemplos:
| FichaDeLocacao | Processo  | Registro | ChecklistOperacional | StChecklistOperacional | Empresa | ChecklistEquipamento | StChceklistEquipamento |
| 100416         | Remessa   | 1        | 592                  | A Executar             | Recife  | 589                  | A Executar             |
| 100416         | Devolução | 1        | 594                  | A Executar             | Recife  | 595                  | A Executar             |



@Cenario7
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Visualizar serviço extra gerado através da despesa da O.M.
E selecionar "Locacão"
E selecionar "Ficha de locação"
E clicar "Pesquisar"
E selecionar "Ficha de locação"
E esteja com serviço extra gerado pela O.M.
E selecionar "Serviço Extra"
Quando selecionar "Serviço extra"
Então "Observação" exibe <MensagemDeSucesso>

Exemplos:
| MensagemDeSucesso                                               |
| Serviço Extra criado à partir da concluisão da execução da O.M. |



@Cenario8
@Automatizar
@FichaDeLocacaoRemessa
Esquema do Cenario: Enviar atividade de Remessa para o Rotas 
E selecionar "Locação"
E selecionar "Ficha de Locação"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
E clicar "Remessa"
E selecionar <Remessa>
E remessa esteja com <Status>
E esteja com campo <AtividadeRotas>
Quando clicar "Programar Entrega"
E preencher os dados 
E clicar "Ok"
Então grava os dados  
E retorna <MensagemDeRetorno>
E cria registro na tela "Monitorar Atividades"
E <Grava> no campo "Atividade Rotas"

Exemplos:
| FichaDeLocacao | Remessa  | Status                 | MensagemDeRetorno                          |
| 100429         | 100429-2 | Ag.envio(com operador) | Atividade criada com sucesso               |
| 100429         | 100429-2 | Ag.envio(com operador) | Erro na criação da atividade "Retorno API" |



@Cenario9
@Automatizar
@FichaDeLocacaoRemessa
Esquema do Cenario: Reenviar atividade de Remessa para o Rotas 
E selecionar "Locação"
E selecionar "Ficha de Locação"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
E clicar "Remessa"
E selecionar <Remessa>
E remessa esteja com <Status>
E esteja com "Não" no campo "Atividade Rotas"
Quando clicar "Reenviar Programação"
E preencher os dados 
E clicar "Sim"
Então reenvia programação da atividade da Remessa para o rotas  
E apresenta <MensagemDeRetorno>
E atualiza registro na tela "Monitorar Atividades"
E <Grava> no campo "Atividade Rotas"

Exemplos:
| FichaDeLocacao | Remessa  | Status                 | MensagemDeRetorno                          | Grava |
| 100429         | 100429-2 | Ag.envio(com operador) | Atividade reenviada com sucesso            | Sim   |
| 100429         | 100429-2 | Ag.envio(com operador) | Erro na criação da atividade "Retorno API" | Não   |



@Cenario10
@Automatizar
@FichaDeLocacaoDevolucao
Esquema do Cenario: Enviar atividade de Devolução para o Rotas 
E selecionar "Locação"
E selecionar "Ficha de Locação"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
E clicar "Devolução"
E selecionar <Devolucao>
E devolução esteja com <Status>
E esteja com "Não" no campo "Atividade Rotas"
Quando clicar "Programar Retirada"
E preencher os dados 
E clicar "OK"
Então envia programação da atividade de Devolução para o rotas  
E apresenta <MensagemDeRetorno>
E cria registro na tela "Monitorar Atividades"
E <Grava> no campo "Atividade Rotas"

Exemplos:
| FichaDeLocacao | Devolucao | Status        | MensagemDeRetorno                          | Grava |
| 4962           | 4962-01   | Ag. devolução | Atividade criada com sucesso               | Sim   |
| 4962           | 4962-01   | Ag. devolução | Erro na criação da atividade "Retorno API" | Não   |



@Cenario11
@Automatizar
@FichaDeLocacaoDevolucao
Esquema do Cenario: Reenviar atividade de Devolução para o Rotas 
E selecionar "Locação"
E selecionar "Ficha de Locação"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
E clicar "Devolução"
E selecionar <Devolucao>
E devolução esteja com <Status>
E esteja com "Não" no campo "Atividade Rotas"
Quando clicar "Reenviar Programação"
E preencher os dados 
E clicar "Sim"
Então reenvia a programação da atividade de Devolução para o rotas  
E apresenta <MensagemDeRetorno>
E atualiza registro na tela "Monitorar Atividades"
E <Grava> no campo "Atividade Rotas"

Exemplos:
| FichaDeLocacao | Devolucao | Status        | MensagemDeRetorno                          | Grava |
| 4962           | 4962-01   | Ag. devolução | Atividade criada com sucesso               | Sim   |
| 4962           | 4962-01   | Ag. devolução | Erro na criação da atividade "Retorno API" | Não   |



@Cenario12
@Automatizar
@FichaDeLocacaoDevolucao
Esquema do Cenario: Enviar atividade de Ordem de Manutenção para o Rotas 
E selecionar "Locação"
E selecionar "Ficha de Locação"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
E clicar "Ordem de Manutenção"
E selecionar <OM>
E ordem de manutenção esteja com <Status>
E esteja com "Não" no campo "Atividade Rotas"
Quando clicar "Programar Execução"
E preencher os dados 
E clicar "OK"
Então envia programação da atividade de Ordem de Manutenção para o rotas  
E apresenta <MensagemDeRetorno>
E cria registro na tela "Monitorar Atividades"
E <Grava> no campo "Atividade Rotas"

Exemplos:
| FichaDeLocacao | OM    | Status                                 | MensagemDeRetorno                          | Grava |
| 4962           | 18561 | Oficina executando ordem de manutenção | Atividade criada com sucesso               | Sim   |
| 4962           | 18561 | Oficina executando ordem de manutenção | Erro na criação da atividade "Retorno API" | Não   |



@Cenario13
@Automatizar
@FichaDeLocacaoDevolucao
Esquema do Cenario: Reenviar atividade de Ordem de Manutenção para o Rotas 
E selecionar "Locação"
E selecionar "Ficha de Locação"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
E clicar "Ordem de Manutenção"
E selecionar <OM>
E ordem de manutenção esteja com <Status>
E esteja com "Não" no campo "Atividade Rotas"
Quando clicar "Reenviar Programação"
E preencher os dados 
E clicar "Sim"
Então reenvia a programação da atividade de Ordem de Manutenção para o rotas  
E apresenta <MensagemDeRetorno>
E atualiza registro na tela "Monitorar Atividades"
E <Grava> no campo "Atividade de Rotas"

Exemplos:
| FichaDeLocacao | OM    | Status                                 | MensagemDeRetorno                          | Grava |
| 4962           | 18561 | Oficina executando ordem de manutenção | Atividade criada com sucesso               | Sim   |
| 4962           | 18561 | Oficina executando ordem de manutenção | Erro na criação da atividade "Retorno API" | Não   |



@Cenario14
@Manual
@FichaDeLocacaoRemessa
Esquema do Cenario: Inserir vários contatos na programação de entrega 
E selecionar "Locação"
E selecionar "Ficha de Locação"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
E clicar "Remessa"
E selecionar <Remessa>
E remessa esteja com <Status>
E tenha contato preenchido na ficha de locação 
Quando clicar "Programar Entrega"
E preencher os dados 
E preencher <ContatoFicha>
E preencher <Contato>
E preencher <CelularWhatsApp>
E clicar "OK"
Então grava os dados 
E grava Contato Entrega

Exemplos:
| FichaDeLocacao | Remessa   | Status     | ContatoFicha | Contato       | CelularWhatsApp |
| 100416         | 100416-04 | Ag.reserva | aqs contato  | (36)3535-4142 | (31)98080-6060  |



@Cenario15
@Manual
@FichaDeLocacaoRemessa
Esquema do Cenario: Inserir vários contatos na programação de entrega automatico
E selecionar "Locação"
E selecionar "Ficha de Locação"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
E clicar "Remessa"
E selecionar <Remessa>
E remessa esteja com <Status>
E tenha contato preenchido na ficha de locação 
E esteja habilitado o parâmetro "Preencher automaticamente os contatos do cadastro de pessoa na ficha de locação" com whatsapp selecionado
Quando clicar "Programar Entrega"
E apresenta <ContatoFicha>
E apresenta <Contato>
E apresenta <CelularWhatsApp>
E clicar "OK"
Então grava os dados 
E grava Contato Entrega

Exemplos:
| FichaDeLocacao | Remessa   | Status     | ContatoFicha | Contato       | CelularWhatsApp |
| 100416         | 100416-04 | Ag.reserva | aqs contato  | (36)3535-4142 | (31)98080-6060  |



@Cenario16
@Manual
@FichaDeLocacaoRemessa
Esquema do Cenario: Alerta programação de entrega sem contato informado 
E selecionar "Locação"
E selecionar "Ficha de Locação"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
E clicar "Remessa"
E selecionar <Remessa>
E remessa esteja com <Status>
E tenha contato preenchido na ficha de locação 
E esteja habilitado o parâmetro "Preencher automaticamente os contatos do cadastro de pessoa na ficha de locação" com whatsapp selecionado
Quando clicar "Programar Entrega"
E não preenhder "ContatoFicha"
E não preenhder "Contato"
E não preencher "CelularWhatsApp"
E clicar "OK"
Então apresenta <MensagemDeRetorno>

Exemplos:
| FichaDeLocacao | Remessa   | Status     | MensagemDeRetorno                                        |
| 100416         | 100416-04 | Ag.reserva | Você não cadastrou um contato/celular, deseja continuar? |



@Cenario17
@Manual
@FichaDeLocacaoRemessa
Esquema do Cenario: Mais de 10 contatos cadastrados na ficha de locação
E selecionar "Locação"
E selecionar "Ficha de Locação"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
E clicar "Remessa"
E selecionar <Remessa>
E remessa esteja com <Status>
E tenha contato preenchido na ficha de locação 
E esteja habilitado o parâmetro "Preencher automaticamente os contatos do cadastro de pessoa na ficha de locação" com whatsapp selecionado
E tenha mais que 10 contatos na ficha de locação 
Quando clicar "Programar Entrega"
Então apresenta campos para preenchimento 

Exemplos:
| FichaDeLocacao | Remessa   | Status     |
| 100416         | 100416-04 | Ag.reserva |



@Cenario18
@Manual
@FichaDeLocacaoDevolucao
Esquema do Cenario: Inserir vários contatos na programação de entrega 
E selecionar "Locação"
E selecionar "Ficha de Locação"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
E clicar "Devolucao"
E selecionar <Devolucao>
E devolução esteja com <Status>
E tenha contato preenchido na ficha de locação 
Quando clicar "Programar Entrega"
E preencher os dados 
E preencher <ContatoFicha>
E preencher <Contato>
E preencher <CelularWhatsApp>
E clicar "OK"
Então grava os dados 
E grava Contato Entrega

Exemplos:
| FichaDeLocacao | Devolucao | Status       | ContatoFicha | Contato       | CelularWhatsApp |
| 100416         | 100416-02 | Ag.devolucao | aqs contato  | (36)3535-4142 | (31)98080-6060  |



@Cenario19
@Manual
@FichaDeLocacaoDevolucao
Esquema do Cenario: Inserir vários contatos na programação de entrega automatico
E selecionar "Locação"
E selecionar "Ficha de Locação"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
E clicar "Devolucao"
E selecionar <Devolucao>
E devolução esteja com <Status>
E tenha contato preenchido na ficha de locação 
E esteja habilitado o parâmetro "Preencher automaticamente os contatos do cadastro de pessoa na ficha de locação" com whatsapp selecionado
Quando clicar "Programar Entrega"
E apresenta <ContatoFicha>
E apresenta <Contato>
E apresenta <CelularWhatsApp>
E clicar "OK"
Então grava os dados 
E grava Contato Entrega

Exemplos:
| FichaDeLocacao | Devolucao | Status       | ContatoFicha | Contato       | CelularWhatsApp |
| 100416         | 100416-02 | Ag.devolucao | aqs contato  | (36)3535-4142 | (31)98080-6060  |



@Cenario20
@Manual
@FichaDeLocacaoDevolucao
Esquema do Cenario: Alerta programação de entrega sem contato informado 
E selecionar "Locação"
E selecionar "Ficha de Locação"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
E clicar "Devolucao"
E selecionar <Devolucao>
E devolução esteja com <Status>
E tenha contato preenchido na ficha de locação 
E esteja habilitado o parâmetro "Preencher automaticamente os contatos do cadastro de pessoa na ficha de locação" com whatsapp selecionado
Quando clicar "Programar Entrega"
E não preenhder "ContatoFicha"
E não preenhder "Contato"
E não preencher "CelularWhatsApp"
E clicar "OK"
Então apresenta <MensagemDeRetorno>

Exemplos:
| FichaDeLocacao | Devolucao | Status       | MensagemDeRetorno                                        |
| 100416         | 100416-02 | Ag.devolucao | Você não cadastrou um contato/celular, deseja continuar? |



@Cenario21
@Manual
@FichaDeLocacaoDevolucao
Esquema do Cenario: Mais de 10 contatos cadastrados na ficha de locação
E selecionar "Locação"
E selecionar "Ficha de Locação"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
E clicar "Devolucao"
E selecionar <Devolucao>
E devolução esteja com <Status>
E tenha contato preenchido na ficha de locação 
E esteja habilitado o parâmetro "Preencher automaticamente os contatos do cadastro de pessoa na ficha de locação" com whatsapp selecionado
E tenha mais que 10 contatos na ficha de locação 
Quando clicar "Programar Entrega"
Então apresenta campos para preenchimento 

Exemplos:
| FichaDeLocacao | Devolucao | Status       |
| 100416         | 100416-02 | Ag.devolucao |



@Cenario22
@Automatizar
@FichaDeLocacaoRemessa
Esquema do Cenario: Vincular checklist operacional aos de equipamento automaticamente na remessa 
E selecionar "Locacão"
E selecionar <FichaDeLocacao>
E selecionar "Remessa"
E selecionar <Remessa>
E esteja com <Status>
E esteja com checklist de equipamento aprovados
E esteja com checklist operacional aprovados 
Quando clicar "Fazer Expedição"
Então vincula checklist operacional no chekclist de equipamento

Exemplos:
| FichaDeLocacao | Remessa   | Status   |
| 100416         | 100416-01 | Ag.envio |



@Cenario23
@Automatizar
@FichaDeLocacaoRemessa
Esquema do Cenario: Mais de um checklist operacional na vinculação checklist operacional aos de equipamento da remessa  
E selecionar "Locacão"
E selecionar <FichaDeLocacao>
E selecionar "Remessa"
E selecionar <Remessa>
E esteja com <Status>
E esteja com checklist de equipamento aprovados
E esteja com dois checklists operacionais aprovados 
Quando clicar "Fazer Expedição"
Então apresenta popup para vincular checklist operacional no chekclist de equipamento

Exemplos:
| FichaDeLocacao | Remessa   | Status   |
| 100416         | 100416-01 | Ag.envio |



@Cenario24
@Automatizar
@FichaDeLocacaoRemessa
Esquema do Cenario: Checklist com pendência na vinculação checklist operacional aos de equipamento da remessa  
E selecionar "Locacão"
E selecionar <FichaDeLocacao>
E selecionar "Remessa"
E selecionar <Remessa>
E esteja com <Status>
E esteja com checklist de equipamento com pendência
E esteja com checklists operacionaiscom pendência
Quando clicar "Fazer Expedição"
Então apresenta <MensagemDeRetorno> 

Exemplos:
| FichaDeLocacao | Remessa   | Status   | MensagemDeRetorno                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
| 100416         | 100416-01 | Ag.envio | Pelo motivo abaixo, esta operação não pôde ser executada:O patrimônio "7511-015" não possui checklist de conferência com equipamento em perfeito estado e que possa ser relacionado a essa remessa/devolução.Favor criar, executar e concluir um checklist de conferência para o mesmo, no cadastro de "Checklist de Equipamento".Verifique também no cadastro da empresa, aba "Parâmetros por Empresa", o campo "Expiração do Checklist (dias)" que é somado a data atual para validar a data de expiração do checklist, caso exista. |



@Cenario25
@Automatizar
@FichaDeLocacaoDevolucao
Esquema do Cenario: Vincular checklist operacional aos de equipamento automaticamente na devolução 
E selecionar "Locacão"
E selecionar <FichaDeLocacao>
E selecionar "Devolução"
E selecionar <Devolucao>
E esteja com <Status>
E esteja com checklist de equipamento aprovados
E esteja com checklist operacional aprovados 
Quando clicar "Fazer Expedição"
Então vincula checklist operacional no chekclist de equipamento

Exemplos:
| FichaDeLocacao | Remessa   | Status     |
| 100416         | 100365-02 | Ag.reserva |



@Cenario26
@Automatizar
@FichaDeLocacaoDevolucao
Esquema do Cenario: Mais de um checklist operacional na vinculação checklist operacional aos de equipamento da devolução  
E selecionar "Locacão"
E selecionar <FichaDeLocacao>
E selecionar "Devolução"
E selecionar <Devolucao>
E esteja com <Status>
E esteja com checklist de equipamento aprovados
E esteja com dois checklists operacionais aprovados 
Quando clicar "Fazer Expedição"
Então apresenta popup para vincular checklist operacional no chekclist de equipamento

Exemplos:
| FichaDeLocacao | Remessa   | Status     |
| 100416         | 100365-02 | Ag.reserva |



@Cenario27
@Automatizar
@FichaDeLocacaoDevolucao
Esquema do Cenario: Checklist com pendência na vinculação checklist operacional aos de equipamento da devolução
E selecionar "Locacão"
E selecionar <FichaDeLocacao>
E selecionar "Devolução"
E selecionar <Devolucao>
E esteja com <Status>
E esteja com checklist de equipamento com pendência
E esteja com checklists operacionaiscom pendência
Quando clicar "Fazer Expedição"
Então apresenta <MensagemDeRetorno> 

Exemplos:
| FichaDeLocacao | Remessa   | Status   | MensagemDeRetorno                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
| 100416         | 100365-02 | Ag.envio | Pelo motivo abaixo, esta operação não pôde ser executada:O patrimônio "7511-015" não possui checklist de conferência com equipamento em perfeito estado e que possa ser relacionado a essa remessa/devolução.Favor criar, executar e concluir um checklist de conferência para o mesmo, no cadastro de "Checklist de Equipamento".Verifique também no cadastro da empresa, aba "Parâmetros por Empresa", o campo "Expiração do Checklist (dias)" que é somado a data atual para validar a data de expiração do checklist, caso exista. |



@Cenario28
@Automatizar
@FichaDeLocacaoOM
Esquema do Cenario: Vincular checklist operacional aos de equipamento automaticamente na ordem de manutenção  
E selecionar "Locacão"
E selecionar <FichaDeLocacao>
E selecionar "Manutenção"
E selecionar <OM>
E esteja com <Status>
E esteja com checklist de equipamento aprovados
E esteja com checklist operacional aprovados 
Quando clicar "Concluir Execução"
Então vincula checklist operacional no chekclist de equipamento

Exemplos:
| FichaDeLocacao | Remessa | Status                                 |
| 100429         | 18122   | Oficina executando ordem de manutenção |



@Cenario29
@Automatizar
@FichaDeLocacaoOM
Esquema do Cenario: Mais de um checklist operacional na vinculação checklist operacional aos de equipamento da ordem de manutenção  
E selecionar "Locacão"
E selecionar <FichaDeLocacao>
E selecionar "Manutenção"
E selecionar <OM>
E esteja com <Status>
E esteja com checklist de equipamento aprovados
E esteja com dois checklists operacionais aprovados 
Quando clicar "Concluir Execução"
Então apresenta popup para vincular checklist operacional no chekclist de equipamento

Exemplos:
| FichaDeLocacao | Remessa | Status                                 |
| 100429         | 18122   | Oficina executando ordem de manutenção |



@Cenario30
@Automatizar
@FichaDeLocacaoOM
Esquema do Cenario: Checklist com pendência na vinculação checklist operacional aos de equipamento da ordem de manutenção
E selecionar "Locacão"
E selecionar <FichaDeLocacao>
E selecionar "Manutenção"
E selecionar <OM>
E esteja com <Status>
E esteja com checklist de equipamento com pendência
E esteja com checklists operacionaiscom pendência
Quando clicar "Concluir Execução"
Então apresenta <MensagemDeRetorno> 

Exemplos:
| FichaDeLocacao | Remessa | Status                                 | MensagemDeRetorno                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
| 100429         | 18122   | Oficina executando ordem de manutenção | Pelo motivo abaixo, esta operação não pôde ser executada:O patrimônio "7511-015" não possui checklist de conferência com equipamento em perfeito estado e que possa ser relacionado a essa remessa/devolução.Favor criar, executar e concluir um checklist de conferência para o mesmo, no cadastro de "Checklist de Equipamento".Verifique também no cadastro da empresa, aba "Parâmetros por Empresa", o campo "Expiração do Checklist (dias)" que é somado a data atual para validar a data de expiração do checklist, caso exista. |



@Cenario31
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Adicionar ficha de locação com ficha de referência no cadastro de pessoa
E selecionar "Locacão"
E clicar "Adicionar"
Quando selecionar <Cliente> com ficha referência informado
Então informa campos igual a ficha referência
E clicar em "Salvar"
 
Exemplos:
| Cliente |
| 1       |



@Cenario32
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Adicionar ficha de locação com parâmetro Habilitar O Processo Projeto Automatico desmarcado
E selecionar "Locacão"
Quando clicar "Adicionar"
E selecionar <Cliente>
E selecionar <AtendenteVendedor>
E clicar em "Salvar"
Então não cria <Projeto> e insere na ficha de locação, no campo "Projeto" da aba "Complemento"
 
Exemplos:
| Cliente | AtendenteVendedor | Projeto |
| 1       | 2                 |         |



@Cenario33
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Adicionar ficha de locação com parâmetro Habilitar O Processo Projeto Automatico marcado
E selecionar "Locacão"
Quando clicar "Adicionar"
E selecionar <Cliente>
E selecionar <AtendenteVendedor>
E clicar em "Salvar"
Então cria <Projeto> e insere na ficha de locação, no campo "Projeto" da aba "Complemento"
 
Exemplos:
| Cliente | AtendenteVendedor | Projeto                    |
| 1       | 2                 | [Nº FICHA] – [NOMECLIENTE] |



@Cenario34
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Adicionar ficha de locação com parâmetro Habilitar O Processo Projeto Automatico marcado mas com projeto preenchido
E selecionar "Locacão"
Quando clicar "Adicionar"
E selecionar <Cliente>
E selecionar <AtendenteVendedor>
E selecionar <Projeto> na aba Complemento
E clicar em "Salvar"
Então não cria <Projeto> e mantém projeto informado, no campo "Projeto" da aba "Complemento"
 
Exemplos:
| Cliente | AtendenteVendedor | Projeto   |
| 1       | 2                 | 1 - Teste |



@Cenario35
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Cadastrar comissão no serviço extra
E selecionar "Locacão"
E selecionar "Ficha de locação"
E clicar "Pesquisar"
E selecionar "Ficha de locação"
E esteja com serviço extra
E selecionar "Serviço Extra"
Quando selecionar aba "Comissão"
E clicar "Adicionar"
E inserir <Vendedor>
E clicar em "Salvar"
Então salva comissão com sucesso

Exemplos:
| Vendedor |
| 1        |



@Cenario36
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Alterar comissão no serviço extra
E selecionar "Locacão"
E selecionar "Ficha de locação"
E clicar "Pesquisar"
E selecionar "Ficha de locação"
E esteja com serviço extra
E selecionar "Serviço Extra"
Quando selecionar aba "Comissão"
E clicar "Alterar comissão"
E alterar <Vendedor>
E alterar <BaseComissao>
E alterar <Categoria>
E alterar <Comissao>
E alterar <VlComissao>
E clicar em "Salvar"
Então salva comissão com sucesso

Exemplos:
| Vendedor | BaseComissao | Categoria | Comissao | VlComissao |
| 1        | 2            | Teste     | 5        | 5          |



@Cenario37
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Alterar vencimento da ficha de locação
E selecionar "Locacão"
E clicar "Adicionar"
Quando selecionar <Cliente>
E preencher campos disponíveis
E clicar em "Salva"
E Clicar "Alterar Vencimento"
E selecionar <Opcao>
E informar <CondPagamento>
E clicar em "Ok"
Então salva condições de pagamento
 
Exemplos:
| Cliente | Opcao                 | CondPagamento |
| 1       | Condição de pagamento | Vista         |



@Cenario38
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Alterar vencimento da ficha de locação
E selecionar "Locacão"
E clicar "Adicionar"
Quando selecionar <Cliente>
E preencher campos disponíveis
E clicar em "Salva"
E Clicar "Alterar Vencimento"
E selecionar <Opcao>
E informar <Calcular>
E informar <NumDias>
E informar <Ajuste>
E informar <DiasDaSeamana>
E clicar em "Ok"
Então salva condições de pagamento
 
Exemplos:
| Cliente | Opcao          | Calcular                | NumDias | Ajuste    | DiasDaSeamana |
| 1       | Número de dias | A partir da data inicia | 10      | Adiar     | Seg           |
| 1       | Número de dias | A partir do faturamento | 10      | Antecipar | Ter           |



@Cenario39
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Alterar vencimento da ficha de locação
E selecionar "Locacão"
E clicar "Adicionar"
Quando selecionar <Cliente>
E preencher campos disponíveis
E clicar em "Salva"
E Clicar "Alterar Vencimento"
E selecionar <Opcao>
E informar <Calcular>
E informar <Dia>
E informar <Ajuste>
E informar <DiasDaSeamana>
E clicar em "Ok"
Então salva condições de pagamento
 
Exemplos:
| Cliente | Opcao          | Calcular              | Dia | Ajuste              | DiasDaSeamana |
| 1       | Número de dias | Dia fixo mês atual    | 10  | Adiar               | Qua           |
| 1       | Número de dias | Dia fixo mês seguinte | 10  | Sem ajuste de datas | Qui           |



@Cenario40
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Alterar vencimento da ficha de locação
E selecionar "Locacão"
E clicar "Adicionar"
Quando selecionar <Cliente>
E preencher campos disponíveis
E clicar em "Salva"
E Clicar "Alterar Vencimento"
E selecionar <Opcao>
E informar <Calcular>
E informar <Dia>
E informar <Janela>
E informar <Ajuste>
E informar <DiasDaSeamana>
E clicar em "Ok"
Então salva condições de pagamento
 
Exemplos:
| Cliente | Opcao          | Calcular                                    | Dia | Janela | Ajuste | DiasDaSeamana |
| 1       | Número de dias | Dia fixo com janela a partir do faturamento | 10  | 60     | Adiar  | Sex           |



@Cenario41
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Requisitar material dentro da ordem de manutenção com produto com dados complementares de peça
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
E equipamento esteja com dados de peça preenchido 
Quando clicar "Requisistar Material"
E clicar "Requisitar"
E selecionar <Produto>
E clicar "Ok" 
Então grava o item 
E grava informações comlementares na requisição 

Exemplos:
| OrdemDeManutencao | Equipamento            | Produto    |
| 1234              | Acabadorra de Concreto | Peça Teste |



@Cenario42
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Requisitar material dentro da ordem de manutenção com produto sem dados complementares de peça 
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
E equipamento esteja sem os dados de peça preenchido 
Quando clicar "Requisistar Material"
E clicar "Requisitar"
E selecionar <Produto>
E clicar "Ok" 
Então grava o item 
E informações complementares não são preenchidas

Exemplos: 
| OrdemDeManutencao | Equipamento            | Produto    |
| 1234              | Acabadorra de Concreto | Peça Teste |



@Cenario43
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Requisitar material dentro da ordem de manutenção com produto com informações de peças incompletas  
E selecionar "Manutenção"
E selecionar "Ordem de Manutenção"
E clicar "Pesquisar"
E selecionar <OrdemDeManutencao>
E ordem de manutenção esteja com <Equipamento>
E equipamento esteja com os dados de peça incompletos  
Quando clicar "Requisistar Material"
E clicar "Requisitar"
E selecionar <Produto>
E clicar "Ok" 
Então grava o item 
E informações complementares são preenchidas como estão no cadastro do produto 

Exemplos: 
| OrdemDeManutencao | Equipamento            | Produto    |
| 1234              | Acabadorra de Concreto | Peça Teste |



@Cenario44
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Gerar NF de Venda Loc com validação do parâmetro geral Sit. Tributaria Simples Remessa (Nota fiscal > Parâmetros 1)
E selecionar "Locacão"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
E esteja aprovado
Quando clicado "Venda Loc"
E clicar "+Adicionar"
E marcar <Quantidade>
E clicar "Gerar Nota Simbólica"
E clicar "Própria"
E clicar "Ok"
Então gera NF com validação ST do CFOP cadastrado
 
Exemplos:
| FichaDeLocacao | Quantidade |
| 3456           | 1          |



@Cenario45
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Gerar NF de Venda Loc com validação do parâmetro geral Sit. Tributaria Simples Remessa (Nota fiscal > Parâmetros 1)
E selecionar "Locacão"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
E esteja aprovado
Quando clicado "Venda Loc"
E clicar "+Adicionar"
E marcar <Quantidade>
E clicar "Gerar Nota Simbólica"
E clicar "Terceiro"
E selecionar "NF-e (Modelo 55)"
E selecionar "XML"
E clicar "Ok"
Então gera NF com validação ST do CFOP cadastrado
 
Exemplos:
| FichaDeLocacao | Quantidade |
| 3456           | 1          |



@Cenario46
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Gerar NF de Venda Loc com validação do parâmetro geral Sit. Tributaria Simples Remessa (Nota fiscal > Parâmetros 1)
E selecionar "Locacão"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
E esteja aprovado
Quando clicado "Venda Loc"
E clicar "+Adicionar"
E marcar <Quantidade>
E clicar "Gerar Nota Simbólica"
E clicar "Terceiro"
E selecionar "Nota Fiscal (modelo 1)"
E inserir <DataEmissao>
E inserir <Serie>
E inserir <NumeroDaNota>
E clicar "Ok"
Então gera NF com validação ST do CFOP cadastrado
 
Exemplos:
| FichaDeLocacao | Quantidade | DataEmissao | Serie | NumeroDaNota |
| 3456           | 1          | DD/MM/AAAA  | 1     | 001          |



@Cenario47
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Inserir consumível com estoque unificado 
E esteja com parâmetro "Exibir consumível de todo o estoque" configurado
E selecionar "Locacão"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
Quando clicado "Consumível"
E selecionar <TipoFatura>
E clicar "+"
E selecionar <Produto> 
E preencher <Quantidade>
E preencher <ValorUnitario>
E clicar "Ok"
E clicar "Sim"
Então gera serviço extra 
E cria movimentação interna de estoque 
 
Exemplos:
| FichaDeLocacao | TipoFatura                                                                            | Produto                 | Quantidade | ValorUnitario |
| 3701A          | C - Fatura junto com a locação, reteando o valor do serviço entre os itens de locação | 22 Taruirinha de parede | 1          | 10,00         |



@Cenario48
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Cancelar inserção de consumível com estoque unificado 
E esteja com parâmetro "Exibir consumível de todo o estoque" configurado
E selecionar "Locacão"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
Quando clicado "Consumível"
E selecionar <TipoFatura>
E clicar "+"
E selecionar <Produto> 
E preencher <Quantidade>
E preencher <ValorUnitario>
E clicar "Cancelar"
Então Não grava os dados 

Exemplos:
| FichaDeLocacao | TipoFatura                                                                            | Produto                 | Quantidade | ValorUnitario |
| 3701A          | C - Fatura junto com a locação, reteando o valor do serviço entre os itens de locação | 22 Taruirinha de parede | 1          | 10,00         |



@Cenario49
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Inserir consumível com estoque unificado sem parâmetro marcado e sem estoque
E não esteja com parâmetro "Exibir consumível de todo o estoque" configurado
E não esteja com estoque para o consumível disponível 
E selecionar "Locacão"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
Quando clicado "Consumível"
E selecionar <TipoFatura>
E clicar "+"
E selecionar <Produto> 
Então não seleciona o produto por falta de estoque 

Exemplos:
| FichaDeLocacao | TipoFatura                                                                            | Produto                 |
| 3701A          | C - Fatura junto com a locação, reteando o valor do serviço entre os itens de locação | 22 Taruirinha de parede |



@Cenario50
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Inserir consumível com estoque unificado sem parâmetro marcado 
E não esteja com parâmetro "Exibir consumível de todo o estoque" configurado
E selecionar "Locacão"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
Quando clicado "Consumível"
E selecionar <TipoFatura>
E clicar "+"
E selecionar <Produto> 
E preencher <Quantidade>
E preencher <ValorUnitario>
E clicar "Ok"
E clicar "Sim"
Então gera serviço extra 
E cria movimentação interna de estoque da empresa logada 

Exemplos:
| FichaDeLocacao | TipoFatura                                                                            | Produto                 | Quantidade | ValorUnitario |
| 3701A          | C - Fatura junto com a locação, reteando o valor do serviço entre os itens de locação | 22 Taruirinha de parede | 1          | 10,00         |



@Cenario51
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Inserir consumível sem estoque unificado
E não esteja com parâmetro "Exibir consumível de todo o estoque" configurado
E selecionar "Locacão"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
Quando clicado "Consumível"
E selecionar <TipoFatura>
E clicar "+"
E selecionar <Produto> 
E preencher <Quantidade>
E preencher <ValorUnitario>
E clicar "Ok"
E clicar "Sim"
Então gera serviço extra 
E cria movimentação interna de estoque da empresa logada 

Exemplos:
| FichaDeLocacao | TipoFatura                                                                            | Produto                 | Quantidade | ValorUnitario |
| 3701A          | C - Fatura junto com a locação, reteando o valor do serviço entre os itens de locação | 22 Taruirinha de parede | 1          | 10,00         |



@Cenario52
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Gerar NF de Venda Loc com validação do "Parâmetro Geral" aba "Ordem Manutenção" sub aba "Parâmetro 4"
E selecionar "Locacão"
E clicar "Pesquisar"
E selecionar <FichaDeLocacao>
E esteja aprovado
Quando clicado "Venda Loc"
E clicar "+Adicionar"
E marcar <Quantidade>
E clicar "Gerar Nota Simbólica"
E clicar "Própria"
E clicar "Ok"
Então não gera NF

Exemplos:
| FichaDeLocacao | Quantidade |
| 3456           | 1          |



@Cenario53
@Automatizar
@FichaDeLocacaoRemessa
Esquema do Cenario: Gerar documento na remessa na nova estrutura de pasta 
E esteja com o parâmetro "Data de Início da Nova Estrutura de Documentos" no <estado>
E esteva com parametro "Separar pastas por empresa" <configurado>
E selecionar <FichaDeLocacao>
E clicar <remessa>
Quando e gerar <documento>
Então gera <arquivo> no <diretorio> 

Exemplos:
| estado | configurado | fichaDeLocacao | remessa | documento      | arquivo                     | diretorio                                 |
| ativo  | desmarcado  | 108            | 2       | Gerar Proposta | orc-locacao 000108-01-rev02 | C:\sisloc\dados\locacao\110332\orcamentos |



@Cenario54
@Automatizar
@FichaDeLocacaoDevolucao
Esquema do Cenario: Gerar documento na devolução na nova estrutura de pasta 
E esteja com o parâmetro "Data de Início da Nova Estrutura de Documentos" no <estado>
E esteva com parametro "Separar pastas por empresa" <configurado>
E selecionar <FichaDeLocacao>
E clicar <devolucao>
Quando e gerar <documento>
Então gera <arquivo> no <diretorio> 

Exemplos:
| estado | configurado | fichaDeLocacao | devolucao | documento | arquivo                  | diretorio                                   |
| ativo  | desmarcado  | 108            | 2         | Impressão | comp-devolucao 000108-01 | C:\sisloc\dados\locacao\110332\comprovantes |



@Cenario55
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Gerar documento na venda locados na nova estrutura de pasta 
E esteja com o parâmetro "Data de Início da Nova Estrutura de Documentos" no <estado>
E esteva com parametro "Separar pastas por empresa" <configurado>
E selecionar <FichaDeLocacao>
E clicar <VendaLoc>
Quando e gerar <documento>
Então gera <arquivo> no <diretorio> 

Exemplos:
| estado | configurado | fichaDeLocacao | VendaLoc | documento | arquivo                  | diretorio                                   |
| ativo  | desmarcado  | 108            | 1        | Impressão | comp-devolucao 000108-01 | C:\sisloc\dados\locacao\110332\comprovantes |



@Cenario56
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Gerar documento na venda dev na nova estrutura de pasta 
E esteja com o parâmetro "Data de Início da Nova Estrutura de Documentos" no <estado>
E esteva com parametro "Separar pastas por empresa" <configurado>
E selecionar <FichaDeLocacao>
E clicar <VendaDev>
Quando e gerar <documento>
Então gera <arquivo> no <diretorio> 

Exemplos:
| estado | configurado | fichaDeLocacao | VendaDev | documento      | arquivo          | diretorio             |
| ativo  | desmarcado  | 108            | 1        | Gerar Proposta | orc-venda 001548 | C:\sisloc\dados\venda |



@Cenario57
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Gerar documento na manutenção na nova estrutura de pasta 
E esteja com o parâmetro "Data de Início da Nova Estrutura de Documentos" no <estado>
E esteva com parametro "Separar pastas por empresa" <configurado>
E selecionar <FichaDeLocacao>
E clicar <manutencao>
Quando e gerar <documento>
Então gera <arquivo> no <diretorio> 

Exemplos:
| estado | configurado | fichaDeLocacao | manutencao | documento  | arquivo                  | diretorio                  |
| ativo  | desmarcado  | 108            | 1          | Relatórios | m_relatorio_001054-rev01 | C:\sisloc\dados\manutencao |



@Cenario58
@Automatizar
@FichaDeLocacao
Esquema do Cenario: Gerar documento no pedido de compra na nova estrutura de pasta 
E esteja com o parâmetro "Data de Início da Nova Estrutura de Documentos" no <estado>
E esteva com parametro "Separar pastas por empresa" <configurado>
E selecionar <FichaDeLocacao>
E clicar <compra>
Quando e gerar <documento>
Então gera <arquivo> no <diretorio> 

Exemplos:
| estado | configurado | fichaDeLocacao | compra | documento | arquivo                    | diretorio              |
| ativo  | desmarcado  | 108            | 1522   | Impressao | orc-compra001521.htm-rev01 | C:\sisloc\dados\compra |

