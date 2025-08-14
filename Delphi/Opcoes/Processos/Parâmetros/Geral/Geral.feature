#language: pt
#Geral
#Delphi


Funcionalidade: Parâmetirzar funcionalidades na rotina do sistema
  Como parâmetrizar rotinas no sistema
  Eu quero parâmetrizar funcionalidades nas rotinas do sistema
  Para alterar funcionalidades no comportamento do sistema sem afetuar outros clientes


@Cenario1
@Automatizar
@ParametrosGeraisCacamba
@GerarNovoNumeroDeContratoNaOSDeTroca
Esquema do Cenario: Efetuar troca de caçamba e não alterar o número da ordem de serviço
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Opções"
E acessar "Parâmetro"
E acessar "Geral"
E acessar aba "Caçamba"
Quando clicar em <GerarNovoNumeroDeContratoNaOSDeTroca>
E clicar "Gravar"
Então grava configuração e emite <MensagemDeSucesso>

Exemplos:
| GerarNovoNumeroDeContratoNaOSDeTroca | MensagemDeSucesso                    |
| Marcado                              | Configurações alteradas com sucesso. |
| Desmarcado                           | Configurações alteradas com sucesso. |



@Cenario2
@Automatizar
@ParametrosGeraisNotaFiscal
@MascaraParaGeracaoDasInformaçoesSobre
Esquema do Cenario: Informação de observação de equipamentos na remessa da ficha de locação
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Opções"
E acessar "Parâmetro"
E acessar "Geral"
E acessar aba "Nota Fiscal"
E acessar subaba "Parâmetro 1"
Quando clicar em "Máscara para geração das informações sobre"
E acessar aba "Fich Loc -> Remessa"
E informar <Mascara>
E clicar "Gravar"
Então grava configuração e emite <MensagemDeSucesso>

Exemplos:
| Mascara        | MensagemDeSucesso                    |
| [SUBSTITUICAO] | Configurações alteradas com sucesso. |



@Cenario3
@Automatizar
@ParametrosGeraisNotaFiscal
@MascaraParaGeracaoDasInformaçoesSobre
Esquema do Cenario: Informação de observação de equipamentos na devolução da ficha de locação
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Opções"
E acessar "Parâmetro"
E acessar "Geral"
E acessar aba "Nota Fiscal"
E acessar subaba "Parâmetro 1"
Quando clicar em "Máscara para geração das informações sobre"
E acessar aba "Fich Loc -> Dev"
E informar <Mascara>
E clicar "Gravar"
Então grava configuração e emite <MensagemDeSucesso>

Exemplos:
| Mascara        | MensagemDeSucesso                    |
| [SUBSTITUICAO] | Configurações alteradas com sucesso. |



@Cenario4
@Automatizar
@ParametrosGeraisVenda
@EmailDeCobrancaPadraoNoFaturamentoDoPedidoDeVenda
Esquema do Cenario: Informação e-mail para envio do faturamento no pedido de venda
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Opções"
E acessar "Parâmetro"
E acessar "Geral"
E acessar aba "Venda"
E acessar subaba "Parâmetro 1"
Quando selecionar <EmailCobranca>
Então grava configuração e emite <MensagemDeSucesso>

Exemplos:
| Mascara                    | MensagemDeSucesso                    |
| E-mail cliente (dados)     | Configurações alteradas com sucesso. |
| Contato Comercial          | Configurações alteradas com sucesso. |
| Contato Financeiro         | Configurações alteradas com sucesso. |
| Contato Suprimento/Compras | Configurações alteradas com sucesso. |
| Gerente Financeiro         | Configurações alteradas com sucesso. |
| Gerente de Obras           | Configurações alteradas com sucesso. |



@Cenario5
@Automatizar
@ParametrosGeraisVenda
@EmailDeCobrancaPadraoNoFaturamentoDoPedidoDeCompra
Esquema do Cenario: Informação e-mail para envio do faturamento no pedido de compra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Opções"
E acessar "Parâmetro"
E acessar "Geral"
E acessar aba "Compra"
E acessar subaba "Parâmetro 1"
Quando selecionar <EmailCobranca>
Então grava configuração e emite <MensagemDeSucesso>

Exemplos:
| Mascara                    | MensagemDeSucesso                    |
| E-mail cliente (dados)     | Configurações alteradas com sucesso. |
| Contato Comercial          | Configurações alteradas com sucesso. |
| Contato Financeiro         | Configurações alteradas com sucesso. |
| Contato Suprimento/Compras | Configurações alteradas com sucesso. |
| Gerente Financeiro         | Configurações alteradas com sucesso. |
| Gerente de Obras           | Configurações alteradas com sucesso. |



@Cenario6
@Automatizar
@ParametrosGeraisOM 
Esquema do Cenario: Configurar tipo padrão da OM
Dado esteja logado no Sisloc com usuário Administrador
E acessar "Opções"
E acessar "Parâmetro"
E acessar "Geral"
E acessar aba "Ordem Manutenção"
Quando clicar em <TipoPadraoDaOM>
E clicar "Gravar"
Então grava configuração e apresenta <MensagemDeSucesso>

Exemplos:
| TipoPadraoDaOM | MensagemDeSucesso                    |
| Teste tipo AQS | Configurações alteradas com sucesso. |
| Preventiva     | Configurações alteradas com sucesso. |



@Cenario7
@Automatizar
@ParametrosGeraisFichaLocacao 
Esquema do Cenario: Configurar parâmetro de Avaria do produto
Dado esteja logado no Sisloc com usuário Administrador
E acessar "Opções"
E acessar "Parâmetro"
E acessar "Geral"
E acessar aba "Ficha Locação"
E acessar sub aba "Devolução"
Quando selecionar <AvariaValorASerUtilizadoParaCalculoDaAvaria>
E clicar "Gravar"
Então grava configuração e apresenta <MensagemDeSucesso>

Exemplos:
| AvariaValorASerUtilizadoParaCalculoDaAvaria | MensagemDeSucesso                    |
| Indenização Remessa                         | Configurações alteradas com sucesso. |
| Indenização Produto                         | Configurações alteradas com sucesso. |
| Valor de compra                             | Configurações alteradas com sucesso. |



@Cenario8
@Automatizar
@ParametrosGeraisFichaLocacao 
Esquema do Cenario: Configurar máscara parâmetro de Avaria do produto
Dado esteja logado no Sisloc com usuário Administrador
E acessar "Opções"
E acessar "Parâmetro"
E acessar "Geral"
E acessar aba "Ficha Locação"
E acessar sub aba "Devolução"
Quando informar <MascaraParaGeracaoDoServicoExtra>
E clicar "Gravar"
Então grava configuração e apresenta <MensagemDeSucesso>

Exemplos:
| AvariaValorASerUtilizadoParaCalculoDaAvaria | MensagemDeSucesso                    |
| DEVOLUÇAO_NUMERO                            | Configurações alteradas com sucesso. |
| DEVOLUÇAO_DATA                              | Configurações alteradas com sucesso. |
| DEVOLUÇAO_NOTA FISCAL                       | Configurações alteradas com sucesso. |
| EQUIPAMENTO                                 | Configurações alteradas com sucesso. |
| EQUIPAMENTO_QUANTIDADE                      | Configurações alteradas com sucesso. |
| PATRIMONIO                                  | Configurações alteradas com sucesso. |
| SERVICO_DESCRICAO                           | Configurações alteradas com sucesso. |
| AVARIA_CODIGO                               | Configurações alteradas com sucesso. |
| AVARIA_DESCRICAO                            | Configurações alteradas com sucesso. |
| AVARIA_PERCENTUAL                           | Configurações alteradas com sucesso. |



@Cenario9
@Automatizar
@ParametrosGeraisFichaLocacao 
Esquema do Cenario: Configurar criação de Projeto e preenchimento automático do campo Projeto
Dado esteja logado no Sisloc com usuário Administrador
E acessar "Opções"
E acessar "Parâmetro"
E acessar "Geral"
E acessar aba "Ficha Locação"
E acessar sub aba "Parâmetros 1"
Quando marcar <HabilitarOProcessoProjetoAutomatico>
E clicar "Gravar"
Então grava configuração e apresenta <MensagemDeSucesso>

Exemplos:
| HabilitarOProcessoProjetoAutomatico | MensagemDeSucesso                    |
| Marcado                             | Configurações alteradas com sucesso. |
| Desmarcado                          | Configurações alteradas com sucesso. |



@Cenario10
@Automatizar
@ParametrosGeraisOrdemDeProducao
Esquema do Cenario: Configurar parâmetros para considerar produtos acabado
Dado esteja logado no Sisloc com usuário Administrador
E acessar "Opções"
E acessar "Parâmetro"
E acessar "Geral"
E acessar aba "Ordem de produção"
Quando marcar <ConsiderarCascataDePecasNaFichaTecnicaProdutoAcabado>
E clicar "Gravar"
Então grava configuração e apresenta <MensagemDeSucesso>

Exemplos:
| ConsiderarCascataDePecasNaFichaTecnicaProdutoAcabado | MensagemDeSucesso                    |
| Marcado                                              | Configurações alteradas com sucesso. |
| Desmarcado                                           | Configurações alteradas com sucesso. |



@Cenario11
@Automatizar
@ParametrosGeraisOrdemDeProducao
Esquema do Cenario: Configurar parâmetros para considerar produtos em processo
Dado esteja logado no Sisloc com usuário Administrador
E acessar "Opções"
E acessar "Parâmetro"
E acessar "Geral"
E acessar aba "Ordem de produção"
Quando marcar <ConsiderarCascataDePecasNaFichaTecnicaProdutoEmProcesso>
E clicar "Gravar"
Então grava configuração e apresenta <MensagemDeSucesso>

Exemplos:
| ConsiderarCascataDePecasNaFichaTecnicaProdutoEmProcesso | MensagemDeSucesso                    |
| Marcado                                                 | Configurações alteradas com sucesso. |
| Desmarcado                                              | Configurações alteradas com sucesso. |



@Cenario12
@Automatizar
@ParametrosGeraisNotaFiscal
Esquema do Cenario: Configurar parâmetros para considerar situação tributária simples remessa
Dado esteja logado no Sisloc com usuário Administrador
E acessar "Opções"
E acessar "Parâmetro"
E acessar "Geral"
E acessar aba "Nota Fiscal"
E acessar sub aba "Parâmetro 1"
Quando inserir <SitTributariaSimplesRemessa>
E clicar "Gravar"
Então grava configuração e apresenta <MensagemDeSucesso>

Exemplos:
| SitTributariaSimplesRemessa |
|                             |
| 041                         |
| 090                         |



@Cenario13
@Automatizar
@ParametrosGeraisLocacao
Esquema do Cenario: Configurar parâmetros para Exibir consumível de todo o estoque
Dado esteja logado no Sisloc com usuário Administrador
E esteja configurado com estoque unificado 
E acessar "Opções"
E acessar "Parâmetro"
E acessar "Geral"
E acessar aba "Ficha Locação"
E acessar sub aba "Remessa 2"
Quando <configurar> "Exibir consumível de todo o estoque"
Então grava configuração e apresenta <MensagemDeSucesso>

Exemplos:
| Configurar | MensagemDeSucesso                   |
| Marcado    | Configurações alteradas com sucesso |
| Desmarcado | Configurações alteradas com sucesso |



@Cenario14
@Automatizar
@ParametrosGeraisLocacao
Cenario: Não apresentar parâmetro Exibir consumível de todo o estoque
Dado esteja logado no Sisloc com usuário Administrador
E não esteja com estoque unificado configurado 
E acessar "Opções"
E acessar "Parâmetro"
E acessar "Geral"
E acessar aba "Ficha Locação"
Quando acessar sub aba "Remessa 2"
Então não apresenta parâmetro "Exibir consumível de todo o estoque"



@Cenario15
@Automatizar
@ParametrosGeraisOrdemManutencao
Esquema do Cenario: Não apresentar parâmetro Exibir consumível de todo o estoque
Dado esteja logado no Sisloc com usuário Administrador
E não esteja com estoque unificado configurado 
E acessar "Opções"
E acessar "Parâmetro"
E acessar "Geral"
E acessar aba "Ordem Manutenção"
E acessar sub aba "Parâmetro 4"
Quando marcar <PermitirAberturaDeOMParaEquipamentosDoConjunto>
E clicar "Gravar"
Então grava configuração e apresenta <MensagemDeSucesso>

Exemplos:
| PermitirAberturaDeOMParaEquipamentosDoConjunto | MensagemDeSucesso                    |
| Marcado                                        | Configurações alteradas com sucesso. |
| Desmarcado                                     | Configurações alteradas com sucesso. |



@Cenario16
@Automatizar
@ParametrosGeraisNotaFiscal
Esquema do Cenario: Não apresentar parâmetro Exibir consumível de todo o estoque
Dado esteja logado no Sisloc com usuário Administrador
E não esteja com estoque unificado configurado 
E acessar "Opções"
E acessar "Parâmetro"
E acessar "Geral"
E acessar aba "Nota fisca"
E acessar sub aba "Parâmetro 4"
Quando alterar <ValidarNFeEmitidaPorTerceiros>
E selecionar <Opcao>
E clicar "Gravar"
Então grava configuração e apresenta <MensagemDeSucesso>

Exemplos:
| ValidarNFeEmitidaPorTerceiros                              | Validar quantidade de itens/NCM         | MensagemDeSucesso                    |
| Importar XML devolução de venda e validar:                 | Validar CNPJ do emitente e destinatário | Configurações alteradas com sucesso. |
| Importar XML remessa de bem para conserto na OM e validar: | Validar total da nota                   | Configurações alteradas com sucesso. |
| Importar XML retorno de bem para conserto na OM e validar: | Validar quantidade de itens/NCM         | Configurações alteradas com sucesso. |
| Importar XML retorno de industrialização na OP e validar:  | Validar CNPJ do emitente e destinatário | Configurações alteradas com sucesso. |
| Importar XML no Pedido de transferência e validar:         | Validar total da nota                   | Configurações alteradas com sucesso. |
| Importar XML devolução de locação e validar:               | Validar quantidade de itens/NCM         | Configurações alteradas com sucesso. |
| Importar XML entrada de sublocação e validar:              | Validar total da nota                   | Configurações alteradas com sucesso. |