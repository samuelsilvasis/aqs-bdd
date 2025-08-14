#language: pt
#GerenciarRotas 
#ServicesWeb


Funcionalidade: Gerenciar rotas das atividades
  Como um usuário do Services Web 
  Eu quero gerenciar rotas para as atividades 
  Para ter controle do fluxo de entrega 


Dado esteja logado no Força de Vendas Web


@Cenario1
@Automatizar
@GerenciarRotas
Esquema do Cenario: Exibir mapa 
E selecionar <Empresa>
E selecionar "Rotas"
Quando clicar "Gerenciar Rotas"
Entao exibe o mapa  

Exemplos:
| Empresa |
| Matriz  |



@Cenario2
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Exibir detalhes atividade
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
Quando clicar em <Atividade>
Entao exibe os dados 

Exemplos:
| Empresa | Atividade           |
| Matriz  | Remessa - 100332-01 |



@Cenario3
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Exibir rotas no mapa 
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
E clicar "Rotas Criadas"
E clicar "Previstas"
Quando clicar em "Exibir rotas no mapa"
Entao exibe os dados 

Exemplos:
| Empresa |
| Matriz  |



@Cenario4
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Editar pelo mapa 
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
E clicar "Previstas"
Quando clicar editar <Rota>
Entao abre rota para alteração 

Exemplos:
| Empresa | Rota              |
| Matriz  | Rota correção AQS |



@Cenario5
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Ocultar uma rota 
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
E clicar "Liberadas"
Quando clicar "olho"
Entao  oculta a rota 

Exemplos:
| Empresa |
| Matriz  |



@Cenario6
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Novas Rotas 
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
Quando clicar "Adicionar" em <Atividade>
Entao cria nova rota 

Exemplos:
| Empresa | Atividade          |
| Matriz  | Manutenção - 18063 |



@Cenario7
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Editar data prevista atividade 
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
E clicar "Editar data prevista" em <Atividade>
Quando alterar os dados 
E clicar "Salvar"
Entao grava os dados

Exemplos:
| Empresa | Atividade          |
| Matriz  | Manutenção - 18063 |



@Cenario8
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Alterar endereço da atividade 
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
E clicar "Atualizar localização" em <Atividade>
Quando alterar os dados 
E clicar "Salvar"
Entao grava os dados  
E apresenta <MensagemDeSucesso>

Exemplos:
| Empresa | Atividade          | MensagemDeSucesso          |
| Matriz  | Manutenção - 18063 | Endereço salvo com sucesso |



@Cenario9
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Juntar atividades a uma rota existente 
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
Quando clicar "Juntar a uma rota existente" em <Atividade>
Entao grava nova rota 

Exemplos:
| Empresa | Atividade          |
| Matriz  | Manutenção - 18063 |



@Cenario10
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Alterar endereços inválidos 
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
E clicar "Total atividades sem localização"
E clicar "Editar"
Quando alterar os dados 
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | MensagemDeSucesso          |
| Matriz  | Endereço salvo com sucesso |



@Cenario11
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Centralizar empresa  
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
Quando clicar "Centralizar Empresa"
Entao cetraliza <Empresa> no mapa

Exemplos:
| Empresa |
| Matriz  |



@Cenario12
@Automatizar
@GerenciarRotas
Esquema do Cenario: Filtrar Atividades
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
Quando clicar "Filtro"
E inserir dados do filtro 
E <Selecionar> "Motorista relacionado ao Sisloc"
E clicar  "Filtrar"
Entao apresenta a rota do filtro pesquisado  

Exemplos:
| Empresa | Selecionar |
| Matriz  | Marcado    |
| Matriz  | Desmarcado |



@Cenario13
@Automatizar
@GerenciarRotas
Esquema do Cenario: Pesquisar endereço 
E selecionar <Empresa>
E selecionar "Rotas"
Quando clicar "Buscar Endereço"
E inserir <Endereco>
E clicar  "Ok"
Entao apresenta localização 

Exemplos:
| Empresa | Endereco                                                      |
| Matriz  | Praça da Liberdade 600 - Savassi, Belo Horizonte/MG, 30140010 |



@Cenario14
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Atualizar rotas 
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
Quando clicar "Atualizar"
Entao atualiza as rotas 

Exemplos:
| Empresa |
| Matriz  |



@Cenario15
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Adicionar nova rota 
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
Quando clicar "Nova Rota"
Entao cria nova Rota  

Exemplos:
| Empresa |
| Matriz  |



@Cenario16
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Gerar rotas automaticamente 
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
Quando clicar "Gerar rotas automaticamente"
E confirmar "Ok"
Entao cria rota para atividades abertas

Exemplos:
| Empresa |
| Matriz  |



@Cenario17
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Adicionar atividade
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
Quando clicar "Adicionar Atividades"
E inserir os dados 
Entao cria ponto de atividade

Exemplos:
| Empresa |
| Matriz  |



@Cenario18
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Alterar  endereços sem localização 
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
E clicar "Endereços sem localização"
E clicar "Editar"
Quando alterar os dados 
E clicar "Salvar"
Entao grava os dados 
E apresenta <MensagemDeSucesso> 

Exemplos:
| Empresa | MensagemDeSucesso           |
| Matriz  | Endereço salvo com sucesso |



@Cenario19
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Excluir rota 
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
E haver <Rota> aberta 
Quando clicar "Excluir"
E confirmar "Excluir"
Entao exclui rota

Exemplos:
| Empresa | Rota   |
| Matriz  | Rota 1 |



@Cenario20
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Editar dados rota 
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
E haver <Rota> aberta 
Quando clicar "Editar Dados"
E clicar "Salvar"
Entao grava os dados 

Exemplos:
| Empresa | Rota   |
| Matriz  | Rota 1 |



@Cenario21
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Salvar rota 
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
E haver <Rota> preenchida
Quando clicar "Salvar Rota"
Entao grava os dados 

Exemplos:
| Matriz  | Rota 1 |
| Empresa | Rota   |



@Cenario22
@Automatizar
@GerenciarRotas 
Esquema do Cenario: Ordenar atividade
E selecionar <Empresa>
E selecionar "Rotas"
E clicar "Gerenciar Rotas"
E haver <Atividades> na <Rota>
Quando clicar "Ordenar e adicionar atividade na Rota"
E ordenar atividades 
E clicar "Salvar"
Entao grava os dados 

Exemplos:
| Empresa | Atividades                             |Rota   |
| Matriz  | Devolução 100332-01, Remessa 100332-01 |Rota 1 | 


