#language: pt
#Texto
#Delphi


Funcionalidade: Cadastrar texto para personalizar documentos em HTML
  Como cadastrar texto em HTML no sistema
  Eu quero cadastrar texto em HTML para emissão de documentos personalizados
  Para utilizar nas rotinas de emissão de documentos no sistema


@Cenario1
@Automatizar
@Texto
Esquema do Cenario: Cadastrar Texto com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Texto"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@Texto
Esquema do Cenario: Cadastrar texto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Texto"
Quando clicar em "Adicionar"
E selecionar <Nome>
E preencher campo <Formato>
E preencher campo <Documento>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| Nome  | Formato | Documento          |
| Teste | Texto   | Locação - Contrato |
| Teste | HTML    | Locação - Remessa  |



@Cenario3
@Automatizar
@Texto
Esquema do Cenario: Cadastrar texto e inserção de tags de HTML
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Texto"
Quando clicar em "Adicionar"
E selecionar <Nome>
E preencher campo <Formato>
E preencher campo <Documento>
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Gerar tags HTML"
Então gera tags HTML

Exemplos:
| Nome  | Formato | Documento           |
| Teste | HTML    | Locação - Devolução |



@Cenario4
@Automatizar
@Texto
Esquema do Cenario: Excluir texto
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Texto"
Quando clicar em "Pesquisar"
E exibir "Texto"
E selecionar <ID>
E preencher campos disponíveis
E clicar em "Excluir"
Então exclui o cadastro de texto

Exemplos:
| ID |
| 1  |