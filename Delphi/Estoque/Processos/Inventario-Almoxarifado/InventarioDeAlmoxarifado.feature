#language: pt
#InventarioDeAlmoxarifado
#Delphi


Funcionalidade: Gerar inventário de almoxarifado
  Como gerar inventário de almoxarifado de estoque
  Eu quero garantir a quantidade de itens no estoque
  Para controlar itens de estoque


@Cenario01
@Automatizar
@InventarioDeAlmoxarifado
Esquema do Cenario: Cadastrar inventário de almoxarifado sem acesso ao nível de acesso
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Estoque"
E acessar "Inventário de almoxarifado"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario02
@Automatizar
@InventarioDeAlmoxarifado
Esquema do Cenario: Cadastrar um inventário de almoxarifado no sistema
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Inventário de almoxarifado"
Quando clicar em "Adicionar"
E inserir <Almoxarifado>
E preencher demais campos
E clicar "Salvar"
Então gera "Inventário de almoxarifado"

Exemplos:
| Almoxarifado |
| 200          |



@Cenario03
@Automatizar
@InventarioDeAlmoxarifado
Esquema do Cenario: Cadastrar um inventário de almoxarifado no sistema e inserir itens
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Inventário de almoxarifado"
E clicar em "Adicionar"
E inserir <Almoxarifado>
E preencher demais campos
E clicar "Salvar"
Quando clicado em "Abrir Itens"
E clicar "Inserir"
Então carrega os itens


Exemplos:
| Almoxarifado |
| 200          |



@Cenario04
@Automatizar
@InventarioDeAlmoxarifado
Esquema do Cenario: Cadastrar um inventário de almoxarifado no sistema e inserir contação
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Inventário de almoxarifado"
E clicar em "Adicionar"
E inserir <Almoxarifado>
E preencher demais campos
E clicar "Salvar"
Quando clicado em "Abrir Itens"
E clicar "Inserir"
Então carrega os itens
E inserir <Localizacao>
E inserir <Contagem 1>
E inserir <Contagem 2>
E inserir <Contagem 3>


Exemplos:
| Almoxarifado | Localizacao | Contagem 1 | Contagem 2 | Contagem 3 |
| 200          | Teste       | 1          | 1          | 1          |



@Cenario05
@Automatizar
@InventarioDeAlmoxarifado
Esquema do Cenario: Cadastrar um inventário de almoxarifado no sistema e inserir contação e cancelar inserção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Inventário de almoxarifado"
E clicar em "Adicionar"
E inserir <Almoxarifado>
E preencher demais campos
E clicar "Salvar"
Quando clicado em "Abrir Itens"
E clicar "Inserir"
E carrega os itens
E inserir <Localizacao>
E inserir <Contagem 1>
E inserir <Contagem 2>
E inserir <Contagem 3>
E clicar em "Cancelar"
Então retorna para a grid sem inserir quantidade


Exemplos:
| Almoxarifado | Localizacao | Contagem 1 | Contagem 2 | Contagem 3 |
| 200          | Teste       | 1          | 1          | 1          |



@Cenario06
@Automatizar
@InventarioDeAlmoxarifado
Esquema do Cenario: Cadastrar um inventário de almoxarifado no sistema e inserir contação e salvar inserção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Inventário de almoxarifado"
E clicar em "Adicionar"
E inserir <Almoxarifado>
E preencher demais campos
E clicar "Salvar"
Quando clicado em "Abrir Itens"
E clicar "Inserir"
E carrega os itens
E inserir <Localizacao>
E inserir <Contagem 1>
E inserir <Contagem 2>
E inserir <Contagem 3>
E clicar em "Ok"
Então retorna para a grid inserindo quantidade


Exemplos:
| Almoxarifado | Localizacao | Contagem 1 | Contagem 2 | Contagem 3 |
| 200          | Teste       | 1          | 1          | 1          |



@Cenario07
@Automatizar
@InventarioDeAlmoxarifado
Esquema do Cenario: Cadastrar um inventário de almoxarifado no sistema e remover contação
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Inventário de almoxarifado"
E clicar em "Adicionar"
E inserir <Almoxarifado>
E preencher demais campos
E clicar "Salvar"
Quando clicado em "Abrir Itens"
E clicar "Remover todos"
Então retorna itens da cotação


Exemplos:
| Almoxarifado |
| 200          |


@Cenario08
@Automatizar
@InventarioDeAlmoxarifado
Esquema do Cenario: Cadastrar um inventário de almoxarifado no sistema e importar produtos
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Inventário de almoxarifado"
E clicar em "Adicionar"
E inserir <Almoxarifado>
E preencher demais campos
E clicar "Salvar"
Quando clicado em "Importar Inventário"
E inserir <Contagem>
E inserir <TipoDeInsercao>
E inserir <ImportarArquivo>
E clicar "Ok"
Então importa itens da cotação


Exemplos:
| Almoxarifado | Contagem | TipoDeInsercao   | ImportarArquivo |
| 200          | 01       | Inventário Geral | C:\Inventário   |



@Cenario07
@Automatizar
@InventarioDeAlmoxarifado
Esquema do Cenario: Cadastrar um inventário de almoxarifado no sistema e não importar produtos
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Inventário de almoxarifado"
E clicar em "Adicionar"
E inserir <Almoxarifado>
E preencher demais campos
E clicar "Salvar"
Quando clicado em "Importar Inventário"
E inserir <Contagem>
E inserir <TipoDeInsercao>
E inserir <ImportarArquivo>
E clicar "Não"
Então não importa itens da cotação


Exemplos:
| Almoxarifado | Contagem | TipoDeInsercao   | ImportarArquivo |
| 200          | 01       | Inventário Geral | C:\Inventário   |



@Cenario09
@Automatizar
@InventarioDeAlmoxarifado
Esquema do Cenario: Cadastrar um inventário de almoxarifado no sistema e concluir inventário
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Inventário de almoxarifado"
E clicar em "Adicionar"
E inserir <Almoxarifado>
E preencher demais campos
E clicar "Salvar"
Quando clicado em "Concluir inventário"
E emite <Mensagem>
E clicar em "Não"
Então não atualiza estoque


Exemplos:
| Almoxarifado | Mensagem                          |
| 200          | Confirma conclusão do inventário? |



@Cenario10
@Automatizar
@InventarioDeAlmoxarifado
Esquema do Cenario: Cadastrar um inventário de almoxarifado no sistema e concluir inventário
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Inventário de almoxarifado"
E clicar em "Adicionar"
E inserir <Almoxarifado>
E preencher demais campos
E clicar "Salvar"
Quando clicado em "Concluir inventário"
E emite <Mensagem>
E clicar em "Sim"
Então atualiza estoque

Exemplos:
| Almoxarifado | Mensagem                          |
| 200          | Confirma conclusão do inventário? |