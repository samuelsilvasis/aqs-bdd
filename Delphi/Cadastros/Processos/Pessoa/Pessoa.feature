#language: pt
#Pessoa
#Delphi


Funcionalidade: Cadastrar uma pessoa
  Como cadastrar uma pessoa no Sisloc
  Eu quero cadastrar uma pessoa no Sisloc
  Para utilizar o cadastro da pessoa nas demais rotinas do sistema


@Cenario1
@Automatizar
@Pessoa
Esquema do Cenario: Cadastrar pessoa com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@Pessoa
Esquema do Cenario: Cadastrar pessoa do tipo de relacionamemto Cliente ou Fornecedor
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Relacionamento>
E preencher campo <Nome>
E preencher campo <Telefone>
E preencher campo <Email>
E preencher campos disponíveis
E selecionar aba "Dados do Colaborador"
E clicar em "Salvar"
Então grava dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Nome          | Relacionamento | Telefone    | Email            | MensagemDeSucesso                     |
| João da silva | Cliente        | 31114785236 | joao@joao.com.br | Cadastro de Pessoa salvo com sucesso! |
| José da Silva | Fornecedor     | 31114785236 | jose@jose.com.br | Cadastro de Pessoa salvo com sucesso! |



@Cenario3
@Automatizar
@Pessoa
Esquema do Cenario: Cadastrar pessoa do tipo de relacionamento Funcionário ou Local Entrega
Dado acessar o sistema Sisloc com usuário público
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Relacionamento>
E preencher campo <Nome>
E preencher campo <Logradouro>
E preencher campo <Numero>
E preencher campo <Bairro>
E preencher campos <CidadeUF>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E apresenta a <MensagemDeSucesso>


Exemplos:
| Nome          | Relacionamento | Logradouro  | Numero           | Bairro | CidadeUF          | MensagemDeSucesso                     |
| João da silva | Funcionário    | 31114785236 | joao@joao.com.br | Centro | Belo Horizonte/MG | Cadastro de Pessoa salvo com sucesso! |
| João da silva | Local Entrega  | 31114785236 | joao@joao.com.br | CEntro | Belo Horizonte/MG | Cadastro de Pessoa salvo com sucesso! |



@Cenario4
@Automatizar
@Pessoa
Esquema do Cenario: Cadastrar pessoa do tipo de relacionamento Funcionário de terceiro
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Relacionamento>
E preencher campo <Nome>
E selecionar <Empregador> na aba "2 - Dados do Colaborador"
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E apresenta a <MensagemDeSucesso>


Exemplos:
| Nome          | Relacionamento          | Empregador | MensagemDeSucesso                     |
| João da silva | Funcionário de terceiro | 1 -Rosano  | Cadastro de Pessoa salvo com sucesso! |



@Cenario5
@Automatizar
@Pessoa
Esquema do Cenario: Cadastrar pessoa do tipo de relacionamento Obra
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Relacionamento>
E preencher campo <Nome>
E preencher campo <ResponsavelPelaObra>
E preencher campo <Telefone>
E preencher campo <Email>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E apresenta a <MensagemDeSucesso>


Exemplos:
| Nome          | Relacionamento | ResponsavelPelaObra | Telefone    | Email            | MensagemDeSucesso                     |
| João da silva | Obra           | 1 - Rosano          | 31114785236 | joao@joao.com.br | Cadastro de Pessoa salvo com sucesso! |



@Cenario6
@Automatizar
@Pessoa
Esquema do Cenario: Cadastrar pessoa sem preencher campos obrigatórios
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E preencher o campo <Relacionamento>
E preencher campo <Nome>
E preencher campo <ResponsavelPelaObra>
E preencher campo <Telefone>
E preencher campo <Email>
E seleciona aba "Dados do Colaborador"
E selecionar <Empregador>
E preencher campos disponíveis
E clicar em "Salvar"
Então não grava dados
E apresenta a <MensagemDeRetorno>

Exemplos:
| Relacionamento           | Nome | ResponsavelPelaObra | Telefone | Email           | Empregador | MensagemDeRetorno                                                                            |
| Cliente                  |      |                     | 3132648  | cliente@cliente |            | Campo "Nome" deve ser informado.                                                             |
| Fornecedor               | José |                     |          |                 |            | Pessoa cadastrada como prospect deve ser informado uma forma de contato (telefone ou email). |
| Funcionário de terceiros | José |                     | 3132648  | cliente@cliente |            | Campo "Empregador" deve ser informado.                                                       |
| Obra                     | José |                     | 3132648  | cliente@cliente |            | Campo "Responsável pela obra" deve ser informado.                                            |



@Cenario7
@Automatizar
@Pessoa
Esquema do Cenario: Cadastrar pessoa como cliente e cancelar
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E preencher o campo <Relacionamento>
E preencher os campos disponíveis
E clicar em "Cancelar"
E apresenta a <MensagemDeRetorno>
E clica em "SIM"
Então não grava dados

Exemplos:
| Relacionamento | MensagemDeRetorno                           |
| Cliente        | Deseja cancelar a alteração deste registro? |



@Cenario8
@Automatizar
@Pessoa
Esquema do Cenario: Cadastrar pessoa como cliente e informar o código
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E preencher o campo <Relacionamento>
E preencher os campos disponíveis
E clicar em "Informar Código"
E inserir o <Codigo>
E clica em "OK"
Então grava dados na tela do cadastro 
E apresenta a <MensagemDeSucesso>

Exemplos:
| Relacionamento | Codigo | MensagemDeSucesso         |
| Cliente        | 12345  | Código salvo com sucesso! |



@Cenario9
@Automatizar
@Pessoa
Esquema do Cenario: Cadastrar pessoa como cliente e informar o código
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E preencher o campo <Relacionamento>
E preencher os campos disponíveis
E clicar em "Informar Código"
E inserir o <Codigo>
E clica em "OK"
Então grava dados na tela do cadastro 
E apresenta a <MensagemDeRetorno>

Exemplos:
| Relacionamento | Codigo | MensagemDeRetorno                              |
| Cliente        | 1      | Já existe um pessoa cadastrada com o código 1. |
| Cliente        | A      | Permitdo inserir somente número no código.     |



@Cenario10
@Automatizar
@Pessoa
@CenárioPendente
Esquema do Cenario: Cadastrar pessoa do tipo de relacionamento Funcionário ou Local Entrega
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E marcar opção no campo <Relacionamento1>
E marcar opção no campo <Relacionamento2>
E marcar opção no campo <Relacionamento3>
E preencher campo <Nome>
E preencher campo <Logradouro>
E preencher campo <Numero>
E preencher campo <Bairro>
E preencher campo <Cidade>
E preencher campo <UF>
E preencher campos disponíveis
E seleciona aba "Dados do Calorador"
E preencher campo <SatusColaborador>
E preencher campos disponíveis
E seleciona aba "Inf. Tributárias/Fiscais"
E preencher campos disponíveis
E seleciona aba "Informações Adicionais"
E preencher campos disponíveis
E seleciona aba "Contato"
E adicionar "Contato"
E preencher campo <NomeContato>
E preencher campos disponíveis
E seleciona aba "Local da obra ou evento"
E adicionar "Local da obra ou evento"
E preencher campo <LocalObra>
E preencher campos disponíveis
E seleciona aba "Serviços"
E adicionar "Serviços"
E seleciona aba "Dados bancários"
E adicionar "Dados bancários"
E preencher <TipoChave>
E preencher <ChavePix>
E clicar em "Salvar"
Então grava dados
E apresenta a <MensagemDeSucesso>


Exemplos:
| Relacionamento1 | Relacionamento2 | Relacionamento3 | Nome          | Logradouro  | Numrero | Bairro      | Cidade         | UF | SatusColaborador | NomeConato | LocalObra | TipoChave | ChavePIX |
| Cliente         | Fornecedor      | Funcionario     | Jose da Silva | Rua Sergipe | 1087    | Funcionario | Belo Horizonte | MG | Empredado        | Jose       | Obra1     | xxx       | zzzz     |


@Cenario11
@Automatizar
@Pessoa
Cenario: Cadastrar pessoa como cliente e imprimir Envelope
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E clicar em "Imprimir Envelope"
E preencher os campos disponíveis
E clica em "OK"
Então exibe dados informado de endereço do cliente



@Cenario12
@Automatizar
@Pessoa
Cenario: Cadastrar pessoa como cliente e exibir as informações comerciais
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E clicar em "Informações Comerciais"
Então exibe a tela de informações comerciais sem dados



@Cenario13
@Automatizar
@Pessoa
Cenario: Cadastrar pessoa como cliente e Enviar e-mail da aba Dados
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E inserir o e-mail no campo "e-mail"
E clicar em "Enviar e-mail"
Então abre o gerenciador de e-mail
E exibe o e-mail informado no campo



@Cenario14
@Automatizar
@Pessoa
Esquema do Cenario: Cadastrar pessoa como cliente e Enviar e-mail da aba Dados
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E clicar em "Enviar e-mail"
Então emite <MensagemdeRetorno>

Exemplos:
| MensagemDeRetorno                       |
| E-mail não informado no campo "e-mail"! |


@Cenario15
@Automatizar
@Pessoa
Cenario: Cadastrar pessoa como cliente e Enviar e-mail da aba Contato
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Contato"
E inserir o e-mail no campo "e-mail"
E clicar em "Enviar e-mail"
Então abre o gerenciador de e-mail
E exibe o e-mail informado no campo



@Cenario16
@Automatizar
@Pessoa
Esquema do Cenario: Cadastrar pessoa como cliente e Enviar e-mail da aba Contato
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Contato"
E clicar em "Enviar e-mail"
Então emite <MensagemDeRetorno>

Exemplos:
| MensagemDeRetorno                       |
| E-mail não informado no campo "e-mail"! |



@Cenario17
@Automatizar
@Pessoa
Cenario: Cadastrar pessoa como cliente e Enviar e-mail da aba Local da obra ou evento
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Local da obra ou evento"
E inserir o e-mail no campo "e-mail"
E clicar em "Enviar e-mail"
Então abre o gerenciador de e-mail
E exibe o e-mail informado no campo



@Cenario18
@Automatizar
@Pessoa
Esquema do Cenario: Cadastrar pessoa como cliente e Enviar e-mail da aba Local da obra ou evento
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Local da obra ou evento"
E clicar em "Enviar e-mail"
Então emite <MensagemDeRetorno>

Exemplos:
| MensagemDeRetorno                       |
| E-mail não informado no campo "e-mail"! |



@Cenario19
@Automatizar
@Pessoa
Esquema do Cenario: Cadastrar pessoa como cliente e abrir site informado no campo
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E clicar em "Site"
Então emite <MensagemDeRetorno>

Exemplos:
| MensagemDeRetorno                   |
| Site não informado no campo "site"! |


@Cenario20
@Automatizar
@Pessoa
Esquema do Cenario: Cadastrar pessoa como cliente sem site informado no campo
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E clicar em "Site"
Então emite <MensagemDeRetorno>

Exemplos:
| MensagemDeRetorno                   |
| Site não informado no campo "site"! |


@Cenario21
@Automatizar
@Pessoa
Esquema do Cenario: Pesquisar pessoa cadastrada no sistema
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Pesquisar"
E validar <TipoPessoa>
E validar <Situacao>
E validar <Ativo>
Então apresenta cadastros

Exemplos:
| TipoPessoa               | Situacao  | Ativo   |
| Cliente                  | Prospect  | Inativo |
| Fornecedor               | Normal    |         |
| Funcionário              | Alerta    | Ativo   |
| Fucnionário de terceiros | Bloqueado | Inativo |
| Local entrega            |           |         |
| Obra                     |           |         |



@Cenario22
@Automatizar
@Pessoa
Esquema do Cenario: Imprimir informações de cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E "Pesquisar" cadastro
Quando clicar em "Imprimir"
E selecionar <ModoDeImpressao>
E selecionar campo "MostrarColunas"
E selecionar <MarcarDesmarcarcolunas>
E clicar "Ok"
E exibe <MensagemDeRetorno>
Então exibe o resultado

Exemplos:
| MarcarDesmarcarcolunas | ModoDeImpressao   | MensagemDeRetorno                  |
| Marcar                 | Listagem Retrato  | Alguns campos não serão mostrados. |
| Desmarcar              | Listagem Paisagem | Alguns campos não serão mostrados. |
|                        | Ficha             |                                    |



@Cenario23
@Automatizar
@Pessoa
Cenario: Pesquisar pessoa cadastrada no sistema com a pesquisa avançada
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Selecionar campos"
E selecionar campos disponíveis
E clicar "Ok"
E exibe os campos selecionados na "Pesquisa avançada"
E preencher dados nos campos exibidos
Quando clicar em "Pesquisar"
Então apresenta cadastros relacionado ao filtro



@Cenario24
@Automatizar
@Pessoa
Esquema do Cenario: Salvar filtro de pesquisa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E selecionar pesquisa avançada
Quando clicar "Salvar"
E inserir <NomeDoFiltro>
E clicar em "Ok"
Então salva a pesquisa inserida

Exemplos:
| NomeDoFiltro | MensagemDeRetorno                    |
| Teste        | Confirma exclusão do filtro "Teste"? |



@Cenario25
@Automatizar
@Pessoa
Esquema do Cenario: Carregar filtro de pesquisa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar "Carregar"
E clicar <NomeDoFiltro>
Então exibe resultado da pesquisa salva

Exemplos:
| NomeDoFiltro | MensagemDeRetorno                    |
| Teste        | Confirma exclusão do filtro "Teste"? |



@Cenario26
@Automatizar
@Pessoa
Esquema do Cenario: Remover filtro de pesquisa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Carregar"
E clicar <NomeDoFiltro>
Quando clicar "Remover"
E exibe <MensagemDeRetorno>
E clicar "Sim"
Então exclui pesquisa salva

Exemplos:
| NomeDoFiltro | MensagemDeRetorno                    |
| Teste        | Confirma exclusão do filtro "Teste"? |



@Cenario27
@Automatizar
@Pessoa
Esquema do Cenario: Remover filtro de pesquisa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Carregar"
E clicar <NomeDoFiltro>
Quando clicar "Remover"
E exibe <MensagemDeRetorno>
E clicar "Não"
Então não exclui pesquisa salva

Exemplos:
| NomeDoFiltro | MensagemDeRetorno                    |
| Teste        | Confirma exclusão do filtro "Teste"? |



@Cenario28
@Automatizar
@Pessoa
Esquema do Cenario: Editar validade do cadastro de pessoa com nível sem acesso
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Editar"
E clicar no campo "Validade"
E clicar em "Alterar Validade"
E preencher campo "Data"
E clicar em "Ok"
Então apresenta a <MensagemDeRetorno>

Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario29
@Automatizar
@Pessoa
Esquema do Cenario: Alterar cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando altera campos disponíveis
Então grava dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| MensagemDeSucesso           |
| Cadastro salvo com sucesso! |



@Cenario30
@Automatizar
@Pessoa
Esquema do Cenario: Alterar cadastro de pessoa removendo campo obrigatório
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando remover <Nome>
Então grava dados
E apresenta a <MensagemDeRetorno>

Exemplos:
| Nome | MensagemDeRetorno                |
|      | Campo "Nome" deve ser informado. |



@Cenario31
@Automatizar
@Pessoa
Esquema do Cenario: Alterar cadastro de pessoa e cancelar alteração
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E alterar <Nome>
Quando clicar em "Cancelar"
E apresenta a <MensagemDeRetorno>
E clicar "Sim"
Então não altera dados

Exemplos:
| Nome  | MensagemDeRetorno                           |
| Silva | Deseja cancelar a alteração deste registro? |



@Cenario32
@Automatizar
@Pessoa
Esquema do Cenario: Alterar cadastro de pessoa e cancelar alteração
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E alterar <Nome>
Quando clicar em "Cancelar"
E apresenta a <MensagemDeRetorno>
E clicar "Não"
Então permanecer modo edição

Exemplos:
| Nome  | MensagemDeRetorno                           |
| Silva | Deseja cancelar a alteração deste registro? |



@Cenario33
@Automatizar
@Pessoa
Esquema do Cenario: Anotações no cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Anotações"
Quando clicar em "Adicionar"
E selecionar <Status>
E preencher campo <Assunto>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E apresenta a <MensagemDeSucesso>

Exemplos:
| Status           | Asunto                 | MensagemDeSucesso                     |
| Anotações        | Teste anotações        | Cadastro de Pessoa salvo com sucesso! |
| Lembrete         | Teste lembrete         | Cadastro de Pessoa salvo com sucesso! |
| Pendência aberta | Teste pendência aberta | Cadastro de Pessoa salvo com sucesso! |



@Cenario34
@Automatizar
@Pessoa
Esquema do Cenario: Anotações no cadastro de pessoa sem informar campos obrigatório
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Anotações"
Quando clicar em "Adicionar"
E selecionar <Status>
E não preencher campo <Assunto>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E apresenta a <MensagemDeRetorno>

Exemplos:
| Status   | Asunto | MensagemDeRetorno                   |
| Lembrete |        | Campo "Assunto" deve ser informado. |



@Cenario35
@Automatizar
@Pessoa
Cenario: Contato nas anotações no cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Anotações"
Quando clicar em "Adicionar"
E clicar "Contato"
Então exibe contato da pessoa



@Cenario36
@Automatizar
@Pessoa
Esquema do Cenario: Anexos nas anotações no cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Anotações"
E clicar em "Adicionar"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E apresenta a <MensagemDeSucesso>
Quando clicar "Adicionar Anexo"
E selecionar o arquivo
Então grava anexo

Exemplos:
| MensagemDeSucesso                     |
| Cadastro de Pessoa salvo com sucesso! |



@Cenario37
@Automatizar
@Pessoa
Esquema do Cenario: Remover anexos nas anotações no cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Anotações"
E selecionar anotação
Quando clicar "Remover Anexo"
E emite <MensagemDeRetorno>
E clicar em "Sim"
Então remove anexo
E emite <MensagemDeSucesso>

Exemplos:
| MensagemDeRetorno                         | MensagemDeSucesso            |
| Confirma a exclusão do anexo selecionado? | Anexos removido com sucesso! |



@Cenario38
@Automatizar
@Pessoa
Esquema do Cenario: Remover anexos nas anotações no cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E clicar em "Anotações"
E selecionar anotação
Quando clicar "Remover Anexo"
E emite <MensagemDeRetorno>
E clicar em "Não"
Então não remove anexo

Exemplos:
| MensagemDeRetorno                         |
| Confirma a exclusão do anexo selecionado? |



@Cenario39
@Automatizar
@Pessoa
Cenario: Marcador nas anotações no cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Anotações"
E selecionar anotação
Quando clicar "Marcador"
E associar o marcador
E clicar em "Aplicar alterações"
Então insere marcador



@Cenario40
@Automatizar
@Pessoa
Cenario: Remover marcador nas anotações no cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Anotações"
E selecionar anotação
E clicar no marcador
Quando "Desassociar"
Então remove marcador


@Cenario41
@Automatizar
@Pessoa
Esquema do Cenario: Excluir anotações no cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Anotações"
Quando clicar em "Excluir"
E apresenta a <MensagemDeRetorno>
E clicar em "Sim"
Então exclui anotação
E emite <MensagemDeSucesso>

Exemplos:
| MensagemDeRetorno                                                        | MensagemDeSucesso             |
| Confirma a exclusão do registro "Anotações 3418-07/03/2024 07:50-Teste"? | Anotação excluída com sucesso |



@Cenario42
@Automatizar
@Pessoa
Esquema do Cenario: Anotações no cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Anotações"
Quando clicar em "Excluir"
E apresenta a <MensagemDeRetorno>
E clicar em "Não"
Então não exclui anotação

Exemplos:
| MensagemDeRetorno                                                        |
| Confirma a exclusão do registro "Anotações 3418-07/03/2024 07:50-Teste"? |



@Cenario43
@Automatizar
@Pessoa
Cenario: Marcador no cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar "Marcador"
E associar o marcador
E clicar em "Aplicar alterações"
Então insere marcador



@Cenario44
@Automatizar
@Pessoa
Cenario: Remover marcador no cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar no marcador
Quando "Desassociar"
Então remove marcador



@Cenario45
@Automatizar
@Pessoa
Cenario: Alterar relacionamento no cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar no "Alterar Relacionamentos"
E inserir "Pessoa destino"
E clicar "Ok"
Então move o relacionamento



@Cenario46
@Automatizar
@Pessoa
Cenario: Alterar relacionamento no cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar no "Alterar Relacionamentos"
E inserir "Pessoa destino"
E clicar "Cancelar"
Então não move o relacionamento



@Cenario47
@Automatizar
@Pessoa
Cenario: Pesquisar pessoa e imprimir envelope
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
Quando clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
E clicar em "Imprimir Envelope"
E exibe dados cadastrados
E preencher os campos disponíveis
E clica em "OK"
Então exibe dados informado de endereço do cliente


@Cenario48
@Automatizar
@Pessoa
Cenario: Pesquisar pessoa e exibir informações comerciais
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar em "Informações comerciais"
Então exibe a tela de informações comerciais



@Cenario49
@Automatizar
@Pessoa
Cenario: Pesquisar pessoa e exibir informações comerciais com CNPJ raiz
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar em "Informações comerciais"
E clicar "Filtrar pessoa"
E exibe cadastro com CNPJ raiz
E selecionar cadastro
Então exibe a tela de informações comerciais somando valores da(s) empresa(s) selecionada(s)



@Cenario50
@Automatizar
@Pessoa
Esquema do Cenario: Inserção rápida de rotinas no cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar em <InsercaoRapida>
Então abre tela da rotina

Exemplos:
| InsercaoRapida      |
| Adiantamento        |
| Contas a Receber    |
| Contas a Pagar      |
| Ficha de Locação    |
| Pedido de Venda     |
| Pedido de compra    |
| Ordem de Manutenção |



@Cenario51
@Automatizar
@Pessoa
Esquema do Cenario: Validar dados de cadastro sem foto e sem preenchimento de campos de validação
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar em "Validar Dados"
E clicar "Validação Básica"
E exibe <MensagemDeRetrono1>
E clicar em "Sim"
E valida campos de dados
E exibe <MensagemDeRetorno2>
E clicar em "Sim"
Então exibe a tela com informações de validação

Exemplos:
| MensagemDeRetrono1                                                | MensagemDeRetorno2                                                                                             |
| Validação de Dados DATAVALID. Deseja fazer a validação dos dados? | Validação de Dados DATAVALID. Os seguintes campos não foram preenchidos: Deseja fazer a validação mesmo assim? |



@Cenario52
@Automatizar
@Pessoa
Esquema do Cenario: Validar dados de cadastro sem foto e sem preenchimento de campos de validação
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar em "Validar Dados"
E clicar "Validação Básica"
E exibe <MensagemDeRetrono1>
E clicar em "Sim"
E valida campos de dados
E exibe <MensagemDeRetorno2>
E clicar em "Não"
Então não exibe a tela com informações de validação

Exemplos:
| MensagemDeRetrono1                                                | MensagemDeRetorno2                                                                                             |
| Validação de Dados DATAVALID. Deseja fazer a validação dos dados? | Validação de Dados DATAVALID. Os seguintes campos não foram preenchidos: Deseja fazer a validação mesmo assim? |



@Cenario53
@Automatizar
@Pessoa
Esquema do Cenario: Validar dados de cadastro sem foto e com preenchimento de campos de validação
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar em "Validar Dados"
E clicar "Validação Básica"
E exibe <MensagemDeRetrono>
E clicar em "Nao"
Então não exibe a tela com informações de validação

Exemplos:
| MensagemDeRetrono1                                                |
| Validação de Dados DATAVALID. Deseja fazer a validação dos dados? |


@Cenario54
@Automatizar
@Pessoa
Esquema do Cenario: Validar dados de cadastro comm foto e sem preenchimento de campos de validação
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar em "Validar Dados"
E clicar "Validação Facial"
E exibe <MensagemDeRetrono1>
E clicar em "Sim"
E valida campos de dados
E exibe <MensagemDeRetorno2>
E clicar em "Sim"
Então exibe a tela com informações de validação

Exemplos:
| MensagemDeRetrono1                                                | MensagemDeRetorno2                                                                                             |
| Validação de Dados DATAVALID. Deseja fazer a validação dos dados? | Validação de Dados DATAVALID. Os seguintes campos não foram preenchidos: Deseja fazer a validação mesmo assim? |



@Cenario55
@Automatizar
@Pessoa
Esquema do Cenario: Validar dados de cadastro Com foto e sem preenchimento de campos de validação
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar em "Validar Dados"
E clicar "Validação Facial"
E exibe <MensagemDeRetrono1>
E clicar em "Sim"
E valida campos de dados
E exibe <MensagemDeRetorno2>
E clicar em "Não"
Então não exibe a tela com informações de validação

Exemplos:
| MensagemDeRetrono1                                                | MensagemDeRetorno2                                                                                             |
| Validação de Dados DATAVALID. Deseja fazer a validação dos dados? | Validação de Dados DATAVALID. Os seguintes campos não foram preenchidos: Deseja fazer a validação mesmo assim? |



@Cenario56
@Automatizar
@Pessoa
Esquema do Cenario: Validar dados de cadastro com foto e com preenchimento de campos de validação
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar em "Validar Dados"
E clicar "Validação Facial"
E exibe <MensagemDeRetrono>
E clicar em "Nao"
Então não exibe a tela com informações de validação

Exemplos:
| MensagemDeRetrono1                                                |
| Validação de Dados DATAVALID. Deseja fazer a validação dos dados? |



@Cenario57
@Automatizar
@Pessoa
Esquema do Cenario: Adicionar foto no cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar em "Adicionar foto"
E clicar "Selecionar um arquivo"
E inserir <Imagem>
Então insere foto no cadastro

Exemplos:
| Imagem    |
| Teste.jpg |
| Teste.png |



@Cenario58
@Automatizar
@Pessoa
Cenario: Adicionar foto no cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar em "Adicionar foto"
E clicar "Abrir WebCam"
E selecionar WebCam
E iniciar "WebCan"
E clicar em "Capturar"
Então insere foto no cadastro



@Cenario59
@Automatizar
@Pessoa
Cenario: Adicionar foto no cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar em "Adicionar foto"
E clicar "Abrir WebCam"
E selecionar WebCam
E iniciar "WebCan"
E clicar em "Cancelar"
Então não insere foto no cadastro



@Cenario60
@Automatizar
@Pessoa
Esquema do Cenario: Excluir foto do cadasto de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar botão direito "Imagem"
E clicar "Excluir imagem"
E exibe <MensagemDeRetorno>
E clicar "Sim"
Então exclui imagem do cadastro
E emite <MensagemDeSucesso>

Exemplos:
| MensagemDeRetorno            | MensagemDeSucesso          |
| Confirma a exclusão da foto? | Foto excluída com sucesso! |



@Cenario61
@Automatizar
@Pessoa
Esquema do Cenario: Excluir foto do cadasto de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar botão direito "Imagem"
E clicar "Excluir imagem"
E exibe <MensagemDeRetorno>
E clicar "Não"
Então não exclui imagem do cadastro

Exemplos:
| MensagemDeRetorno            |
| Confirma a exclusão da foto? |



@Cenario62
@Automatizar
@Pessoa
Esquema do Cenario: Salva como foto do cadasto de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar botão direito "Imagem"
E clicar "Salvar como"
E selecionar o logal
E inserir <NomeImagem>
Então salva imagem

Exemplos:
| NomeImagem |
| Teste.jpg  |
| Teste.jpeg |



@Cenario63
@Automatizar
@Pessoa
Esquema do Cenario: Salva como foto do cadasto de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar botão direito "Imagem"
E clicar "Salvar como"
E selecionar o logal
E inserir <NomeImagem>
Então salva imagem

Exemplos:
| NomeImagem |
| Teste.jpg  |
| Teste.jpeg |



@Cenario64
@Automatizar
@Pessoa
Esquema do Cenario: Copiar cadasto de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Dados"
Quando clicar botão direito "Copiar pessoa"
E selecionar <Base>
Então copia cadastro da pessoa

Exemplos:
| Base   |
| Base A |
| Base B |
| Base C |
| Base D |



@Cenario65
@Automatizar
@Pessoa
Esquema do Cenario: Marcar e desmacar mala direta no cadasto de pessoa para enviar mala direta
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Informações adicionais"
Quando clicar "Marc./Desm. Mala Direta"
E apresenta a <MensagemDeSucesso>
E selecionar em "Sim"
Então altera campo "Envia Mala Direta: Sim"

Exemplos:
| MensagemDeSucesso                 |
| Mala direta alterada com sucesso! |


@Cenario66
@Automatizar
@Pessoa
Esquema do Cenario: Marcar e desmacar mala direta no cadasto de pessoa para não enviar mala direta
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Informações adicionais"
Quando clicar "Marc./Desm. Mala Direta"
E apresenta a <MensagemDeSucesso>
E selecionar em "Sim"
Então altera campo "Envia Mala Direta: Não"

Exemplos:
| MensagemDeSucesso                 |
| Mala direta alterada com sucesso! |



@Cenario67
@Automatizar
@Pessoa
Esquema do Cenario: Marcar e desmacar mala direta no cadasto de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "Informações adicionais"
Quando clicar "Marc./Desm. Mala Direta"
E apresenta a <MensagemDeSucesso>
E selecionar em "Não"
Então não altera campo "Envia Mala Direta: Sim"

Exemplos:
| MensagemDeSucesso                 |
| Mala direta alterada com sucesso! |



@Cenario68
@Automatizar
@Pessoa
Cenario: Abrir cadastro pessoa na aba local da obra ou evento relacionado
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "local da obra ou evento"
Quando clicar "Abrir cadastro pessoa"
Então exibe o cadastro da pessoal



@Cenario69
@Automatizar
@Pessoa
Esquema do Cenario: Abrir cadastro pessoa na aba local da obra ou evento sem relacionado
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro
E selecionar aba "local da obra ou evento"
Quando clicar "Abrir cadastro pessoa"
Então exibe <MensagemDeSucesso>

Exemplos:
| MensagemDeSucesso                                                                                                                                                    |
| A obra selecionada ainda não está cadastrada como uma pessoa no sistema. Ao salvar o cadastro atual em qualquer alteração este registro será gerado automaticamente. |



@Cenario70
@Automatizar
@Pessoa
Cenario: Gerenciar folga e ausência do cadastro do tipo funcionário
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro do tipo "Funcionário"
E selecionar aba "Dados do colaborador"
Quando clicar "Gerenciar folga"
E inserir campo "Folga/Ausência"
E clicar em "Salvar"
Então salva folda/Ausência



@Cenario71
@Automatizar
@Pessoa
Esquema do Cenario: Gerenciar férias do cadastro do tipo funcionário
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro do tipo "Funcionário"
E selecionar aba "Dados do colaborador"
Quando clicar "Gerenciar férias"
E inserir campo <PeriodoAquisitivoInicio>
E inserir campo <PeriodoAquisitivoFim>
E inserir campo <GozoDeFeriasInicio>
E inserir campo <GozoDeFeriasFim>
E clicar em "Salvar"
Então salva férias

Exemplos:
| PeriodoAquisitivoInicio | PeriodoAquisitivoFim | GozoDeFeriasInicio | GozoDeFeriasFim |
| 01/03/2024              | 15/03/2024           | 01/03/2024         | 15/03/2024      |



@Cenario72
@Automatizar
@Pessoa
Esquema do Cenario: Gerenciar férias do cadastro do tipo funcionário e data fim menor que data início de gozo de férias
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro do tipo "Funcionário"
E selecionar aba "Dados do colaborador"
Quando clicar "Gerenciar férias"
E inserir campo <PeriodoAquisitivoInicio>
E inserir campo <PeriodoAquisitivoFim>
E inserir campo <GozoDeFeriasInicio>
E inserir campo <GozoDeFeriasFim>
E clicar em "Salvar"
Então emite <MensagemDeRetorno>

Exemplos:
| PeriodoAquisitivoInicio | PeriodoAquisitivoFim | GozoDeFeriasInicio | GozoDeFeriasFim | MensagemDeRetorno                                                                         |
| 01/03/2024              | 15/03/2024           | 01/03/2024         | 15/02/2024      | A "Data fim do período de gozo" não pode ser menor que a "Data início do período de gozo" |



@Cenario73
@Automatizar
@Pessoa
Esquema do Cenario: Gerenciar férias do cadastro do tipo funcionário e data fim menor que data início de aquisitação de férias
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro do tipo "Funcionário"
E selecionar aba "Dados do colaborador"
Quando clicar "Gerenciar férias"
E inserir campo <PeriodoAquisitivoInicio>
E inserir campo <PeriodoAquisitivoFim>
E inserir campo <GozoDeFeriasInicio>
E inserir campo <GozoDeFeriasFim>
E clicar em "Salvar"
Então emite <MensagemDeRetorno>

Exemplos:
| PeriodoAquisitivoInicio | PeriodoAquisitivoFim | GozoDeFeriasInicio | GozoDeFeriasFim | MensagemDeRetorno                                                                                |
| 01/03/2024              | 15/02/2024           | 01/03/2024         | 15/02/2024      | A "Data fim do período aquisitivo" não pode ser menor que a "Data início do período aquisitivo". |



@Cenario74
@Automatizar
@Pessoa
Esquema do Cenario: Gerenciar horário do cadastro do tipo funcionário
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro do tipo "Funcionário"
E selecionar aba "Dados do colaborador"
Quando clicar "Gerenciar horário"
E selecionar campo <Horario>
E inserir campo <ValidoEm>
E clicar em "Salvar"
Então emite <MensagemDeRetorno>

Exemplos:
| Horario    | ValidoEm   | MensagemDeRetorno                                                                         |
| Hora teste | 15/02/2024 | Alterações realizadas no horário irão refletir no relatório de “Apontamento do Operador”. |



@Cenario75
@Automatizar
@Pessoa
Cenario: Gerenciar horário do cadastro do tipo funcionário com simulação de horário
Dado acessar o sistema Sisloc com usuário Administrador
E selecionar "Cadastros"
E selecionar "Pessoa"
E clicar em "Pesquisar"
E clicar no cadastro do tipo "Funcionário"
E selecionar aba "Dados do colaborador"
Quando clicar "Gerenciar horário"
E clicar "Simular horário"
Então emite horário do funcionário



@Cenari76
@Automatizar
@Pessoa
Esquema do Cenario: Excluir pessoa do tipo de relacionamemto Cliente ou Fornecedor com nível sem acesso
Dado acessar o sistema Sisloc com usuário AQS sem acesso as funções mas com consulta
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Excluir"
Então apresenta a <MensagemDeRetorno>

Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario77
@Automatizar
@Pessoa
Esquema do Cenario: Excluir pessoa cadastrada no sistema com movimentação comercial
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Pesquisar"
E apresenta Cadastros
E selecionar <Codigo>
E clicar em "Excluir"
E apresenta <MensagemDeRetorno>
E clicar "Sim"
Então apresenta <MensagemDeSucesso>

Exemplos:
| Codigo | MensagemDeRetorno                               | MensagemDeSucesso                                                                                                 |
| 1      | Confirma exclusão do(s) seguinte(s) item(ns)? 1 | Verifique o cadastro da pessoa "7050 - Teste Obra 1". (3) Erro na exclusão. "Pessoa" relacionado(a) a "Contatos": |



@Cenario78
@Automatizar
@Pessoa
Esquema do Cenario: Excluir pessoa cadastrada no sistema sem movimentação comercial
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Pesquisar"
E apresenta Cadastros
E selecionar <Codigo>
E clicar em "Excluir"
E apresenta <MensagemDeRetorno>
E clicar "Sim"
Então exclui o registro

Exemplos:
| Codigo | MensagemDeRetorno                                  | MensagemDeSucesso              |
| 7068   | Confirma exclusão do(s) seguinte(s) item(ns)? 7068 | Cadastro excluído com sucesso! |



@Cenario79
@Automatizar
@Pessoa
Esquema do Cenario: Validação de junção de NF ao enviar NF
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Pesquisar"
E apresenta Cadastros
E selecionar <Codigo>
E selecionar aba "Informações Adicionais"
E selecionar campo <JuncaoNF>
E clicar "Salvar"
Então salva dados

Exemplos:
| Codigo | JuncaoNF |
| 7068   | Sim      |
| 7068   | Não      |



@Cenario80
@Automatizar
@Pessoa
Esquema do Cenario: Validação de Beneficiário de Regime Especial
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Pesquisar"
E apresenta Cadastros
E selecionar <Codigo>
E selecionar aba "Informações Adicionais"
E selecionar campo <BeneficiarioDeRegimeEspecial>
E clicar "Salvar"
Então salva dados

Exemplos:
| Codigo | BeneficiarioDeRegimeEspecial |
| 7068   | Não                          |



@Cenario81
@Automatizar
@Pessoa
Esquema do Cenario: Validação de Beneficiário de Regime Especial
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Pesquisar"
E apresenta Cadastros
E selecionar <Codigo>
E selecionar aba "Informações Adicionais"
E selecionar campo <BeneficiarioDeRegimeEspecial>
E inserir campo <Diferimento>
E inserir campo <DispositivoLegalDiferimento>
E clicar "Salvar"
Então salva dados

Exemplos:
| Codigo | BeneficiarioDeRegimeEspecial | Diferimento | DispositivoLegalDiferimento |
| 7068   | Sim                          | 1           | Teste de diferimento        |
| 7068   | Sim                          | 0,01        | Teste de diferimento        |



@Cenario82
@Automatizar
@Pessoa
Esquema do Cenario: Validação dos campos de Beneficiário de Regime Especial
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Pesquisar"
E apresenta Cadastros
E selecionar <Codigo>
E selecionar aba "Informações Adicionais"
E selecionar campo <BeneficiarioDeRegimeEspecial>
E inserir campo <Diferimento>
E inserir campo <DispositivoLegalDiferimento>
E clicar "Salvar"
Então emite <MensagemDeRetorno>

Exemplos:
| Codigo | BeneficiarioDeRegimeEspecial | Diferimento | DispositivoLegalDiferimento | MensagemDeRetorno                                                |
| 7068   | Sim                          |             | Teste de diferimento        | Campo "% diferimento" deverá está entre 0,01 ao 100              |
| 7068   | Sim                          | -1          | Teste de diferimento        | Campo "% diferimento" deverá está entre 0,01 ao 100              |
| 7068   | Sim                          | 110         | Teste de diferimento        | Campo "% diferimento" deverá está entre 0,01 ao 100              |
| 7068   | Sim                          | 0           | Teste de diferimento        | Campo "% diferimento" deverá está entre 0,01 ao 100              |
| 7068   | Sim                          | 1           |                             | Campo "Dispositivo Legal Diferimento" deverá está com informação |