#language: pt
#ProcessamentoDeNFEmLote
#Delphi


Funcionalidade: Processar nota fiscal em lote
  Como processar nota fiscal em lote
  Eu quero processar várias notas fiscal em lote
  Para não ser necessário processar nota por nota


@Cenario1
@Automatizar
@ProcessamentoDeNFEmLote
Cenario: Processar NF em lote com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Nota fiscal"
Quando acessar "Processamento de NF em lote"
Então não apresenta a rotina
 


@Cenario2
@Automatizar
@ProcessamentoDeNFEmLote
Esquema do Cenario: Processar NF em lote
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Nota fiscal"
Quando acessar "Processamento de NF em lote"
E clicar "Pesquisar"
E selecionar <ND>
E clicar em "OK"
Então Processa NF

Exemplos:
| ND      |
| Locação |



@Cenario3
@Automatizar
@ProcessamentoDeNFEmLote
Esquema do Cenario: Processar NF em lote com validação de numeração do nosso número ao gerar boleto bancário
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Nota fiscal"
Quando acessar "Processamento de NF em lote"
E clicar "Pesquisar"
E selecionar <ND>
E clicar em "OK"
E valida "NBOleto"
Então emite <MensagemDeRetorno>

Exemplos:
| ND      | MensagemDeRetorno       |
| Locação | Número boleto duplicado |



@Cenario4
@Automatizar
@ProcessamentoDeNFEmLote
Esquema do Cenario: Processar NF em lote com validação de combinação de CFOP diferente
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Nota fiscal"
Quando acessar "Processamento de NF em lote"
E clicar "Pesquisar"
E selecionar <ND>
E clicar em "OK"
E valida "CFOP"
Então emite <RelatorioDeRetorno>

Exemplos:
| ND      |RelatorioDeRetorno|
| Locação |Existem naturezas de operação diferentes nesta nota fiscal. Para emiti-la, é necessário cadastrar o texto que será usado para esta combinação de naturezas de operações.|