#language: pt
#FormularioCustomizado
#ForcaDeVendas


Funcionalidade: Um formulário customizado poderá ser utilizado como base para vários processos no Sisloc
  Como um usuário do Força de Vendas
  Eu quero configurar o formulário customizado 
  Para utilizar nos processos do sistema 


Dado Esteja logado no Força de Vendas


@Cenario1
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Cadastrar Formulário
E selecionar <Empresa>  
E clicar "configurações"
E clicar "Formulários Customizados"
Quando clicar "+ Formulário Customizado" 
E preencher <Descricao>
E selecionar <Aplicacao>
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Empresa | Descricao  | Aplicacao  | MensagemDeSucesso                           |
| Matriz  | teste aqs  | Proposta   | Formulário teste aqs cadastrado com sucesso |
| Matriz  | Desmarcado | Prospecção | Formulário teste aqs cadastrado com sucesso |



@Cenario2
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Cancelar cadastro de formulário
E selecionar <Empresa>  
E clicar "configurações"
E clicar "Formulários Customizados"
E clicar "+ Formulário Customizado" 
Quando clicar "Cancelar"
Entao cancela cadastramento 

Exemplos:
| Empresa |
| Matriz  |



@Cenario3
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Configurar campos no Formulário Customizado
E selecionar <Empresa>    
E clicar "configurações"
E clicar "Formulários Customizados"
E clicar "Editar" no <Formulario>  
Quando clicar "+ Campo" 
E preencher <Ordem>
E preenhcer <Campo>
E preencher <Identificador>
E <Configurar> "Campo obrigatório"
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Empresa | Formulario | Ordem | Campo       | Identificador | Configurar | MensagemDeSucesso                 |
| Matriz  | teste aqs  | 1     | Apontamento | Ap            | Marcado    | Formulário atualizado com sucesso |



@Cenario4
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Cancelar configuração de campos no Formulário Customizado
E selecionar <Empresa>    
E clicar "configurações"
E clicar "Formulários Customizados"
E clicar "Editar" no <Formulario>  
E clicar "+ Campo" 
Quando clicar em "Excluir"
Entao Cancela configuração do campo

Exemplos:
| Empresa | Formulario      |
| Matriz  | teste aqs texto |



@Cenario5
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Editar campos no Formulário Customizado
E selecionar <Empresa>    
E clicar "configurações"
E clicar "Formulários Customizados"
E clicar "Editar" no <Formulario>  
E esteja com <Aplicacao> 
E esteja com <Campo> preenchido
Quando clicar "Editar" 
E preencher os dados 
E clicar "Salvar"
Entao grava os dados 

Exemplos:
| Empresa | Formulario | Aplicacao | Campo       | 
| Matriz  | teste aqs  | Proposta  | Apontamento | 



@Cenario6
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Configurar correlação do campo com o Sisloc no Formulário Customizado
E selecionar <Empresa>    
E clicar "configurações"
E clicar "Formulários Customizados"
E clicar "Editar" no <Formulario>  
E esteja com <Aplicacao> 
E esteja com <Campo> preenchido
Quando clicar "Correlacionar com Sisloc" 
E selecionar <Correlacao>
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Empresa | Formulario | Aplicacao | Campo       | Correlacao | MensagemDeSucesso                  |
| Matriz  | teste aqs  | Proposta  | Apontamento | Ap         | Correlacão configurada com sucesso |



@Cenario7
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Excluir campo no formulário customizado
E selecionar <Empresa>    
E clicar "configurações"
E clicar "Formulários Customizados"
E clicar "Editar" no <Formulario>  
E esteja com <Aplicacao> 
E esteja com <Campo> preenchido
Quando clicar "Excluir" 
E clicar "Sim"
Entao exclui o campo 

Exemplos:
| Empresa | Formulario | Aplicacao | Campo       |
| Matriz  | teste aqs  | Proposta  | Apontamento |



@Cenario8
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Cancelar exclusão de Formulário Customizado
E selecionar <Empresa>    
E clicar "configurações"
E clicar "Formulários Customizados"
Quando clicar "Excluir" no <Formulario>  
E clicar "Não"
Entao não exclui Formulário Customizado

Exemplos:
| Empresa | Formulario | MensagemDeSucesso                         | 
| Matriz  | teste aqs  | Formulario teste aqs excluido com sucesso | 



@Cenario9
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Excluir Formulário Customizado
E selecionar <Empresa>    
E clicar "configurações"
E clicar "Formulários Customizados"
Quando clicar "Excluir" no <Formulario>  
E clicar "Sim"
Entao exclui o Formulário Customizado
E apresenta <MensagemDeSucesso>

Exemplos:
| Empresa | Formulario | MensagemDeSucesso                         | 
| Matriz  | teste aqs  | Formulario teste aqs excluido com sucesso | 



@Cenario10
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Excluir Formulário Customizado com registro 
E selecionar <Empresa>    
E clicar "configurações"
E clicar "Formulários Customizados"
Quando clicar "Excluir" no <Formulario>  
E formulário possua registros
E clicar "Sim"
Entao apresenta <MensagemDeRetorno>

Exemplos:
| Empresa | Formulario | MensagemDeRetorno                                                                                                       |
| Matriz  | teste aqs  | Não é possível excluir "Formulario (26 - Teste Sincronização)".Registro vinculado a outros processos:Valores (IDs: 296) |



@Cenario11
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Pesquisar Formulário  
E selecionar <Empresa>    
E clicar "configurações"
E clicar "Formulários Customizados"
Quando clicar "Pesquisar"
E preenhcer os dados 
E clicar "Lupa - Pesquisar"
Entao exibe dados  

Exemplos:
| Empresa |
| Matriz  |



@Cenario12
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Atualizar listagem 
E selecionar <Empresa>    
E clicar "configurações"
E clicar "Formulários Customizados"
Quando clicar "Atualizar"
Entao atualiza listagem 

Exemplos:
| Empresa |
| Matriz  |



@Cenario13
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Auditoria Formulário 
E selecionar <Empresa>    
E clicar "configurações"
E clicar "Formulários Customizados"
Quando clicar "Auditoria"
E clicar "Ação"
Entao exibe <Alerta> 

Exemplos: 
| Empresa | Alerta                                                                                                                                                                                                                                                                                   |
| Matriz  | {"Id":115,"Descricao":"Confirmação CunzoloCampinas Comercial Locação","URL":"0206ee8f-2cdd-4a42-a0c1-11c0496ebff9","isControleInterno":true,"InsertedAt":"2019-06-18T13:14:51Z","InsertedUserId":1144,"UpdatedAt":"2019-06-18T13:14:51Z","UpdatedUserId":1144,"foAcessoFormulárioId":83} |
