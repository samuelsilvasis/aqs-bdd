#language: pt
#ComposicaoEquipamento
#ForcaDeVendasWeb


Funcionalidade: Permitir consultar os equipamentos com suas composições cadastradas no Sisloc
  Como um usuário do Força de Vendas Web
  Eu quero acessar as funcionalidades do sistema 
  Para realizar propostas com equipamentos por Composição



@Cenario1
@Automatizar
@ComposicaoEquipamento
Esquema do Cenario: Consultar equipamento com sua composição através do filtro
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Consultas"
E selecionar "Composição x Equipamento"
Quando inserir <Grupo>
E inserir <Descricao>
E selecionar <Ativo>
E clicar em "Filtrar"
Entao apresenta os dados
E apresenta a <DescricaoComposicao>

Exemplos:
| Grupo     | Descricao                     | Ativo | DescricaoComposicao           |
| BETONEIRA | Betoneira 400L c/motor Diesel | Sim   | Betoneira 400L c/motor Diesel |



@Cenario2
@Automatizar
@ComposicaoEquipamento
Cenario: Consultar equipamento com sua composição sem filtro
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Consultas"
E selecionar "Composição x Equipamento"
Quando clicar em "Filtrar"
Entao apresenta todos os dados cadastrados



@Cenario3
@Automatizar
@ComposicaoEquipamento
Esquema do Cenario: Visualizar detalhes do equipamento com sua composição através do filtro
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Consultas"
E selecionar "Composição x Equipamento"
Quando inserir <Grupo>
E inserir <Descricao>
E selecionar <Ativo>
E clicar em "Filtrar"
E selecionar <DescricaoComposicao>
E clicar em "Ações"
E clicar na aba "Detalhes"
Entao apresenta os dados

Exemplos:
| Grupo     | Descricao                     | Ativo | DescricaoComposicao           |
| BETONEIRA | Betoneira 400L c/motor Diesel | Sim   | Betoneira 400L c/motor Diesel |



@Cenario4
@Automatizar
@ComposicaoEquipamento
Esquema do Cenario: Visualizar itens da composição do equipamento através do filtro
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Consultas"
E selecionar "Composição x Equipamento"
Quando inserir <Grupo>
E inserir <Descricao>
E selecionar <Ativo>
E clicar em "Filtrar"
E selecionar <DescricaoComposicao>
E clicar em "Ações"
E clicar na aba "Itens da Composição"
Entao apresenta os dados

Exemplos:
| Grupo     | Descricao                     | Ativo | DescricaoComposicao           |
| BETONEIRA | Betoneira 400L c/motor Diesel | Sim   | Betoneira 400L c/motor Diesel |



@Cenario5
@Automatizar
@ComposicaoEquipamento
Esquema do Cenario: Consultar equipamento com sua composição sem registro
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Consultas"
E selecionar "Composição x Equipamento"
Quando inserir <Grupo>
E inserir <Descricao>
E selecionar <Ativo>
E clicar em "Filtrar"
Entao não apresenta dados

Exemplos:
| Grupo     | Descricao                     | Ativo | DescricaoComposicao |
| BETONEIRA | Betoneira 400L c/motor Diesel | Não   | Sem registros...    |



@Cenario6
@Automatizar
@ComposicaoEquipamento
Esquema do Cenario: Consultar equipamento com sua composição e limpar filtro
Dado que esteja logado ao Sisloc com usuário funcionário 
E esteja logado no Força de Vendas Web com usuário funcionário
E selecionar "Consultas"
E selecionar "Composição x Equipamento"
Quando inserir <Grupo>
E inserir <Descricao>
E selecionar <Ativo>
E clicar em "Filtrar"
E clicar em "Limpar"
Entao apresenta todos os dados cadastrados

Exemplos:
| Grupo     | Descricao                     | Ativo | 
| BETONEIRA | Betoneira 400L c/motor Diesel | Sim   |


