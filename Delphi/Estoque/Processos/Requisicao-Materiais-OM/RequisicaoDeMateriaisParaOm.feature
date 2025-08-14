#language: pt
#RequisiçãoDeMateriaisParaOm
#Delphi


Funcionalidade:Requisistar materiais para realizar manutenção em equiapamentos
  Como um usuário do Sisloc 
  Eu quero requisitar materiais 
  Para realizar manutenção nos equipamentos 



@Cenario01
@Automatizado 
@RequisiçãoDeMateriaisParaOm
Esquema do Cenario: Requisitar material de produto com dados complementares de peça
E selecionar "Estoque"
E selecionar "Requisição de materiais para OM"
E clicar "Filtrar"
E selecionar <Equipamento>
E equipamento tenha dados de peças preenchidos
Quando clicar "Requisistar"
E selecionar <Produto>
E clicar "Ok" 
Então grava o item 
E grava informações complementares na requisição 

Exemplos:
| Requisição | Equipamento            | Produto    |
| 1234       | Acabadorra de Concreto | Peça Teste |



@Cenario02
@Automatizado
@RequisiçãoDeMateriaisParaOm
Esquema do Cenario: Requisitar material de produto sem dados complementares de peça 
E selecionar "Estoque"
E selecionar "Requisição de materiais para OM"
E clicar "Filtrar"
E selecionar <Equipamento>
E equipamento esteja sem os dados de peça preenchido 
Quando clicar "Requisistar Material"
E clicar "Requisitar"
E selecionar <Produto>
E clicar "Ok" 
Então grava o item 
E informações complementares não são preenchidas

Exemplos: 
| Requisição | Equipamento            | Produto    |
| 1234       | Acabadorra de Concreto | Peça Teste |



@Cenario03
@Automatizado
@RequisiçãoDeMateriaisParaOm
Esquema do Cenario: Requisitar material de produto com informações de peças incompletas  
E selecionar "Estoque"
E selecionar "Requisição de materiais para OM"
E clicar "Filtrar"
E selecionar <Equipamento>
E equipamento esteja com os dados de peça incompletos  
Quando clicar "Requisistar Material"
E clicar "Requisitar"
E selecionar <Produto>
E clicar "Ok" 
Então grava o item 
E informações complementares são preenchidas como estão no cadastro do produto 

Exemplos: 
| Requisição | Equipamento            | Produto    |
| 1234       | Acabadorra de Concreto | Peça Teste |
