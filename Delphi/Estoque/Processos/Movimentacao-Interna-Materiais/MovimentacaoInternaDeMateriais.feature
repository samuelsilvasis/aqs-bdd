#language: pt
#MovimentacaoInternaDeMateriais
#Delphi


Funcionalidade: Baixa de estoque na movimentação interna de materiais
  Como baixar estoque de material de uso e consumo
  Eu quero fazer a movimentação interna de materiais de uso e consumo
  Para baixar o estoque de produto ao qual foi usado internamente


@Cenario1
@Automatizar
@MovimentacaoInternaDeMateriais
Esquema do Cenario: Cadastrar movimentação interna de materias com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Estoque"
E acessar "Movimentação interna de materiais"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@MovimentacaoInternaDeMateriais
Esquema do Cenario: Cadastrar cabeçalho da movimentação interna de materiais
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Movimentação interna de materiais"
Quando clicar em "Adicionar"
E preencher campo <Responsavael>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| Responsavael |
| 1            |



@Cenario3
@Automatizar
@MovimentacaoInternaDeMateriais
Esquema do Cenario: Cadastrar cabeçalho e itens na movimentação interna de materiais
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Movimentação interna de materiais"
Quando clicar em "Adicionar"
E preencher campo <Responsavael>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E clicar "Adicionar Registro"
E preencher campo <Material>
E preencher campo <Quantidade>
E clicar em "Salvar"

Exemplos:
| Responsavael | Material | Tipo  | Quantidade |
| 1            | 90313690 | Saída | 1          |



@Cenario4
@Automatizar
@MovimentacaoInternaDeMateriais
Esquema do Cenario: Cadastrar cabeçalho e itens na movimentação interna de materiais
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Movimentação interna de materiais"
Quando clicar em "Adicionar"
E preencher campo <Responsavael>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E clicar "Adicionar Registro"
E preencher campo <Material>
E preencher campo <Quantidade>
E <Tipo> movimentação
E clicar em "Salvar"

Exemplos:
| Responsavael | Material | Tipo  | Quantidade |
| 1            | 90313690 | Saída | 1          |



@Cenario5
@Automatizar
@MovimentacaoInternaDeMateriais
Esquema do Cenario: Atualizar baixa estoque na movimentação interna de materiais
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Movimentação interna de materiais"
Quando clicar em "Adicionar"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Adicionar Registro"
E preencher campos disponíveis
E clicar em "Salvar"
E clicar em "Atualizar Estoque"
Então baixa estoque

Exemplos:
| Responsavael | Material | Tipo  | Quantidade |
| 1            | 90313690 | Saída | 1          |



@Cenario6
@Automatizar
@MovimentacaoInternaDeMateriais
Esquema do Cenario: Atualizar entrada estoque na movimentação interna de materiais
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Movimentação interna de materiais"
Quando clicar em "Adicionar"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E clicar "Adicionar Registro"
E preencher campos disponíveis
E clicar em "Salvar"
E clicar em "Atualizar Estoque"
Então adiciona quantidade estoque

Exemplos:
| Responsavael | Material | Tipo    | Quantidade |
| 1            | 90313690 | Entrada | 1          |



@Cenario7
@Automatizar
@MovimentacaoInternaDeMateriais
Esquema do Cenario: Remover item de estoque na movimentação interna de materiais
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Movimentação interna de materiais"
Quando clicar em "Adicionar"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
E selecionar <Item>
E clicar "Remover Registro"
Então remove o item

Exemplos:
| Item |
| 1    |