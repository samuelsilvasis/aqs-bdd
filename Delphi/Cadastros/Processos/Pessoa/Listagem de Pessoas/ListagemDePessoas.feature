#language: pt
#ListagemDePessoas
#Delphi

Funcionalidade: Listagem de pessoas
  Como listar as informações das pessoas cadastradas
  Eu quero listar as informações de pessoa
  Para listar as informações do cadastro de pessoa em formato de relatório


@Cenario1
@Automatizar
@ListagemDePessoas
Esquema do Cenario: Acessar a listagem de pessoa
Dado acessar o sistema Sisloc com usuário SA mas com consulta
E acessar com nível "Sem Acesso"
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Listagem de Pessoa"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
|Usuário não tem permissão para executar esta operação.|


@Cenario2
@Automatizar
@ListagemDePessoas
Esquema do Cenário: Listar informações do cadastro de pessoa completa com intervalo de data sem cadastro
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Listagem de Pessoa"
E selecionar "Opções"
E marcar <Listagem>
E selecionar "Filtro"
E inserir <ValidadeDoCadastroDe>
E inserir <ValidadeDoCadastroAte>
E clicar "Relatório"
Então apresenta <MensagemDeRetorno>

Exemplos:
| Listagem | ValidadeDoCadastroDe | ValidadeDoCadastroAte | MensagemDeRetorno                                                                                   |
| Completa | 18/03/2024           | 18/03/2025            | Não foi possível gerar o relatório: Nenhuma pessoa foi selecionada para os critérios especificados. |



@Cenario3
@Automatizar
@ListagemDePessoas
Esquema do Cenário: Listar informações do cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Listagem de Pessoa"
E selecionar "Opções"
E marcar <Listagem>
E selecionar "Filtro"
E inserir <ValidadeDoCadastroDe>
E inserir <ValidadeDoCadastroAte>
E clicar "Relatório"
Então apresenta "Relatório" com dados dos clientes

Exemplos:
| Listagem | ValidadeDoCadastroDe | ValidadeDoCadastroAte |
| Completa | 18/03/2020           | 18/03/2021            |



@Cenario4
@Automatizar
@ListagemDePessoas
Esquema do Cenário: Listar informações do cadastro de pessoa com datas incorretas
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Listagem de Pessoa"
E selecionar "Opções"
E marcar <Listagem>
E selecionar "Filtro"
E inserir <ValidadeDoCadastroDe>
E inserir <ValidadeDoCadastroAte>
E clicar "Relatório"
Então apresenta <MensagemDeRetorno>

Exemplos:
| Listagem | ValidadeDoCadastroDe | ValidadeDoCadastroAte | MensagemDeRetorno                                                                |
| Completa | 18/03/2022           | 18/03/2021            | "Intervalo data de cadastro" não pode ter a data final menor que a data inicial. |



@Cenario5
@Automatizar
@ListagemDePessoas
Esquema do Cenário: Listar informações do cadastro de pessoa reduzida com poucos campos selecionado.
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Listagem de Pessoa"
E selecionar "Opções"
E marcar <Listagem>
E selecionar "Filtro"
E inserir <ValidadeDoCadastroDe>
E inserir <ValidadeDoCadastroAte>
E clicar "Relatório"
E marcar "Campos" para ser impresso
E clicar "Relatório"
Então apresenta "Relatório"

Exemplos:
| Listagem | ValidadeDoCadastroDe | ValidadeDoCadastroAte | MensagemDeRetorno                                                                |
| Reduzida | 18/03/2022           | 18/03/2021            | "Intervalo data de cadastro" não pode ter a data final menor que a data inicial. |



@Cenario6
@Automatizar
@ListagemDePessoas
Esquema do Cenário: Listar informações do cadastro de pessoa reduzida com muitos campos selecionado.
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Listagem de Pessoa"
E selecionar "Opções"
E marcar <Listagem>
E selecionar "Filtro"
E inserir <ValidadeDoCadastroDe>
E inserir <ValidadeDoCadastroAte>
E clicar "Relatório"
E marcar "Campos" para ser impresso
E clicar "Relatório"
Então apresenta "Relatório"

Exemplos:
| Listagem | ValidadeDoCadastroDe | ValidadeDoCadastroAte | MensagemDeRetorno                  |
| Reduzida | 18/03/2022           | 18/03/2021            | Alguns campos não serão mostrados. |