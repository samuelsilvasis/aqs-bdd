#language: pt
#ServicesPatrimonio
#ServicesWeb


Funcionalidade: exibir informações relacionadas ao patrimônio 
  Como um usuário do Services Web
  Eu quero visualizar informações do patrimônio 
  Para facilitar atividades operacionais


@Cenario1
@Manual
@ServicesPatrimonio
Esquema do Cenario: Pesquisar um patrimonio 
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E clicar em "Cadastros"
E clicar em "Patrimônio"
E preencher <Pesquisa> 
Quando clicar "Lupa - Pesquisar"
Entao exibe os dados

Exemplos:
| Empresa | Pesquisa  |
| Matriz  | Betoneira |



@Cenario2
@Manual
@ServicesPatrimonio
Esquema do Cenario: Atualizar listagem  
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E clicar em "Cadastros"
E clicar em "Patrimônio" 
Quando clicar "Atualizar"
Entao atualiza listagem

Exemplos:
| Empresa |
| Matriz  |



@Cenario3
@Manual
@ServicesPatrimonio
Esquema do Cenario: Filtros 
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E clicar em "Cadastros"
E clicar em "Patrimônio"
E clciar em "Filtro"
E preencher os dados  
Quando clicar "Filtrar"
Entao exibe os dados filtrados 

Exemplos:
| Empresa |
| Matriz  |



@Cenario4
@Manual
@ServicesPatrimonio
Esquema do Cenario: Sincronizar com Sisloc
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>  
E clicar em "Cadastros"
E clicar em "Patrimônio"
Quando clicar "Atualizar/Sincornizar com Sisloc"
E preencher <IdPatrimonio>
E clicar "Ok"
Entao sincroniza com Sisloc 

Exemplos:
| Empresa | 7379         |
| Matriz  | IdPatrimonio |



@Cenario5
@Manual
@ServicesPatrimonio
Esquema do Cenario: Visualizar  informações do patrimônio 
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E clicar em "Cadastros"
E clicar em "Patrimônio"
Quando clicar "Ações"
Entao exibe dados do patrimônio 

Exemplos:
| Empresa |
| Matriz  |



@Cenario6
@Automatizar
@ServicesPatrimonio
Esquema do Cenario: Anexar arquivo ao patrimônio
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E clicar em "Cadastros"
E clicar em "Patrimônio"
E clicar <Patrimonio> 
E clicar "Anexos"
Quando clicar "Anexar Arquivos"
E selecionar arquivo 
E clicar "Salvar"
Entao grava anexo no patrimônio 

Exemplos:
| Empresa | Patrimonio |
| Matriz  | PG-11      |



@Cenario7
@Automatizar
@ServicesPatrimonio
Esquema do Cenario: Visualizar Código de barras 
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E clicar em "Cadastros"
E clicar em "Patrimônio"
E clicar "Editar"
Quando clicar "Código de Barras"
Entao exibe código de barras 

Exemplos:
| Empresa |
| Matriz  |



@Cenario8
@Automatizar
@ServicesPatrimonio
Esquema do Cenario: Visualizar QR Code 
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E clicar em "Cadastros"
E clicar em "Patrimônio"
E clicar "Editar"
Quando clicar "Código de Barras"
Entao exibe QR Code 

Exemplos:
| Empresa |
| Matriz  |



@Cenario9
@Automatizar
@ServicesPatrimonio
Esquema do Cenario: Excluir anexo 
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E clicar em "Cadastros"
E clicar em "Patrimônio"
E clicar <Patrimonio> 
E clicar "Anexos"
Quando clicar "Seta"
E clicar "Excluir"
E clicar "Sim"
Entao exclui arquivo 

Exemplos:
| Empresa | Patrimonio |
| Matriz  | PG-11      |



@Cenario10
@Automatizar
@ServicesPatrimonio
Esquema do Cenario: Editar anexo 
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E clicar em "Cadastros"
E clicar em "Patrimônio"
E clicar <Patrimonio> 
E clicar "Anexos"
E clicar "Seta"
Quando clicar "Editar"
E preencher os dados 
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemDeSucesso>  

Exemplos:
| Empresa | Patrimonio | MensagemDeSucesso                 |
| Matriz  | PG-11      | Aquivo(s) editado(s) com sucesso! |



@Cenario11
@Automatizar
@ServicesPatrimonio
Esquema do Cenario: Impirmir Códigos de Barras  
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E clicar em "Cadastros"
E clicar em "Patrimônio"
Quando clicar "Código de Barras"
E selecionar um relatório
E clicar "Imprimir"
Entao gera código de barras 

Exemplos:
| Empresa |
| Matriz  |



@Cenario12
@Automatizar
@ServicesPatrimonio
Esquema do Cenario: Impirmir QR Code  
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E clicar em "Cadastros"
E clicar em "Patrimônio"
Quando clicar "QR Code"
E selecionar um relatório
E clicar "Imprimir"
Entao gera código de barras 

Exemplos:
| Empresa |
| Matriz  |



@Cenario13
@Automatizar
@ServicesPatrimonio
Esquema do Cenario: Visualizar  informações do patrimônio com campos customizados 
Dado Esteja logado no Services Web 
E que esteja logado no Sisloc com usuário com acesso ao Estoque
E selecionar <Empresa>
E <Produto> esteja com <FormularioPatrimonio> preenchido 
Quando selecionar "Cadastros" no Services Web
E selecionar "Patrimônio"
E pesquisar o <Patrimonio> 
E clicar "Ações"
Entao exibe dados do patrimônio 

Exemplos:
| Empresa | Produto                      | FormularioPatrimonio | Patrimonio |
| Matriz  | Acabadora de Concreto PG100G | Dados Motor          | PG-30      |



@Cenario14
@Automatizar
@ServicesPatrimonio
Esquema do Cenario: Cancelar visualização de informações do patrimônio com campos customizados 
Dado Esteja logado no Services Web 
E que esteja logado no Sisloc com usuário com acesso ao Estoque
E selecionar <Empresa>
E <Produto> esteja com <FormularioPatrimonio> preenchido 
Quando selecionar "Cadastros" no Services Web
E selecionar "Patrimônio"
E pesquisar o <Patrimonio> 
E clicar "Ações"
Quando clicar "Volatr"
Entao retorna para tela de listagem 

Exemplos:
| Empresa | Produto                      | FormularioPatrimonio | Patrimonio |
| Matriz  | Acabadora de Concreto PG100G | Dados Motor          | PG-30      |



@Cenario15
@Automatizar
@ServicesPatrimonio
Esquema do Cenario: Imprimir etiqueta do código de barras pelo parimônio 
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E <Produto> esteja com <FormularioPatrimonio> preenchido 
E clicar em "Cadastros"
E clicar em "Patrimônio"
E pesquisar o <Patrimonio> 
E clicar "Ações"
Quando clicar "Código de Barras"
E selecionar um Documento
E clicar "Imprimir"
Entao gera etiqueta de código de barras 

Exemplos:
| Empresa | Produto                      | FormularioPatrimonio | Patrimonio |
| Matriz  | Acabadora de Concreto PG100G | Dados Motor          | PG-30      |



@Cenario16
@Automatizar
@ServicesPatrimonio
Esquema do Cenario: Cancelar impressão de etiqueta do código de barras pelo parimônio 
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E <Produto> esteja com <FormularioPatrimonio> preenchido 
E clicar em "Cadastros"
E clicar em "Patrimônio"
E pesquisar o <Patrimonio> 
E clicar "Ações"
Quando clicar "Código de Barras"
E selecionar um Documento
E clicar "Cancelar"
Entao fecha tela de impressão

Exemplos:
| Empresa | Produto                      | FormularioPatrimonio | Patrimonio |
| Matriz  | Acabadora de Concreto PG100G | Dados Motor          | PG-30      |



@Cenario17
@Automatizar
@ServicesPatrimonio
Esquema do Cenario: Imprimir etiqueta QR Code  pelo Patrimonio
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E <Produto> esteja com <FormularioPatrimonio> preenchido 
E clicar em "Cadastros"
E clicar em "Patrimônio"
E pesquisar o <Patrimonio> 
E clicar "Ações"
Quando clicar "QR Code"
E selecionar um Documento
E clicar "Imprimir"
Entao gera etiqueta de QR Code  

Exemplos:
| Empresa | Produto                      | FormularioPatrimonio | Patrimonio |
| Matriz  | Acabadora de Concreto PG100G | Dados Motor          | PG-30      |



@Cenario18
@Automatizar
@ServicesPatrimonio
Esquema do Cenario: Cancelar impressão etiqueta QR Code  pelo Patrimonio
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E <Produto> esteja com <FormularioPatrimonio> preenchido 
E clicar em "Cadastros"
E clicar em "Patrimônio"
E pesquisar o <Patrimonio> 
E clicar "Ações"
Quando clicar "QR Code"
E selecionar um Documento
E clicar "Cancelar"
Entao fecha tela de impressão  

Exemplos:
| Empresa | Produto                      | FormularioPatrimonio | Patrimonio |
| Matriz  | Acabadora de Concreto PG100G | Dados Motor          | PG-30      |



@Cenario19
@Automatizar
@ServicesPatrimonio
Esquema do Cenario: Imprimir etiqueta do código de barras pela listagem de patrimônios
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E <Produto> esteja com <FormularioPatrimonio> preenchido 
E clicar em "Cadastros"
E clicar em "Patrimônio"
Quando pesquisar o <Patrimonio> 
E clicar "Código de Barras"
E selecionar um Documento
E selecionar <ListaAtual>
E clicar "Imprimir"
Entao gera etiqueta de código de barras 

Exemplos:
| Empresa | Produto                      | FormularioPatrimonio | Patrimonio | ListaAtual |
| Matriz  | Acabadora de Concreto PG100G | Dados Motor          | PG-30      | Marcado    |
| Matriz  | Acabadora de Concreto PG100G | Dados Motor          | PG-30      | Desmarcado |



@Cenario20
@Automatizar
@ServicesPatrimonio
Esquema do Cenario: Cancelar impressão etiqueta do código de barras pela listagem de patrimônios
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E <Produto> esteja com <FormularioPatrimonio> preenchido 
E clicar em "Cadastros"
E clicar em "Patrimônio"
Quando pesquisar o <Patrimonio> 
E clicar "Código de Barras"
E selecionar um Documento
E selecionar <ListaAtual>
E clicar "Cancelar"
Entao fecha tela de impressão  

Exemplos:
| Empresa | Produto                      | FormularioPatrimonio | Patrimonio | ListaAtual |
| Matriz  | Acabadora de Concreto PG100G | Dados Motor          | PG-30      | Marcado    |
| Matriz  | Acabadora de Concreto PG100G | Dados Motor          | PG-30      | Desmarcado |



@Cenario21
@Automatizar
@ServicesPatrimonio
Esquema do Cenario: Imprimir etiqueta QR Code  pela listagem de Patrimoônios
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E <Produto> esteja com <FormularioPatrimonio> preenchido 
E clicar em "Cadastros"
E clicar em "Patrimônio"
Quando pesquisar o <Patrimonio> 
E clicar "QR Code"
E selecionar um Documento
E selecionar <ListaAtual>
E clicar "Imprimir"
Entao gera etiqueta de código de barras 

Exemplos:
| Empresa | Produto                      | FormularioPatrimonio | Patrimonio | ListaAtual |
| Matriz  | Acabadora de Concreto PG100G | Dados Motor          | PG-30      | Marcado    |
| Matriz  | Acabadora de Concreto PG100G | Dados Motor          | PG-30      | Desmarcado |



@Cenario22
@Automatizar
@ServicesPatrimonio
Esquema do Cenario: Cancelar impressão etiqueta QR Code  pela listagem de Patrimoônios
Dado Esteja logado no Services Web 
E esteja logado no Sisloc com o usuário com acesso ao Estoque
E selecionar <Empresa>
E <Produto> esteja com <FormularioPatrimonio> preenchido 
E clicar em "Cadastros"
E clicar em "Patrimônio"
Quando pesquisar o <Patrimonio> 
E clicar "QR Code"
E selecionar um Documento
E selecionar <ListaAtual>
E clicar "Cancelar"
Entao fecha tela de impressão 

Exemplos:
| Empresa | Produto                      | FormularioPatrimonio | Patrimonio | ListaAtual |
| Matriz  | Acabadora de Concreto PG100G | Dados Motor          | PG-30      | Marcado    |
| Matriz  | Acabadora de Concreto PG100G | Dados Motor          | PG-30      | Desmarcado |
