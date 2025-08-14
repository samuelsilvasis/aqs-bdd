#language: pt
#CamposCustomizados
#ForcaDeVendas


Funcionalidade: Campos de preenchimento criados conforme a necessidade 
  Como um usuário do Força de Vendas
  Eu quero configurar campos customizados 
  Para utilizar nos processos do sistema 


Dado Esteja logado no Força de Vendas


@Cenario1
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Cadastrar campo customizado 
E selecionar <Empresa>  
E clicar "Configurações"
E clicar "Campos Customizados"
Quando clicar "+ Campo Customizado" 
E selecionar <Mascara>
E preencher os dados 
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Empresa | Mascara | MensagemDeSucesso                      |
| Matriz  | Data    | Campo teste aqs cadastrado com sucesso |



@Cenario2
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Editar status
E selecionar <Empresa>  
E clicar "Configurações"
E clicar "Campos Customizados"
Quando selecionar <Campo> 
E configurar <Ativo> 
E configurar <Mascara>
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Empresa | Campo     | Ativo | Mascara | MensagemDeSucesso                 |
| Matriz  | aqs teste | Sim   | Data    | Campo teste aqs salvo com sucesso |
| Matriz  | aqs teste | Não   | Data    | Campo teste aqs salvo com sucesso |



@Cenario3
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Cancelar cadastro de campo customizado
E selecionar <Empresa>  
E clicar "Configurações"
E clicar "Campos Customizados"
E clicar "+ Campos Customizados" 
Quando clicar "Cancelar"
Entao cancela cadastramento 

Exemplos:
| Empresa |
| Matriz  |



@Cenario4
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Cancelar exclusão do Campo Customizado
E selecionar <Empresa>    
E clicar "Configurações"
E clicar "Campos Customizados"
Quando clicar "Excluir" no <Formulario>  
E clicar "Não"
Entao não exclui Campo Customizado

Exemplos:
| Empresa | Formulario | MensagemDeSucesso                         | 
| Matriz  | teste aqs  | Formulario teste aqs excluido com sucesso | 



@Cenario5
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Excluir Campo Customizado
E selecionar <Empresa>    
E clicar "Configurações"
E clicar "Campos Customizados"
Quando clicar "Excluir" no <Formulario>  
E clicar "Sim"
Entao exclui o Campo Customizado
E apresenta <MensagemDeSucesso>

Exemplos:
| Empresa | Formulario | MensagemDeSucesso                         | 
| Matriz  | teste aqs  | Formulario teste aqs excluido com sucesso | 



@Cenario6
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Excluir Formulário Customizado com registro 
E selecionar <Empresa>    
E clicar "Configurações"
E clicar "Campo Customizados"
Quando clicar "Excluir" no <Formulario>  
E campo customizado possua registros
E clicar "Sim"
Entao apresenta <MensagemDeRetorno>

Exemplos:
| Empresa | Formulario | MensagemDeRetorno                                                                                         |
| Matriz  | teste aqs  | Não é possível excluir "Campo (274 - aqs teste)".Registro vinculado a outros processos:Valores (IDs: 296) |



@Cenario7
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Pesquisar campo customizado 
E selecionar <Empresa>    
E clicar "Configurações"
E clicar "Campo Customizados"
Quando clicar "Pesquisar"
E preenhcer os dados 
E clicar "Lupa - Pesquisar"
Entao exibe dados  

Exemplos:
| Empresa |
| Matriz  |



@Cenario8
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Atualizar listagem 
E selecionar <Empresa>    
E clicar "Configurações"
E clicar "Campo Customizados"
Quando clicar "Atualizar"
Entao atualiza listagem 

Exemplos:
| Empresa |
| Matriz  |



@Cenario9
@Automatizar
@FormularioCustomizado
Esquema do Cenario: Auditoria Campo customizado
E selecionar <Empresa>    
E clicar "Configurações"
E clicar "Campo Customizados"
Quando clicar "Auditoria"
E clicar "Ação"
Entao exibe <Alerta> 

Exemplos: 
| Empresa | Alerta                                                                                                                                                                                                                                                                                   |
| Matriz  | {"Id":115,"Descricao":"Confirmação CunzoloCampinas Comercial Locação","URL":"0206ee8f-2cdd-4a42-a0c1-11c0496ebff9","isControleInterno":true,"InsertedAt":"2019-06-18T13:14:51Z","InsertedUserId":1144,"UpdatedAt":"2019-06-18T13:14:51Z","UpdatedUserId":1144,"foAcessoFormulárioId":83} |
