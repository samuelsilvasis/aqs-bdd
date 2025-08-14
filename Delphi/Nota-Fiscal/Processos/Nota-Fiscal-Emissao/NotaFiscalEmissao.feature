#language: pt
#NotaFiscal(Emissão)
#Delphi


Funcionalidade: Emitir NF no sistema
  Como emitir NF de mercadoria ou serviço pelo sistema
  Eu quero cadastrar e emitir NF
  Para emitir NF de mercadoria ou serviço


@Cenario1
@Automatizar
@NotaFiscal
Esquema do Cenario: Cadastrar e emitir NF com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Nota fiscal"
E acessar "Nota Fiscsal (Emissão)"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |
 


@Cenario2
@Automatizar
@NotaFiscal
Esquema do Cenario: Cadastrar dados de cabeçalho e destinatário
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Nota fiscal"
E acessar "Nota Fiscal (Emissão)"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Categoria>
E preencher campo <Modelo>
E preencher campo <Vendedor>
E preencher campo <Nome>
E preencher "Destinatário/Remetente" automaticamente
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| Categoria | Modelo      | Vendedor | Nome   |
| Locação   | Nota fiscal | Rosano   | Rosano |



@Cenario3
@Automatizar
@NotaFiscal
Esquema do Cenario: Cadastrar dados de mercadora e manter dados na tributação da nota em "Abrir Dados NFe"
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Nota fiscal"
E acessar "Nota Fiscal (Emissão)"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Categoria>
E preencher campo <Modelo>
E preencher campo <Vendedor>
E preencher campo <Nome>
E preencher "Destinatário/Remetente" automaticamente
E preencher campos disponíveis
E clicar em "Salvar"
E selecionar aba "Mercadoria"
E marcar opção no campo <Equipamento>
E preencher campo <CFOP>
E preencher campo <Quantidade>
E preencher campo <SituacaoTributaria>
E preencher campos disponíveis
E clicar em "Salvar"
E apresenta <MensagemDeRetorno>
E clicar "Manter"
E não altera valores de tributação da NF no "Dados NF"
Então grava dados

Exemplos:
| Categoria | Modelo      | Vendedor | Nome   | Equipamento              | CFOP  | Quantidade | SituacaoTributaria | MensagemDeRetorno                                                                                                             |
| Locação   | Nota fiscal | Rosano   | Rosano | Compactador Wacker BS52Y | 5.554 | 1          | 0101               | Os valores abaixo estão diferentes: Você deseja manter os valores informados ou copiar os valores (da esquerda para direita)? |



@Cenario4
@Automatizar
@NotaFiscal
Esquema do Cenario: Cadastrar dados de mercadora e copiar dados na tributação da nota em "Abrir Dados NFe"
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Nota fiscal"
E acessar "Nota Fiscal (Emissão)"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Categoria>
E preencher campo <Modelo>
E preencher campo <Vendedor>
E preencher campo <Nome>
E preencher "Destinatário/Remetente" automaticamente
E preencher campos disponíveis
E clicar em "Salvar"
E selecionar aba "Mercadoria"
E marcar opção no campo <Equipamento>
E preencher campo <CFOP>
E preencher campo <Quantidade>
E preencher campo <SituacaoTributaria>
E preencher campos disponíveis
E clicar em "Salvar"
E apresenta <MensagemDeRetorno>
E clicar "Copiar"
E altera valores de tributação da NF no "Dados NF"
Então grava dados

Exemplos:
| Categoria | Modelo      | Vendedor | Nome   | Equipamento              | CFOP  | Quantidade | SituacaoTributaria | MensagemDeRetorno                                                                                                             |
| Locação   | Nota fiscal | Rosano   | Rosano | Compactador Wacker BS52Y | 5.554 | 1          | 0101               | Os valores abaixo estão diferentes: Você deseja manter os valores informados ou copiar os valores (da esquerda para direita)? |



@Cenario5
@Automatizar
@NotaFiscal
Esquema do Cenario: Cadastrar dados de mercadora e cancelar a inserção de dados na tributação da nota em "Abrir Dados NFe"
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Nota fiscal"
E acessar "Nota Fiscal (Emissão)"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Categoria>
E preencher campo <Modelo>
E preencher campo <Vendedor>
E preencher campo <Nome>
E preencher "Destinatário/Remetente" automaticamente
E preencher campos disponíveis
E clicar em "Salvar"
E selecionar aba "Mercadoria"
E marcar opção no campo <Equipamento>
E preencher campo <CFOP>
E preencher campo <Quantidade>
E preencher campo <SituacaoTributaria>
E preencher campos disponíveis
E clicar em "Salvar"
E apresenta <MensagemDeRetorno>
E clicar "Cancelar"
E volta para edição da mercadoria
Então grava dados

Exemplos:
| Equipamento              | CFOP  | Quantidade | SituacaoTributaria | MensagemDeRetorno                                                                                                             |
| Compactador Wacker BS52Y | 5.554 | 1          | 0101               | Os valores abaixo estão diferentes: Você deseja manter os valores informados ou copiar os valores (da esquerda para direita)? |



@Cenario6
@Automatizar
@NotaFiscal
Esquema do Cenario: Cadastro de NF e alteração de dados no "Abrir Dados NFe"
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Nota fiscal"
E acessar "Nota Fiscal (Emissão)"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Categoria>
E preencher campo <Modelo>
E preencher campo <Vendedor>
E preencher campo <Nome>
E preencher "Destinatário/Remetente" automaticamente
E preencher campos disponíveis
E clicar em "Salvar"
E selecionar aba "Mercadoria"
E marcar opção no campo <Equipamento>
E preencher campo <CFOP>
E preencher campo <Quantidade>
E preencher campo <SituacaoTributaria>
E preencher campos disponíveis
E clicar em "Salvar"
E apresenta <MensagemDeRetorno1>
E clicar "Copiar"
E clicar "Abrir Dados NFe"
E selecionar aba "Tributos"
E selecionar aba "ICMS"
E preencher campos disponíveis
E clicar em "Ok"
Então grava dados



@Cenario7
@Automatizar
@NotaFiscal
Esquema do Cenario: Cadastro de NF e alteração de dados no "Abrir Dados NFe"
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Nota fiscal"
E acessar "Nota Fiscal (Emissão)"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Categoria>
E preencher campo <Modelo>
E preencher campo <Vendedor>
E preencher campo <Nome>
E preencher "Destinatário/Remetente" automaticamente
E preencher campo disponíveis
E clicar em "Salvar"
E selecionar aba "Mercadoria"
E marcar opção no campo <Equipamento>
E preencher campo <CFOP>
E preencher campo <Quantidade>
E preencher campo <SituacaoTributaria>
E preencher campos disponíveis
E clicar em "Salvar"
E apresenta <MensagemDeRetorno>
E clicar "Copiar"
E clicar "Abrir Dados NFe"
E selecionar aba "Tributos"
E selecionar aba "ICMS"
E selecionar campo "Motivo da desoneração"
E selecionar a opção "Não"
E clicar em "Ok"
Então grava dados

Exemplos:
| Categoria | Modelo      | Vendedor | Nome   | Equipamento              | CFOP  | Quantidade | SituacaoTributaria | MensagemDeRetorno                                                                                                             |
| Locação   | Nota fiscal | Rosano   | Rosano | Compactador Wacker BS52Y | 5.554 | 1          | 0101               | Os valores abaixo estão diferentes: Você deseja manter os valores informados ou copiar os valores (da esquerda para direita)? |



@Cenario8
@Automatizar
@NotaFiscal
Esquema do Cenario: Emitir NF-e
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Nota fiscal"
E acessar "Nota Fiscal (Emissão)"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Categoria>
E preencher campo <Modelo>
E preencher campo <Vendedor>
E preencher campo <Nome>
E preencher "Destinatário/Remetente" automaticamente
E preencher campo disponíveis
E clicar em "Salvar"
E selecionar aba "Mercadoria"
E marcar opção no campo <Equipamento>
E preencher campo <CFOP>
E preencher campo <Quantidade>
E preencher campo <SituacaoTributaria>
E preencher campos disponíveis
E clicar em "Salvar"
E apresenta <MensagemDeRetorno1>
E clicar "Copiar"
E clicar "Abrir Dados NFe"
E selecionar aba "Tributos"
E selecionar aba "ICMS"
E selecionar campo "Motivo da desoneração"
E selecionar a opção "Não"
E clicar em "Ok"
E grava dados
E clicar "Emitir NF"
Então transmite NF-e para Sefaz
E altera <Status>

Exemplos:
| Categoria | Modelo      | Vendedor | Nome   | Equipamento              | CFOP  | Quantidade | SituacaoTributaria | MensagemDeRetorno1                                                                                                            | Sattus  |
| Locação   | Nota fiscal | Rosano   | Rosano | Compactador Wacker BS52Y | 5.554 | 1          | 0101               | Os valores abaixo estão diferentes: Você deseja manter os valores informados ou copiar os valores (da esquerda para direita)? | Emitida |



@Cenario9
@Automatizar
@NotaFiscal
Esquema do Cenario: Emitir NF-e com limite de acréscimo e desconto de 10% e um desconto de 50 reias.
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Nota fiscal"
E acessar "Nota Fiscal (Emissão)"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Categoria>
E preencher campo <Modelo>
E preencher campo <Vendedor>
E preencher campo <Nome>
E preencher "Destinatário/Remetente" automaticamente
E preencher campo disponíveis
E clicar em "Salvar"
E selecionar aba "Mercadoria"
E marcar opção no campo <Equipamento>
E preencher campo <CFOP>
E preencher campo <Quantidade>
E preencher campo <ValorUnitario>
E preencher campo <SituacaoTributaria>
E preencher campos disponíveis
E clicar em "Salvar"
E apresenta <MensagemDeRetorno1>
E clicar "Copiar"
E inserir <Desconto> na aba impostos e valores
E clicar em "Salvar"
E toltalizar NF na aba Dados
E clicar "Emitir NF"
Então valida limite do cadastro de usuário sem limite de acréscimo e desconto
E apresenta <MensagemDeRetorno2>

Exemplos:
| Categoria | Modelo      | Vendedor | Nome   | Equipamento              | CFOP  | Quantidade | ValorUnitario | SituacaoTributaria | MensagemDeRetorno1                                                                                                            | Desconto | Sattus  | MensagemDeRetorno2      |
| Locação   | Nota fiscal | Rosano   | Rosano | Compactador Wacker BS52Y | 5.554 | 1          | 100           | 0101               | Os valores abaixo estão diferentes: Você deseja manter os valores informados ou copiar os valores (da esquerda para direita)? | 50       | Emitida | Usuário não tem limite. |



@Cenario10
@Automatizar
@NotaFiscal
Esquema do Cenario: Validação do parâmetro de junção da NF automático no cadastro de pessoa com mais de uma NF para ser emitida
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Nota fiscal"
E acessar "Nota Fiscal (Emissão)"
Quando clicar em "Pesquisar"
E selecionar <NotaFiscal>
E clicar "Emitir NF"
E validar parâmetro <JuncaoNF> no cadastro de "Pessoa aba 'Informações Adicionais"
E exibe NF do cliente
E selecionar as notas fiscais para junção
E clicar "Ok"
Então emite NF

Exemplos:
| NotaFiscal | JuncaoNF |
| 1234       | Sim      |



@Cenario11
@Automatizar
@NotaFiscal
Esquema do Cenario: Validação do parâmetro de junção da NF automático no cadastro de pessoa com mais de uma NF para ser emitida
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Nota fiscal"
E acessar "Nota Fiscal (Emissão)"
Quando clicar em "Pesquisar"
E selecionar <NotaFiscal>
E clicar "Emitir NF"
E validar parâmetro <JuncaoNF> no cadastro de "Pessoa aba 'Informações Adicionais"
Então emite NF

Exemplos:
| NotaFiscal | JuncaoNF |
| 1234       | Não      |



@Cenario12
@Automatizar
@NotaFiscal
Esquema do Cenario: Validação do parâmetro de junção da NF automático no cadastro de pessoa com apenas uma NF para ser emitida
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Nota fiscal"
E acessar "Nota Fiscal (Emissão)"
Quando clicar em "Pesquisar"
E selecionar <NotaFiscal>
E clicar "Emitir NF"
E validar parâmetro <JuncaoNF> no cadastro de "Pessoa aba 'Informações Adicionais"
Então emite NF

Exemplos:
| NotaFiscal | JuncaoNF |
| 1234       | Sim      |