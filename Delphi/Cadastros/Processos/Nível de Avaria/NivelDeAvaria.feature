#language: pt
#NivelDeAvaria
#Delphi


Funcionalidade: Cadastro de Avaria do equipamento na devolução de equipamentos
  Como cadastrar avaria de equipamentos
  Eu quero cadastrar avaria de equipamentos
  Para utilizar na devolução de equipamentos da ficha de locação


@Cenario1
@Automatizar
@NivelDeAvaria
Esquema do Cenario: Cadastrar avaria com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Cadastros"
E acessar "Nível de avaria"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@NivelDeAvaria
Esquema do Cenario: Cadastrar avaria com nível de acesso
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Nível de avaria"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E inserir <Codigo>
E inserir <Descricao>
E selecionar <Status>
E inserir <Percentual>
E selecionar <DiferenciadoPorEquipamento>
E clicar "Salvar"
Então grava dados
 
Exemplos:
| Codigo | Descricao | Status | Percentual | DiferenciadoPorEquipamento |
| 01     | Avaria 01 | Sim    | 50         | Não                        |
| 02     | Avaria 02 | Não    | 50         | Sim                        |



@Cenario3
@Automatizar
@NivelDeAvaria
Esquema do Cenario: Cadastrar avaria e exibição da aba produto
E acessar "Cadastros"
E acessar "Nível de avaria"
Quando clicar em "Adicionar"
E selecionar aba "Dados"
E inserir <Codigo>
E inserir <Descricao>
E selecionar <Status>
E inserir <Percentual>
E selecionar <DiferenciadoPorEquipamento>
E clicar "Salvar"
Então grava dados
E selecionar aba "Produto"
E inserir <Equipamento>
E clicar "Salvar"
E salva dados
 
Exemplos:
| Codigo | Descricao | Status | Percentual | DiferenciadoPorEquipamento | Equipamento   |
| 02     | Avaria 02 | Não    | 50         | Sim                        | Produto teste |