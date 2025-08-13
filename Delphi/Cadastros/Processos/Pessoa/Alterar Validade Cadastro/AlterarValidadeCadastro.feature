#language: pt
#AlterarValidadeCadastro
#Delphi


Funcionalidade: Alterar validade cadastro
  Como alterar a validade de cadastro de pessoa
  Eu quero alterar a validade de cadastro de pessoa em massa
  Para alterar a validade de cadastra de pessoa filtrando por relacionamento e alterando em massa


@Cenario1
@Automatizar
@AlterarValidadeCadastro
Esquema do Cenario: Alterar validade de cadastro com nível sem acesso
Dado acessar o sistema Sisloc com usuário SA
E acessar com nível "Sem Acesso"
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Alterar Validade Cadastro"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
|Usuário não tem permissão para executar esta operação.|



@Cenario2
@Automatizar
@AlterarValidadeCadastro
Esquema do Cenário: Alterar a validade do cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Alterar Validade Cadastro"
E inserir <NovaDatadeValidade>
E selecionar <TipoRelacionamento>
E inserir data <CadastroDe>
E inserir data <CadastroAte>
E inserir data <ValidadeCadastroAtualDe>
E inserir data <ValidadeCadastroAtualAte>
E clicar "Ok"
E apresenta a <MensagemDeRetorno>
E clicar em "Sim"
Então apresenta a <MensagemDeSucesso>
E altera data de validade dos clientes


Exemplos:
| NovaDatadeValidade | TipoRelacionamento | CadastroDe | CadastroAte | ValidadeCadastroAtualDe | ValidadeCadastroAtualAte | MensagemDeRetrono                                                                                                         | MensagemDeSucesso                                 |
| 08/02/2024         | Cliente            |            |             | 12/02/2024              | 13/02/2024               | Este processo irá alterar a data de validade de cadastro de todas as pessoas conforme a tela de filtro. Deseja confirmar? | Alteração de validade cadastro salvo com sucesso! |
| 09/02/2024         | Obra               | 13/02/2024 | 14/02/2024  |                         |                          | Este processo irá alterar a data de validade de cadastro de todas as pessoas conforme a tela de filtro. Deseja confirmar? | Alteração de validade cadastro salvo com sucesso! |



@Cenario3
@Automatizar
@AlterarValidadeCadastro
Esquema do Cenário: Alterar a validade do cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Alterar Validade Cadastro"
E inserir <NovaDatadeValidade>
E selecionar <TipoRelacionamento>
E inserir data <CadastroDe>
E inserir data <CadastroAte>
E inserir data <ValidadeCadastroAtualDe>
E inserir data <ValidadeCadastroAtualAte>
E clicar "Ok"
E apresenta a <MensagemDeRetorno>
E clicar em "Não"
Então não altera data de validade

Exemplos:
| NovaDatadeValidade | TipoRelacionamento | CadastroDe | CadastroAte | ValidadeCadastroAtualDe | ValidadeCadastroAtualAte | MensagemDeRetrono                                                                                                         |
| 08/02/2024         | Cliente            |            |             | 12/02/2024              | 13/02/2024               | Este processo irá alterar a data de validade de cadastro de todas as pessoas conforme a tela de filtro. Deseja confirmar? |
| 09/02/2024         | Obra               | 13/02/2024 | 14/02/2024  |                         |                          | Este processo irá alterar a data de validade de cadastro de todas as pessoas conforme a tela de filtro. Deseja confirmar? |



@Cenario4
@Automatizar
@AlterarValidadeCadastro
Esquema do Cenário: Alterar a validade do cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Alterar Validade Cadastro"
E inserir <NovaDatadeValidade>
E selecionar <TipoRelacionamento>
E inserir data <CadastroDe>
E inserir data <CadastroAte>
E inserir data <ValidadeCadastroAtualDe>
E inserir data <ValidadeCadastroAtualAte>
E clicar "Cancelar"
Então não altera data de validade e fecha a tela "Alterar Validade Cadastro"

Exemplos:
| NovaDatadeValidade | TipoRelacionamento | CadastroDe | CadastroAte | ValidadeCadastroAtualDe | ValidadeCadastroAtualAte | MensagemDeRetrono                                                                                                         |
| 08/02/2024         | Cliente            |            |             | 12/02/2024              | 13/02/2024               | Este processo irá alterar a data de validade de cadastro de todas as pessoas conforme a tela de filtro. Deseja confirmar? |
| 09/02/2024         | Obra               | 13/02/2024 | 14/02/2024  |                         |                          | Este processo irá alterar a data de validade de cadastro de todas as pessoas conforme a tela de filtro. Deseja confirmar? |



@Cenario5
@Automatizar
@AlterarValidadeCadastro
Esquema do Cenário: Alterar a validade do cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Pessoa"
Quando clicar em "Alterar Validade Cadastro"
E inserir <NovaDatadeValidade>
E selecionar <TipoRelacionamento>
E inserir data <CadastroDe>
E inserir data <CadastroAte>
E inserir data <ValidadeCadastroAtualDe>
E inserir data <ValidadeCadastroAtualAte>
E clicar "Ok"
Então apresenta a <MensagemDeRetorno>

Exemplos:
| NovaDatadeValidade | TipoRelacionamento | CadastroDe | CadastroAte | ValidadeCadastroAtualDe | ValidadeCadastroAtualAte | MensagemDeRetrono                                                             |
| 08/02/2024         | Cliente            |            |             | 12/03/2024              | 13/02/2024               | "Validade cadastro atual" não pode ter a data final menor que a data inicial. |
| 09/02/2024         | Obra               | 13/03/2024 | 14/02/2024  |                         |                          | "Cadastro" não pode ter a data final menor que a data inicial.                |