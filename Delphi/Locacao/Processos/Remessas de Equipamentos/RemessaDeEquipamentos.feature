#language: pt
#RemessaDeLocacao
#Delphi


Funcionalidade: Cadastrar remessa de equipamento para gerenciar a locação dos equipamentos
  Como cadastrar equipamentos na remessa na ficha de locação
  Eu quero gerenciar equipamentos locados
  Para registar equipamentos que estão sendo locados para clientes


@Cenario1
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar remessa de locação com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>

Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar remessa de locação
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
E selecionar aba "Remessa de equipamentos"
E preencher campo <CobrarAPartirDeDt>
E preencher campo <CobrarAPartirDeHr>
E preencher campo <PrevisaoRemessaDt>
E preencher campo <PrevisaoRemessaHr>
E preencher campo <ResponsavelTransporte>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| CobrarAPartirDeDt | CobrarAPartirDeHr | PrevisaoRemessaDt | PrevisaoRemessaHr | ResponsavelTransporte |
| 21/09/2024        | 10:00             | 21/09/2024        | 10:00             | Cliente               |



@Cenario3
@Automatizar
@RemessaDeLocacao
Cenario: Cadastrar remessa de locação e inserir itens de locação
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
E selecionar aba "Remessa de equipamentos"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Remessa"
E preencher campos disponíveis
E clicar em "Gravar"
Então grava itnes da remessa



@Cenario4
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar remessa de locação e aprovar remessa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
E selecionar aba "Remessa de equipamentos"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Remessa"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da remessa
E clicar "Aprovar Remessa"
E clicar "Ok"
E emite <MensagemDeRetorno>
E clicar em "Sim"
Então grava dados

Exemplos:
| MensagemDeRetorno                          |
| Confirma a aprovação do pedido de remessa? |



@Cenario5
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar remessa de locação e aprovar remessa sem itens de locação
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
E selecionar aba "Remessa de equipamentos"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Aprovar Remessa"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
Então emite <MensagemDeRetorno2>

Exemplos:
| MensagemDeRetorno1                         | MensagemDeRetorno2                                        |
| Confirma a aprovação do pedido de remessa? | Remessa 003265-03 : Remessa não possui itens cadastrados. |



@Cenario6
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar remessa de locação e fazer expedição
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
E selecionar aba "Remessa de equipamentos"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Remessa"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da remessa
E clicar "Aprovar Remessa"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados

Exemplos:
| MensagemDeRetorno1                         | MensagemDeRetorno2  |
| Confirma a aprovação do pedido de remessa? | Confirma a geração? |



@Cenario7
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar remessa de locação e gerar NF
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
E selecionar aba "Remessa de equipamentos"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Remessa"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da remessa
E clicar "Aprovar Remessa"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E clicar em "Gerar Nota de Remessa"
E emite <MensagemDeRetorno3>
E clicar "Ok"
E grava campo "Cód. Nf" da NF

Exemplos:
| MensagemDeRetorno1                         | MensagemDeRetorno2  | MensagemDeRetorno3                  |
| Confirma a aprovação do pedido de remessa? | Confirma a geração? | Emitir somente a nota desta remessa |



@Cenario8
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar remessa de locação e gerar NF com informação de substituição de equipamentos
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
E selecionar aba "Remessa de equipamentos"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Remessa"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da remessa
E clicar "Aprovar Remessa"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E clicar em "Gerar Nota de Remessa"
E validar parâmetro geral "Máscara para geração das informações sobre" a tag "[SUBSTITUICAO]" na aba Nota fiscal, subaba Parâmetros 1
E emite <MensagemDeRetorno3>
E clicar "Ok"
E grava campo "Cód. Nf" da NF
E insere equipametos substituídos na observação da NF

Exemplos:
| MensagemDeRetorno1                         | MensagemDeRetorno2  | MensagemDeRetorno3                  |
| Confirma a aprovação do pedido de remessa? | Confirma a geração? | Emitir somente a nota desta remessa |



@Cenario9
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar remessa de locação e gerar NF com informação de substituição de equipamentos e junção de remessa na emissão de NF
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
E selecionar aba "Remessa de equipamentos"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Remessa"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da remessa
E clicar "Aprovar Remessa"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E clicar em "Gerar Nota de Remessa"
E validar parâmetro geral "Máscara para geração das informações sobre" a tag "[SUBSTITUICAO]" na aba Nota fiscal, subaba Parâmetros 1
E emite <MensagemDeRetorno3>
E clicar "Ok"
E selecinar remessa para junção
E clicar "Ok"
E grava campo "Cód. Nf" da NF
E insere equipametos substituídos na observação da NF

Exemplos:
| MensagemDeRetorno1                         | MensagemDeRetorno2  | MensagemDeRetorno3             |
| Confirma a aprovação do pedido de remessa? | Confirma a geração? | Juntar remessas em uma só nota |



@Cenario10
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Estornar NF emitida 
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
E selecionar aba "Remessa de equipamentos"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Remessa"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da remessa
E clicar "Aprovar Remessa"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E clicar em "Gerar Nota de Remessa"
E emite <MensagemDeRetorno3>
E clicar "Ok"
E selecinar remessa para junção
E clicar "Ok"
E grava campo "Cód. Nf" da NF
E clicar "Estornar Nota Remessa"
E emite <MensagemDeRetorno4>
E clicar "Sim"
E limpa campo "Cód. Nf" da NF

Exemplos:
| MensagemDeRetorno1                         | MensagemDeRetorno2  | MensagemDeRetorno3             | MensagemDeRetorno4                            |
| Confirma a aprovação do pedido de remessa? | Confirma a geração? | Juntar remessas em uma só nota | Confirma o estorno da geração da nota fiscal? |



@Cenario11
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar primeira remessa de locação com data "Cobrar a partir de" diferente da data inicial da ficha de locação quando é medição
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
E selecionar aba "Remessa de equipamentos"
E preencher campo <CobrarAPartirDeDt>
E preencher campo <CobrarAPartirDeHr>
E preencher campo <PrevisaoRemessaDt>
E preencher campo <PrevisaoRemessaHr>
E preencher campo <ResponsavelTransporte>
E preencher campos disponíveis
E clicar em "Salvar"
Então valida "Data inicial da ficha de locação"
E emite <MensagemDeRetorno>
E clicar em "Sim"
E grava dados
E insere nova "Data início" na ficha de locação

Exemplos:
| CobrarAPartirDeDt | CobrarAPartirDeHr | PrevisaoRemessaDt | PrevisaoRemessaHr | ResponsavelTransporte | MensagemDeRetorno                       |
| 21/09/2024        | 10:00             | 21/09/2024        | 10:00             | Cliente               | Deseja recalcular data início da ficha? |



@Cenario12
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar primeira remessa de locação com data "Cobrar a partir de" diferente da data inicial da ficha de locação quando é medição
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
E selecionar aba "Remessa de equipamentos"
E preencher campo <CobrarAPartirDeDt>
E preencher campo <CobrarAPartirDeHr>
E preencher campo <PrevisaoRemessaDt>
E preencher campo <PrevisaoRemessaHr>
E preencher campo <ResponsavelTransporte>
E preencher campos disponíveis
E clicar em "Salvar"
Então valida "Data inicial da ficha de locação"
E emite <MensagemDeRetorno>
E clicar em "Não"
E grava dados
E não insere "Data início" na ficha de locação

Exemplos:
| CobrarAPartirDeDt | CobrarAPartirDeHr | PrevisaoRemessaDt | PrevisaoRemessaHr | ResponsavelTransporte | MensagemDeRetorno                       |
| 21/09/2024        | 10:00             | 21/09/2024        | 10:00             | Cliente               | Deseja recalcular data início da ficha? |



@Cenario13
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar remessa de locação e gerar serviço extra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
E clicar "Pesquisar"
E selecionar "Remessa"
E clicar "Serviço Extra"
Quando clicar "Adicionar"
E inserir <Servico>
E inserir <Descicao>
E inserir <Quantidade>
E inserir <ValorCustoUnitario>
E inserir <ValorVendaUnitario>
E preencher campos disponíveis
E clicar em "Salvar"
Entao grava dados

Exemplos:
| Servico       | Descicao      | Quantidade | ValorCustoUnitario | ValorVendaUnitario |
| Cravar Patins | Cravar Patins | 1          | 10                 | 20                 |



@Cenario14
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar remessa de locação e gerar serviço extra sem informar quantidade
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
E clicar "Pesquisar"
E selecionar "Remessa"
E clicar "Serviço Extra"
Quando clicar "Adicionar"
E inserir <Servico>
E inserir <Descicao>
E inserir <Quantidade>
E inserir <ValorCustoUnitario>
E inserir <ValorVendaUnitario>
E preencher campos disponíveis
E clicar em "Salvar"
Entao emite <MensagemDeRetorno>

Exemplos:
| Servico       | Descicao      | Quantidade | ValorCustoUnitario | ValorVendaUnitario | MensagemDeRetorno                        |
| Cravar Patins | Cravar Patins |            | 10                 | 20                 | Campo "Quantidade" deve ser maior que 0! |



@Cenario15
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Gerar serviço extras
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
E clicar "Pesquisar"
E selecionar "Remessa"
E clicar "Serviço Extra"
Quando clicar "Gerar Serv. extras"
E selecinar <ServicoBase>
E inserir <NomeDescricaoDoServico>
E inserir <DataBase>
E inserir <Quantidade>
E preencher campos disponíveis
E clicar em "Ok"
Entao grava dados e gera serviço com data base informado

Exemplos:
| ServicoBase   | NomeDescricaoDoServico | DataBase   | Quantidade |
| Cravar Patins | Cravar Patins          | 29/04/2024 | 1          |



@Cenario16
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Gerar serviço extras com a quantidade igual ao serviço extra informado
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
E clicar "Pesquisar"
E selecionar "Remessa"
E clicar "Serviço Extra"
Quando clicar "Gerar Serv. extras"
E selecinar <ServicoBase>
E inserir <NomeDescricaoDoServico>
E inserir <DataBase>
E inserir <Quantidade>
E preencher campos disponíveis
E clicar em "Ok"
Entao emite <MensagemDeRetorno>

Exemplos:
| ServicoBase   | NomeDescricaoDoServico | DataBase   | Quantidade | MensagemDeRetorno                                                                                |
| Cravar Patins | Cravar Patins          | 29/04/2024 | 1          | A quantidade do serviço extra a ser gerado deve ser  inferior a quantidade do serviço extra base |



@Cenario17
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar remessa de locação e gerar contrato de locação
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
E selecionar aba "Remessa de equipamentos"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Remessa"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da remessa
E clicar "Aprovar Remessa"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E clicar "Gerar Contato"
E clicar "Imrprimir"
E gera contrato de locação

Exemplos:
| MensagemDeRetorno1                         | MensagemDeRetorno2  |
| Confirma a aprovação do pedido de remessa? | Confirma a geração? |


@Cenario18
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar remessa de locação e gerar contrato de locação com contrato de locação já gerado
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
E selecionar aba "Remessa de equipamentos"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Remessa"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da remessa
E clicar "Aprovar Remessa"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E clicar "Gerar Contato"
E clicar "Imrprimir"
E visualiza contrato de locação

Exemplos:
| MensagemDeRetorno1                         | MensagemDeRetorno2  |
| Confirma a aprovação do pedido de remessa? | Confirma a geração? |



@Cenario19
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar remessa de locação e gerar contrato de locação com com mais de uma remressa na mesma ficha de locação
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
E selecionar aba "Remessa de equipamentos"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Remessa"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da remessa
E clicar "Aprovar Remessa"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E clicar "Gerar Contato"
E selecionar <GeracaoContratoLocacao>
E clicar "Ok"
E clicar "Imprimir"
E exibe contrato de locação

Exemplos:
| MensagemDeRetorno1                         | MensagemDeRetorno2  | GeracaoContratoLocacao       |
| Confirma a aprovação do pedido de remessa? | Confirma a geração? | Gerar contrato dessa remessa |



@Cenario20
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar remessa de locação e gerar contrato de locação com com mais de uma remressa na mesma ficha de locação
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
E selecionar aba "Remessa de equipamentos"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Remessa"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da remessa
E clicar "Aprovar Remessa"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E clicar "Gerar Contato"
E selecionar <GeracaoContratoLocacao>
E clicar "Ok"
E selecionar "Remessas"
E clicar em "Ok"
E clicar em "Imprimir"
E exibe contrato de locação

Exemplos:
| MensagemDeRetorno1                         | MensagemDeRetorno2  | GeracaoContratoLocacao   |
| Confirma a aprovação do pedido de remessa? | Confirma a geração? | Juntar remessa em uma só |




@Cenario21
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar remessa de locação e estornoar contrato de locação
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
E selecionar aba "Remessa de equipamentos"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Remessa"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da remessa
E clicar "Aprovar Remessa"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E clicar "Gerar Contato"
E clicar "Imrprimir"
E gera contrato de locação
E clicar "Estornar contrato"
E emite <MensagemDeRetorno3>
E clicar em "Sim"
E estorna contrato de locação

Exemplos:
| MensagemDeRetorno1                         | MensagemDeRetorno2  | MensagemDeRetorno3              |
| Confirma a aprovação do pedido de remessa? | Confirma a geração? | Confirma o estorno do contrato? |



@Cenario7
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar remessa de locação e gerar NF com validação do parâmetro geral Sit. Tributaria Simples Remessa (Nota fiscal > Parâmetros 1)
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
E selecionar aba "Remessa de equipamentos"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Remessa"
E preencher campos disponíveis
E clicar em "Gravar"
E grava itens da remessa
E clicar "Aprovar Remessa"
E clicar "Ok"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
E clicar em "Fazer Expedição"
E selecionar quantidade
E emite <MensagemDeRetorno2>
E clicar em "Sim"
Então grava dados
E clicar em "Gerar Nota de Remessa"
E emite <MensagemDeRetorno3>
E clicar "Ok"
E grava campo "Cód. Nf" da NF
E valida ST do CFOP cadastrado

Exemplos:
| MensagemDeRetorno1                         | MensagemDeRetorno2  | MensagemDeRetorno3                  |
| Confirma a aprovação do pedido de remessa? | Confirma a geração? | Emitir somente a nota desta remessa |



@Cenario8
@Automatizar
@RemessaDeLocacao
Esquema do Cenario: Cadastrar remessa de locação e inserir equipamento com conjunto em manutenção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação"
E acessar "Ficação de locação"
E acessar "Remessa"
Quando clicar em "Adicionar"
E selecionar aba "Remessa de equipamentos"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Itens da Remessa"
E inserir <EquipamentoConjunto>
E preencher campos disponíveis
E clicar em "Gravar"
E emite <MensagemDeRetorno>
Então não grava dados

Exemplos:
| EquipamentoConjunto | MensagemDeRetorno                  |
| Caminhão            | Equipamento conjunto em manutenção |