#language: pt
#TiposOrdemManutencao
#Delphi


Funcionalidade: Cadastrar novas opções de Tipo de Manutenção
  Como um Usuário do Sisloc 
  Eu quero cadastrar um Tipo de Ordem de Manutenção 
  Para utilizar nos processos gerenciais da empresa 


@Cenario1
@Automatizar
@TiposOrdemManutencao
Esquema do Cenario: Cadastrar Tipos de Ordem de Manutenção 
Dado esteja logado no Sisloc com Usuário com acesso a Cadastro 
E acessar "Cadastros"
E acessar "Tipos de Ordem de Manutenção"
Quando clicar em "Adicionar"
E preencher <Descricao> 
E configurar <Ativo>
E configurar <Padrao>
E clicar "Salvar"
Então grava os dados  
E apresenta <MensagemDeRetorno>
 
Exemplos:
| Descricao                 | Ativo | Padrao | MensagemDeRetorno                   |
| Teste tipo manutenção aqs | Sim   | Sim    | Tipo "TIPO" cadastrado com sucesso  |
| Teste tipo manutenção aqs | NÃO   | Sim    | Tipo "TIPO" cadastrado com sucesso  |
| Teste tipo manutenção aqs | Sim   | Não    | Tipo "TIPO" cadastrado com sucesso  |
| Teste tipo manutenção aqs | -     | -      | Necessário configurar campo "Ativo" |
| -                         | -     | -      | Necessário preencher "Descrição"    |



@Cenario2
@Automatizar
@TiposOrdemManutencao
Cenario: Imprimir cadastro de Tipos de Ordem de Manutenção  
Dado esteja logado no Sisloc com Usuário com acesso a Cadastro 
E acessar "Cadastros"
E acessar "Tipos de Ordem de Manutenção"
E pesquisar cadastros 
Quando clicar "Imprimir"
Então imprime relatório do cadastro de Tipos de Ordem de Manutenção 



@Cenario3
@Automatizar
@TiposOrdemManutencao
Cenario: Filtrar Tipos de Ordem de Manutenção 
Dado esteja logado no Sisloc com Usuário com acesso a Cadastro 
E acessar "Cadastros"
E acessar "Tipos de Ordem de Manutenção"
Quando clicar "Pesquisa"
E preencher os campos
E clicar "Pesquisar"
Então apresenta cadastros filtrados 



@Cenario4
@Automatizar
@TiposOrdemManutencao
Esquema do Cenario: Excluir Tipo de Ordem de Manutenção 
Dado esteja logado no Sisloc com Usuário com acesso a Cadastro 
E acessar "Cadastros"
E acessar "tipos de Ordem de Manutenção"
Quando clicar "Excluir" no <TipoOrdemManutencao>
E clicar "Sim"
Então exclui cadastro 
E apresenta <MensagemDeRetorno>

Exemplos:
| TipoOrdemManutencao | MensagemDeRetorno                 |
| Teste aqs           | Tipo "TIPO" excluído com sucesso  |
| Corretiva           | Tipo "TIPO" não pode ser excluído |
