#language: pt
#FichaDeLocacao
#Delphi


Funcionalidade: Gerenciar subistituição rápidas
  Como um usuário do Sisloc 
  Eu quero gerenciar as subistituições rápidas 
  Para realizar processos de locação dos equipamentos 


Dado que esteja logado no Sisloc com usuário com acesso a funções de locação


@Cenario01
@Manual
@PedidoDeVenda
Esquema do Cenario: Inserir vários contatos na programção de entrega na subistituição rápida
E selecionar "Locação"
E selecionar "Substituição Rápida de Equipamentos"
E selecionar <Cliente>
E selecionar <Ficha>
E preencher os dados 
E clicar "Avançar"
E preencher os dados
E clicar "Avançar"
Quando clicar "Programar entrega de equipamento"
E preencher os dados 
E preencher <Contato>
E preencher <CelularWhatsApp>
E clicar "OK"
Então grava os dados 
E grava Contato 

Exemplos:
| Cliente            | Ficha  | Contato       | CelularWhatsApp |
| 5596 - aqs conta 6 | 100416 | (36)3535-4142 | (31)98080-6060  |



@Cenario02
@Manual
@OrdemDeManutencao
Esquema do Cenario: Mais de 10 contatos cadastrados na ficha de locação na entrega rapida de equipamento
E selecionar "Locação"
E selecionar "Substituição Rápida de Equipamentos"
E selecionar <Cliente>
E selecionar <Ficha>
E preencher os dados 
E clicar "Avançar"
E preencher os dados
E clicar "Avançar"
E tenha mais que 10 contatos na ficha de locação 
Quando clicar "Programar Entrega de equipamento"
E preencher os dados 
E inserir mais de 10 contatos 
Então apresenta <MensagemDeRetorno>

Exemplos:
| Cliente            | Ficha  | MensagemDeRetorno                      |
| 5596 - aqs conta 6 | 100416 | Apenas 10 contatos podem ser inseridos |



@Cenario03
@Manual
@PedidoDeVenda
Esquema do Cenario: Inserir vários contatos na programção de retirada na subistituição rápida
E selecionar "Locação"
E selecionar "Substituição Rápida de Equipamentos"
E selecionar <Cliente>
E selecionar <Ficha>
E preencher os dados 
E clicar "Avançar"
E preencher os dados
E clicar "Avançar"
Quando clicar "Programação retirada de equipamento"
E preencher os dados 
E preencher <Contato>
E preencher <CelularWhatsApp>
E clicar "OK"
Então grava os dados 
E grava Contato 

Exemplos:
| Cliente            | Ficha  | Contato       | CelularWhatsApp |
| 5596 - aqs conta 6 | 100416 | (36)3535-4142 | (31)98080-6060  |



@Cenario04
@Manual
@OrdemDeManutencao
Esquema do Cenario: Mais de 10 contatos cadastrados na ficha de locação na retirada rapida 
E selecionar "Locação"
E selecionar "Substituição Rápida de Equipamentos"
E selecionar <Cliente>
E selecionar <Ficha>
E preencher os dados 
E clicar "Avançar"
E preencher os dados
E clicar "Avançar"
E tenha mais que 10 contatos na ficha de locação 
Quando clicar "Programação retirada de equipamento"
E preencher os dados 
E inserir mais de 10 contatos 
Então apresenta <MensagemDeRetorno>

Exemplos:
| Cliente            | Ficha  | MensagemDeRetorno                      |
| 5596 - aqs conta 6 | 100416 | Apenas 10 contatos podem ser inseridos |



