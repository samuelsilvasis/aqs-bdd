#language: pt
#ModeloNotaFiscal
#Delphi


Funcionalidade: Configurar modelo de nota fiscal 
  Como cadastrar o modelo de nota fiscal no sistema 
  Eu quero cadastrar nível de acesso no sistema
  Para emissão de nota fiscal


Dado que esteja logado no Sisloc 


@Cenario1
@Automatizar
@odeloNotaFiscal
Esquema do Cenario: Cadastrar modelo de nota fiscal no sistema
E esteja com usuário administrador
E selecionar "Opções"
E selecionar "Configurações"
E selecionar "Modelo nota fiscal"
Quando clicar "+"
E informar <Descricao>
E selecionar <Serie>
E preencher demais campos
E clicar "Salva"
Então grava os dados

Exemplos:
| Descricao       | Serie     |
| Modelo de teste | Teste AQS |



@Cenario2
@Automatizar
@odeloNotaFiscal
Esquema do Cenario: Cadastrar modelo de nota fiscal no sistema com endereço de retirada no DANFE
E esteja com usuário administrador
E selecionar "Opções"
E selecionar "Configurações"
E selecionar "Modelo nota fiscal"
Quando clicar "+"
E informar <Descricao>
E selecionar <Serie>
E preencher demais campos
E clicar "Salva"
E grava os dados
E acessar aba "2 - Configuração Visual"
E selecionar <EmitirDanfeEmPDF>
Então não exibe opção "Exibir endereço de retirada no DANFE"

Exemplos:
| Descricao       | Serie     | EmitirDanfeEmPDF |
| Modelo de teste | Teste AQS | Sim              |


@Cenario3
@Automatizar
@odeloNotaFiscal
Esquema do Cenario: Cadastrar modelo de nota fiscal no sistema com endereço de retirada no DANFE
E esteja com usuário administrador
E selecionar "Opções"
E selecionar "Configurações"
E selecionar "Modelo nota fiscal"
Quando clicar "+"
E informar <Descricao>
E selecionar <Serie>
E preencher demais campos
E clicar "Salva"
E grava os dados
E acessar aba "2 - Configuração Visual"
E selecionar <EmitirDanfeEmPDF>
E exibe opção <ExibirEnderecoDeRetiradaNoDANFE>
Então não exibe o endereço de retirada no DANFE

Exemplos:
| Descricao       | Serie     | EmitirDanfeEmPDF | ExibirEnderecoDeRetiradaNoDANFE |
| Modelo de teste | Teste AQS | Não              | Não                             |



@Cenario4
@Automatizar
@odeloNotaFiscal
Esquema do Cenario: Cadastrar modelo de nota fiscal no sistema com endereço de retirada no DANFE
E esteja com usuário administrador
E selecionar "Opções"
E selecionar "Configurações"
E selecionar "Modelo nota fiscal"
Quando clicar "+"
E informar <Descricao>
E selecionar <Serie>
E preencher demais campos
E clicar "Salva"
E grava os dados
E acessar aba "2 - Configuração Visual"
E selecionar <EmitirDanfeEmPDF>
E exibe opção <ExibirEnderecoDeRetiradaNoDANFE>
Então exibe o endereço de retirada no DANFE

Exemplos:
| Descricao       | Serie     | EmitirDanfeEmPDF | ExibirEnderecoDeRetiradaNoDANFE |
| Modelo de teste | Teste AQS | Não              | Sim                             |