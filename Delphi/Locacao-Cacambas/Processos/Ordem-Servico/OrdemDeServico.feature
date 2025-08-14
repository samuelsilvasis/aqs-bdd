#language: pt
#OrdemDeServico
#Delphi


Funcionalidade: Cadastrar ordem de serviço de caçamba
  Como cadastrar uma ordem de serviço de caçamba no sistema
  Eu quero gerenciar locação de caçambas
  Para utilizar nos processo e rotinas de caçamba no sistema.


@Cenario1
@Automatizar
@OrdemDeServico
Esquema do Cenario: Cadastrar um entrega de caçamba sem acesso ao nível de acesso
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Locação de caçambas"
E acessar "Ordem de Serviço"
Quando clicar em "Entregar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@OrdemDeServico
Esquema do Cenario: Cadastrar um entrega de caçamba
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação de caçambas"
E acessar "Ordem de Serviço"
Quando clicar em "Entregar"
E inserir <Nome>
E inserir <Obra>
E inserir <Atendente>
E inserir <Produto>
E inserir <Negociacao>
E inserir <Motivo>
E inserir <PrevEntrDt>
E inserir <PrevEntrHr> 
E clicar "Ok"
Então gera "Ordem de serviço"

Exemplos:
| Nome | Obra  | Atendente | Produto | Negociacao | Motivo             | PrevEntrDt | PrevEntrHr |
| 16   | 59425 | 7         | 1714    | 100        | Locação de caçamba | 26/03/2024 | 10:00      |



@Cenario3
@Automatizar
@OrdemDeServico
Esquema do Cenario: Efetuar troca de caçamba
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação de caçambas"
E acessar "Ordem de Serviço"
Quando clicar em "Pesquisar"
E selecionar <NProposta>
E clicar "Troca"
E inserir <Atendente>
E inserir <Produto>
E inserir <Negociacao>
E inserir <Motivo>
E inserir <PrevEntrDt>
E inserir <PrevEntrHr> 
E clicar "Ok"
Então gera "Ordem de serviço"

Exemplos:
| NProposta | Obra  | Atendente | Produto | Negociacao | Motivo             | PrevEntrDt | PrevEntrHr |
| 1025      | 59425 | 7         | 1714    | 100        | Locação de caçamba | 26/03/2024 | 10:00      |



@Cenario4
@Automatizar
@OrdemDeServico
Esquema do Cenario: Efetuar troca de caçamba sem a OS permitir troca
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação de caçambas"
E acessar "Ordem de Serviço"
Quando clicar em "Pesquisar"
E selecionar <NProposta>
Então emite <MensagemDeRetorno>

Exemplos:
| NProposta | MensagemDeRetorno                                                                                                              |
| 1026      | Apenas equipamentos no status "Entrega em andamento, Entrega Efetuada, Troca em andamento, Troca Efetuada" podem ser trocados. |



@Cenario5
@Automatizar
@OrdemDeServico
Esquema do Cenario: Efetuar troca rápida de caçamba
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação de caçambas"
E acessar "Ordem de Serviço"
Quando clicar em "Pesquisar"
E selecionar <NProposta>
E clicar "Troca rápida"
E inserir <PrevEntrDt>
E inserir <PrevEntrHr> 
E clicar "Ok"
Então gera "Ordem de serviço"

Exemplos:
| NProposta | PrevEntrDt | PrevEntrHr |
| 1025      | 26/03/2024 | 10:00      |



@Cenario6
@Automatizar
@OrdemDeServico
Esquema do Cenario: Efetuar troca de caçamba e e validação do parâmetro "Gerar Novo Numero De Contrato Na OS De Troca"
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação de caçambas"
E acessar "Ordem de Serviço"
Quando clicar em "Pesquisar"
E selecionar <NProposta>
E clicar "Troca"
E inserir <Atendente>
E inserir <Produto>
E inserir <Negociacao>
E inserir <Motivo>
E inserir <PrevEntrDt>
E inserir <PrevEntrHr> 
E clicar "Ok"
E valida "Gerar Novo Numero De Contrato Na OS De Troca" marcado
Então gera "Ordem de serviço"
E altera numeração da ordem de serviço

Exemplos:
| NProposta | Obra  | Atendente | Produto | Negociacao | Motivo             | PrevEntrDt | PrevEntrHr |
| 1025      | 59425 | 7         | 1714    | 100        | Locação de caçamba | 26/03/2024 | 10:00      |



@Cenario7
@Automatizar
@OrdemDeServico
Esquema do Cenario: Efetuar troca de caçamba e validação do parâmetro "Gerar Novo Numero De Contrato Na OS De Troca"
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação de caçambas"
E acessar "Ordem de Serviço"
Quando clicar em "Pesquisar"
E selecionar <NProposta>
E clicar "Troca"
E inserir <Atendente>
E inserir <Produto>
E inserir <Negociacao>
E inserir <Motivo>
E inserir <PrevEntrDt>
E inserir <PrevEntrHr> 
E clicar "Ok"
E valida "Gerar Novo Numero De Contrato Na OS De Troca" desmarcado
Então gera "Ordem de serviço"
E mantém a mesma numeração da OS e insere prefixo

Exemplos:
| NProposta | Obra  | Atendente | Produto | Negociacao | Motivo             | PrevEntrDt | PrevEntrHr |
| 1025      | 59425 | 7         | 1714    | 100        | Locação de caçamba | 26/03/2024 | 10:00      |



@Cenario8
@Automatizar
@OrdemDeServico
Esquema do Cenario: Efetuar troca rápida de caçamba e validação do parâmetro "Gerar Novo Numero De Contrato Na OS De Troca"
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação de caçambas"
E acessar "Ordem de Serviço"
Quando clicar em "Pesquisar"
E selecionar <NProposta>
E clicar "Troca rápida"
E inserir <PrevEntrDt>
E inserir <PrevEntrHr> 
E clicar "Ok"
E valida "Gerar Novo Numero De Contrato Na OS De Troca" marcado
Então gera "Ordem de serviço"
E altera numeração da ordem de serviço

Exemplos:
| NProposta | PrevEntrDt | PrevEntrHr |
| 1025      | 26/03/2024 | 10:00      |



@Cenario9
@Automatizar
@OrdemDeServico
Esquema do Cenario: Efetuar troca rápida de caçamba e validação do parâmetro "Gerar Novo Numero De Contrato Na OS De Troca"
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Locação de caçambas"
E acessar "Ordem de Serviço"
Quando clicar em "Pesquisar"
E selecionar <NProposta>
E clicar "Troca rápida"
E inserir <PrevEntrDt>
E inserir <PrevEntrHr> 
E clicar "Ok"
E valida "Gerar Novo Numero De Contrato Na OS De Troca" desmarcado
Então gera "Ordem de serviço"
E mantém a mesma numeração da OS e insere prefixo

Exemplos:
| NProposta | PrevEntrDt | PrevEntrHr |
| 1025      | 26/03/2024 | 10:00      |