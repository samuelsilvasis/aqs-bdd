#language: pt
#DevolucaoDeLocacao
#Delphi


Funcionalidade: Cadastrar devolução de equipamento para gerenciar retono dos equipamentos
  Como cadastrar equipamentos na devolução na ficha de locação
  Eu quero gerenciar equipamentos devolvidos
  Para registar equipamentos que estão sendo devolvidos para a locadora


@Cenario1
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar devolução de locação com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar devolução de locação
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E selecionar aba "Campos adicionais"
E preencher campo <ResponsavelTransporte>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| ResponsavelTransporte |
| Cliente               |



@Cenario3
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar devolução de locação e informar quantidade de itens de devolução
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E selecionar aba "Campos adicionais"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Devolução"
E preencher <Devolucao>
E clicar em "Gravar"
Então grava itnes da remessa

Exemplos:
| Devolucao |
| 1         |



@Cenario4
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar devolução de locação e informar quantidade acima da quantidade disponível de itens de devolução
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E selecionar aba "Campos adicionais"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Devolução"
E preencher <Devolucao>
E clicar em "Gravar"
Então emite <MensagemDeRetorno>

Exemplos:
| Devolucao | MensagemDeRetorno                                                                                                 |
| 3         | Erro gravando pedido de devolução de equipamentos. Quantidade deve ser menor ou igual ao saldo atualmente locado. |



@Cenario5
@Automatizar
@DevolucaoDeLocacao
Cenario: Cadastrar devolução de locação e zerar quantidade
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E selecionar aba "Campos adicionais"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Devolução"
E clicar "Zerar quantidade"
Então informa a quantidade de devolução zerado
E clicar em "Gravar"
Então não grava quantidade a ser devolvido.



@Cenario6
@Automatizar
@DevolucaoDeLocacao
Cenario: Cadastrar devolução de locação e informar quantidade total da devolução
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E selecionar aba "Campos adicionais"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Devolução"
E clicar "Devolução Total"
Então informa a quantidade total de itens
E clicar em "Gravar"
Então grava quantidade a ser devolvido.



@Cenario7
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar devolução de locação e aprovar
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E selecionar aba "Campos adicionais"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Devolução"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da devolução
E clicar "Aprovar Devolução"
Então emite <MensagemDeRetorno>
E clicar em "Sim"
E grava itens da devolução

Exemplos:
| MensagemDeRetorno                            |
| Confirma a aprovação do pedido de devolução? |



@Cenario8
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar devolução de locação e aprovar sem itens de devolução
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E selecionar aba "Campos adicionais"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Aprovar Devolução"
E clicar "Ok"
Então emite <MensagemDeRetorno>

Exemplos:
| MensagemDeRetorno                                 |
| Pedido de devolução não possui itens cadastrados. |



@Cenario9
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar devolução de locação e fazer expedição
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E selecionar aba "Campos adicionais"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Devolução"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da devolução
E clicar "Aprovar Devolução"
E clicar "Gravar"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados

Exemplos:
| MensagemDeRetorno1                                | MensagemDeRetorno2                                                       |
| Pedido de devolução não possui itens cadastrados. | Ao confirmar, será gerada a movimentação de estoque. Confirma a geração? |



@Cenario10
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar devolução de locação e gerar NF
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E selecionar aba "Campos Adicionais"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Devolução"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da devolução
E clicar "Aprovar Devolução"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E validar campo Gerar NF "Sim"
E clicar em "Gerar Nota Devolução"
E clicar "Ok"
E grava campo "Código nota fiscal" da NF

Exemplos:
| MensagemDeRetorno1                                | MensagemDeRetorno2                                                       |
| Pedido de devolução não possui itens cadastrados. | Ao confirmar, será gerada a movimentação de estoque. Confirma a geração? |



@Cenario11
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar devolução de locação e gerar NF com informação de substituição de equipamentos
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E selecionar aba "Campos Adicionais"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Devolução"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da devolução
E clicar "Aprovar Devolução"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E validar campo Gerar NF "Sim"
E clicar em "Gerar Nota de Devolução"
E validar parâmetro geral "Máscara para geração das informações sobre" a tag "[SUBSTITUICAO]" na aba Nota fiscal, subaba Parâmetros 1
E clicar "Ok"
E grava campo "Código nota fiscal" da NF
E insere equipametos substituídos na observação da NF

Exemplos:
| MensagemDeRetorno1                                | MensagemDeRetorno2                                                       |
| Pedido de devolução não possui itens cadastrados. | Ao confirmar, será gerada a movimentação de estoque. Confirma a geração? |



@Cenario12
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar devolução de locação e gerar NF sem informação de substituição de equipamentos
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E selecionar aba "Campos Adicionais"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Devolução"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da devolução
E clicar "Aprovar Devolução"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E validar campo Gerar NF "Sim"
E clicar em "Gerar Nota de Devolução"
E validar parâmetro geral "Máscara para geração das informações sobre" a tag "[SUBSTITUICAO]" na aba Nota fiscal, subaba Parâmetros 1
E clicar "Ok"
E grava campo "Código nota fiscal" da NF
E não insere equipametos substituídos na observação da NF

Exemplos:
| MensagemDeRetorno1                                | MensagemDeRetorno2                                                       |
| Pedido de devolução não possui itens cadastrados. | Ao confirmar, será gerada a movimentação de estoque. Confirma a geração? |



@Cenario13
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Estonar devolução de locação com gerar NF
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E selecionar aba "Campos Adicionais"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Devolução"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da devolução
E clicar "Aprovar Devolução"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E validar campo Gerar NF "Sim"
E clicar em "Gerar Nota Devolução"
E clicar "Ok"
E grava campo "Código nota fiscal" da NF"
E clicar "Estonar Nota Devolução"
E emite <MensagemDeRetorno3>
E apaga NF e remove campo "Código nota fiscal" da NF"

Exemplos:
| MensagemDeRetorno1                                | MensagemDeRetorno2                                                       | MensagemDeRetorno3                            |
| Pedido de devolução não possui itens cadastrados. | Ao confirmar, será gerada a movimentação de estoque. Confirma a geração? | Confirma o estorno da geração da nota fiscal? |



@Cenario14
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar avaria na devolução de locação com quantidade total e cancelar a edição
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E clicar "Itens da Devolução"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da devolução
E clicar "Aprovar Devolução"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
E grava dados
E clicar em "Avaria"
E informar <Quantidade>
E informar <Nivel>
E clicar "Cancelar"
Então não grava dados e retorna para tela de devolução

Exemplos:
| MensagemDeRetorno1                                | MensagemDeRetorno2                                                       | Quantidade | Nivel |
| Pedido de devolução não possui itens cadastrados. | Ao confirmar, será gerada a movimentação de estoque. Confirma a geração? | 1          | 1     |



@Cenario15
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar avaria na devolução de locação com quantidade total e gravar a edição
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E clicar "Itens da Devolução"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da devolução
E clicar "Aprovar Devolução"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
E grava dados
E clicar em "Avaria"
E informar <Quantidade>
E informar <Nivel>
E clicar "Grava"
E grava dados
E clicar em "Avaria"
Então dados estão mantidos

Exemplos:
| MensagemDeRetorno1                                | MensagemDeRetorno2                                                       | Quantidade | Nivel |
| Pedido de devolução não possui itens cadastrados. | Ao confirmar, será gerada a movimentação de estoque. Confirma a geração? | 1          | 1     |



@Cenario16
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar avaria na devolução de locação com quantidade total e gerar proposta
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E clicar "Itens da Devolução"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da devolução
E clicar "Aprovar Devolução"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
E grava dados
E clicar em "Avaria"
E informar <Quantidade>
E informar <Nivel>
E clicar "Gerar proposta"
Então emite relatório

Exemplos:
| MensagemDeRetorno1                                | MensagemDeRetorno2                                                       | Quantidade | Nivel |
| Pedido de devolução não possui itens cadastrados. | Ao confirmar, será gerada a movimentação de estoque. Confirma a geração? | 1          | 1     |



@Cenario17
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar avaria na devolução de locação com quantidade total e gerar serviço extra do tipo serviço único
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E clicar "Itens da Devolução"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da devolução
E clicar "Aprovar Devolução"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
E grava dados
E clicar em "Avaria"
E informar <Quantidade>
E informar <Nivel>
E clicar "Gerar Serviço Extra"
E selecionar "Serviço Único"
E informar <Tipo>
E informar <Servico>
E clicar "Ok"
Então gera serviço extra

Exemplos:
| MensagemDeRetorno1                                | MensagemDeRetorno2                                                       | Quantidade | Nivel | Tipo  | Servico |
| Pedido de devolução não possui itens cadastrados. | Ao confirmar, será gerada a movimentação de estoque. Confirma a geração? | 1          | 1     | Teste | Limpeza |



@Cenario18
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar avaria na devolução de locação com quantidade total e gerar serviço extra do tipo vários serviços
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E clicar "Itens da Devolução"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da devolução
E clicar "Aprovar Devolução"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
E grava dados
E clicar em "Avaria"
E informar <Quantidade>
E informar <Nivel>
E clicar "Gerar Serviço Extra"
E selecionar "Vários serviços"
E informar <Tipo>
E informar <Servico>
E clicar "Ok"
Então gera serviço extra

Exemplos:
| MensagemDeRetorno1                                | MensagemDeRetorno2                                                       | Quantidade | Nivel | Tipo  | Servico |
| Pedido de devolução não possui itens cadastrados. | Ao confirmar, será gerada a movimentação de estoque. Confirma a geração? | 1          | 1     | Teste | Limpeza |



@Cenario19
@Automatizar
@DevolucaoDeLocacao
Cenario: Estornar avaria na devolução de locação
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Pesquisar" devolução com avaria
E clicar "Avaria"
E clicar "Estornar avaria"
Então estorna serviço extra de avaria



@Cenario20
@Automatizar
@DevolucaoDeLocacao
Cenario: Estornar avaria na devolução de locação já faturado
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Pesquisar" devolução com avaria
E clicar "Avaria"
E clicar "Estornar avaria"
Então não estorna serviço extra de avaria



@Cenario21
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar devolução de locação e gerar NF com validação do parâmetro geral Sit. Tributaria Simples Remessa (Nota fiscal > Parâmetros 1)
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E selecionar aba "Campos Adicionais"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Devolução"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da devolução
E clicar "Aprovar Devolução"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E validar campo Gerar NF "Sim"
E clicar em "Gerar Nota Devolução"
E clicar "Própria"
E clicar "Ok"
E valida ST do CFOP cadastrado
E grava campo "Código nota fiscal" da NF

Exemplos:
| MensagemDeRetorno1                                | MensagemDeRetorno2                                                       |
| Pedido de devolução não possui itens cadastrados. | Ao confirmar, será gerada a movimentação de estoque. Confirma a geração? |



@Cenario22
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar devolução de locação e gerar NF com validação do parâmetro geral Sit. Tributaria Simples Remessa (Nota fiscal > Parâmetros 1)
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E selecionar aba "Campos Adicionais"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Devolução"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da devolução
E clicar "Aprovar Devolução"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E validar campo Gerar NF "Sim"
E clicar em "Gerar Nota Devolução"
E clicar "Terceiro"
E selecionar "NF-e (Modelo 55)"
E selecionar "XML"
E clicar "Ok"
E valida ST do CFOP cadastrado
E grava campo "Código nota fiscal" da NF

Exemplos:
| MensagemDeRetorno1                                | MensagemDeRetorno2                                                       |
| Pedido de devolução não possui itens cadastrados. | Ao confirmar, será gerada a movimentação de estoque. Confirma a geração? |



@Cenario23
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar devolução de locação e gerar NF com validação do parâmetro geral Sit. Tributaria Simples Remessa (Nota fiscal > Parâmetros 1)
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E selecionar aba "Campos Adicionais"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Devolução"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da devolução
E clicar "Aprovar Devolução"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E validar campo Gerar NF "Sim"
E clicar em "Gerar Nota Devolução"
E clicar "Terceiro"
E selecionar "Nota Fiscal (modelo 1)"
E inserir <DataEmissao>
E inserir <Serie>
E inserir <NumeroDaNota>
E clicar "Ok"
E valida ST do CFOP cadastrado
E grava campo "Código nota fiscal" da NF

Exemplos:
| MensagemDeRetorno1                                | MensagemDeRetorno2                                                       | DataEmissao | Serie | NumeroDaNota |
| Pedido de devolução não possui itens cadastrados. | Ao confirmar, será gerada a movimentação de estoque. Confirma a geração? | DD/MM/AAAA  | 1     | 001          |



@Cenario24
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar remessa de locação e inserir equipamento com conjunto em manutenção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Devolução"
E inserir <EquipamentoConjunto>
E preencher campos disponíveis
E clicar em "Gravar"
E emite <MensagemDeRetorno>
Então não grava dados

Exemplos:
| EquipamentoConjunto | MensagemDeRetorno                  |
| Caminhão            | Equipamento conjunto em manutenção |



@Cenario25
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar devolução de locação e gerar NF com validação do parâmetro geral de NF-e emitido por terceiros (Nota fiscal > Parâmetros 4)
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E selecionar aba "Campos Adicionais"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Devolução"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da devolução
E clicar "Aprovar Devolução"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E validar campo Gerar NF "Sim"
E clicar em "Gerar Nota Devolução"
E valida parâmetro <ImportarXMLDevolucaoDeLocacaoEValidar> em parâmetros geral, aba "Nota fiscal" e sub aba "Parâmetros 4"
E clicar "Própria"
E clicar "Ok"
E valida ST do CFOP cadastrado
E grava campo "Código nota fiscal" da NF

Exemplos:
| MensagemDeRetorno1                                | MensagemDeRetorno2                                                       | ImportarXMLDevolucaoDeLocacaoEValidar |
| Pedido de devolução não possui itens cadastrados. | Ao confirmar, será gerada a movimentação de estoque. Confirma a geração? | Validar quantidade de itens/NCM       |



@Cenario26
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar devolução de locação e gerar NF com validação do parâmetro geral de NF-e emitido por terceiros (Nota fiscal > Parâmetros 4)
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E selecionar aba "Campos Adicionais"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Devolução"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da devolução
E clicar "Aprovar Devolução"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E validar campo Gerar NF "Sim"
E clicar em "Gerar Nota Devolução"
E valida parâmetro <ImportarXMLDevolucaoDeLocacaoEValidar> em parâmetros geral, aba "Nota fiscal" e sub aba "Parâmetros 4"
E clicar "Terceiro"
E selecionar "NF-e (Modelo 55)"
E selecionar "XML"
E clicar "Ok"
E valida ST do CFOP cadastrado
E grava campo "Código nota fiscal" da NF

Exemplos:
| MensagemDeRetorno1                                | MensagemDeRetorno2                                                       | ImportarXMLDevolucaoDeLocacaoEValidar |
| Pedido de devolução não possui itens cadastrados. | Ao confirmar, será gerada a movimentação de estoque. Confirma a geração? | Validar quantidade de itens/NCM       |



@Cenario27
@Automatizar
@DevolucaoDeLocacao
Esquema do Cenario: Cadastrar devolução de locação e gerar NF com validação do parâmetro geral de NF-e emitido por terceiros (Nota fiscal > Parâmetros 4)
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Devolução"
Quando clicar em "Adicionar"
E selecionar aba "Campos Adicionais"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Devolução"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da devolução
E clicar "Aprovar Devolução"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E validar campo Gerar NF "Sim"
E clicar em "Gerar Nota Devolução"
E clicar "Terceiro"
E selecionar "Nota Fiscal (modelo 1)"
E inserir <DataEmissao>
E inserir <Serie>
E inserir <NumeroDaNota>
E clicar "Ok"
E valida ST do CFOP cadastrado
E grava campo "Código nota fiscal" da NF

Exemplos:
| MensagemDeRetorno1                                | MensagemDeRetorno2                                                       | DataEmissao | Serie | NumeroDaNota |
| Pedido de devolução não possui itens cadastrados. | Ao confirmar, será gerada a movimentação de estoque. Confirma a geração? | DD/MM/AAAA  | 1     | 001          |