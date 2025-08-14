#language: pt
#RemessaDevolucaoRapida
#Delphi


Funcionalidade: Efetuar remessa e/ou devolução de ficha de locação de forma mais rápida
  Como efetuar remessa ou devolução de ficha de locação rápida
  Eu quero efetuar remessa ou devolução de ficha de locação sem a necessidade de entrar na ficha de locação
  Para efetuar remessa ou devolução de ficha de locação


@Cenario1
@Automatizar
@RemessaDevolucaoRapida
Cenario: Cadastrar remessa e devolução rápida com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Locação"
Quando acessar "Remessa, Devolução rápida"
Então não apresenta a rotina



@Cenario2
@Automatizar
@RemessaDevolucaoRapida
Esquema do Cenario: Cadastrar remessa rápida
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Remessa, Devolução Rápida"
Quando clicar em <Operacao>
E preencher campo <Remessa>
E selecionar "Processar"
E apresenta <MensagemDeRetorno>
E clicar em "Sim"
Então grava movimentação de estoque

Exemplos:
| Operacao | Remessa  | MensagemDeRetorno                                                       |
| Remessa  | 03340-01 | AO confirar, será gerada a movimentação de estoque. Confirma a geração? |



@Cenario3
@Automatizar
@RemessaDevolucaoRapida
Esquema do Cenario: Cadastrar devolução rápida
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Remessa, Devolução Rápida"
Quando clicar em <Operacao>
E preencher campo <Patrimonio>
E clicar "Enter"
E clicar "Devolver/Gerar OM"
E apresenta <MensagemDeRetorno>
E clicar em "Sim"
Então grava movimentação de estoque
E clicar em "Não"

Exemplos:
| Operacao  | Patrimonio | MensagemDeRetorno                                                       |
| Devolução | 005        | AO confirar, será gerada a movimentação de estoque. Confirma a geração? |



@Cenario4
@Automatizar
@RemessaDevolucaoRapida
Esquema do Cenario: Cadastrar devolução rápida e enviar patrimônio para O.M.
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Remessa, Devolução Rápida"
Quando clicar em <Operacao>
E preencher campo <Patrimonio>
E clicar "Enter"
E clicar "Devolver/Gerar OM"
E apresenta <MensagemDeRetorno>
E clicar em "Sim"
Então grava movimentação de estoque
E clicar em "Sim"
E envia patrimônio para "Ordem de Manutenção"

Exemplos:
| Operacao  | Patrimonio | MensagemDeRetorno                                                       |
| Devolução | 005        | AO confirar, será gerada a movimentação de estoque. Confirma a geração? |



@Cenario5
@Automatizar
@RemessaDevolucaoRapida
Esquema do Cenario: Cadastrar remessa rápida e impressão de contratos
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Cadastros"
E acessar "Remessa, Devolução Rápida"
Quando clicar em <Operacao>
E preencher campo <Remessa>
E clicar "Impressão de contratos"
Então exibe contrato de locação

Exemplos:
| Operacao | Remessa  |
| Remessa  | 03340-01 |