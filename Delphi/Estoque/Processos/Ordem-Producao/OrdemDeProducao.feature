#language: pt
#OrdemDeProducao
#Delphi


Funcionalidade: Cadastrar uma ordem de produção
  Como uma rotina para cadastrar ordem de produção
  Eu quero produzir produtos
  Para modificar, transformar e produzir produtos


@Cenario1
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Cadastrar ordem de produção com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "Adicionar"
Então apresenta a <MensagemDeRetorno>
 
Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario2
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Cadastrar ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Adicionar"
E selecionar aba "Dados"
E inserir <Produto>
E inserir <Fornecedor>
E clicar em "Salvar"
Então grava dados

Exemplos:
| Produto | Quantidade |
| Teste   | 1          |



@Cenario3
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Pesquisar ordem de produção no sistema
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E validar <Status>
Então apresenta cadastros

Exemplos:
| Status                |
| Em Levantamento       |
| Em Execução           |
| Enviado para Terceiro |
| Recebido de Terceiro  |
| Rateio Realizado      |
| Concluído             |



@Cenario4
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Alterar a modalidade da ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar "Modalidade"
E emite <MensagemDeRetorno>
E clicar em "Não"
Então retorna para a ordem de produção

Exemplos:
| OP  | MensagemDeRetorno                                     |
| 001 | Confirma a execução do processo "Alterar Modalidade"? |



@Cenario5
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Alterar a modalidade da ordem de produção para transformação
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar "Modalidade"
E emite <MensagemDeRetorno>
E clicar em "Sim"
E selecionar a <Modalidade>
Então altera a modalidade da OP

Exemplos:
| OP  | MensagemDeRetorno                                     | Modalidade   |
| 001 | Confirma a execução do processo "Alterar Modalidade"? | Tranformação |



@Cenario6
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Alterar a modalidade da ordem de produção para produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar "Modalidade"
E emite <MensagemDeRetorno>
E clicar em "Sim"
E selecionar a <Modalidade>
Então altera a modalidade da OP

Exemplos:
| OP  | MensagemDeRetorno                                     | Modalidade |
| 001 | Confirma a execução do processo "Alterar Modalidade"? | Produção   |




@Cenario7
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Alterar a modalidade da ordem de produção para modificação
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar "Modalidade"
E emite <MensagemDeRetorno>
E clicar em "Sim"
E selecionar a <Modalidade>
E selecionar o <Produto>
Então altera a modalidade da OP

Exemplos:
| OP  | MensagemDeRetorno                                     | Modalidade  | Produto       |
| 001 | Confirma a execução do processo "Alterar Modalidade"? | Modificação | Produto teste |



@Cenario8
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Alterar tipo de produção da ordem de produção para terceirizada
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP> da modalidade "Produção"
E selecionar aba "Dados"
E clicar <TipoDeProducao>
E emite <MensagemDeRetorno>
E selecionar a <Pessoa>
E clicar "Salvar"
Então altera o tipo de produção da OP

Exemplos:
| OP  | TipoDeProducao | Pessoa |
| 001 | Tercerizada    | 001    |



@Cenario9
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Inserir materiais na ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP> do tipo modificação
E selecionar aba "Materiais"
E clicar "+Adicionar"
E emite <Produto>
E clicar "Salvar"
Então salva materia na OP

Exemplos:
| OP  | Produto |
| 001 | 001     |



@Cenario10
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Inserir materiais na ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP> do tipo modificação
E selecionar aba "Mão de Obra/Serviços"
E clicar "Buscar Ficha Técnica"
Então insere materias cadastrado no produto

Exemplos:
| OP  |
| 001 |



@Cenario11
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Inserir Serviços na ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP> do tipo modificação
E selecionar aba "Mão de Obra/Serviços"
E clicar "+Adicionar"
E emite <Serviços>
E clicar "Salvar"
Então salva serviços na OP

Exemplos:
| OP  | Serviços |
| 001 | 001      |



@Cenario12
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Inserir serviços na ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP> do tipo modificação
E selecionar aba "Mão de Obra/Serviços"
E clicar "Buscar Ficha Técnica"
Então insere serviços cadastrado no produto

Exemplos:
| OP  |
| 001 |



@Cenario13
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Inserir serviços na ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP> do tipo modificação
E selecionar aba "Mão de obra/Serviços"
E clicar "Apontar horas"
E inserir <Tecnico>
E inserir <Cargo>
E inserir <Servico>
E inserir <DtApontamento>
E inserir <HrIni>
E inserir <HrFim>
E clicar em "Gravar"
E grava o apontamento
E clicar em "Ok"
Então insere o apontamento de horas na OP

Exemplos:
| OP  | Tecnico | Cargo | Servico | DtApontamento | HrIni | HrFim |
| 001 | 001     | 001   | 001     | 18/07/2024    | 08:00 | 17:00 |



@Cenario14
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Estornar apontamendo de horas na ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP> do tipo modificação
E selecionar aba "Mão de obra/Serviços"
E clicar "Estornar Apontamentos"
E emite <MensagemDeRetorno>
E clicar em "Não"
Então não estorna o apontamento de horas

Exemplos:
| OP  | MensagemDeRetorno                                      |
| 001 | Deseja estornar o registro selecionado do apontamento? |



@Cenario15
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Estornar apontamendo de horas na ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP> do tipo modificação
E selecionar aba "Mão de obra/Serviços"
E clicar "Estornar Apontamentos"
E emite <MensagemDeRetorno>
E clicar em "Sim"
Então estorna o apontamento de horas

Exemplos:
| OP  | MensagemDeRetorno                                      |
| 001 | Deseja estornar o registro selecionado do apontamento? |



@Cenario16
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Concluir levantamento ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar "Concluir levantamento"
E emite <MensagemDeRetorno>
E clicar em "Não"
Então não conclui o levantamento

Exemplos:
| OP  | MensagemDeRetorno                               |
| 001 | Tem certeza que deseja concluir o levantamento? |



@Cenario17
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Concluir levantamento ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar "Concluir levantamento"
E emite <MensagemDeRetorno>
E clicar em "Sim"
Então não conclui o levantamento

Exemplos:
| OP  | MensagemDeRetorno                               |
| 001 | Tem certeza que deseja concluir o levantamento? |



@Cenario18
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Requisitar material na ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar "Requisição de material"
E slecionar <Almoxarifado>
E clicar em "Sim"
Então conclui o levantamento

Exemplos:
| OP  | Almoxarifado |
| 001 | 1.10         |



@Cenario19
@Automatizar
@rdemDeProducao
Esquema do Cenario: Anotações da ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
E clicar em "Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar em "Anotações"
Quando clicar em "Adicionar"
E selecionar <Status>
E preencher campo <Assunto>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados

Exemplos:
| OP  | Status           | Asunto                 |
| 001 | Anotações        | Teste anotações        |
| 001 | Lembrete         | Teste lembrete         |
| 001 | Pendência aberta | Teste pendência aberta |



@Cenario20
@Automatizar
@rdemDeProducao
Esquema do Cenario: Anotações da ordem de produção sem informar campos obrigatório
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
E clicar em "Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar em "Anotações"
Quando clicar em "Adicionar"
E selecionar <Status>
E não preencher campo <Assunto>
E preencher campos disponíveis
E clicar em "Salvar"
Então grava dados
E apresenta a <MensagemDeRetorno>

Exemplos:
| OP  | Status   | Asunto | MensagemDeRetorno                   |
| 001 | Lembrete |        | Campo "Assunto" deve ser informado. |



@Cenario21
@Automatizar
@rdemDeProducao
Esquema do Cenario: Anexos nas anotações da ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
E clicar em "Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar em "Anotações"
E clicar em "Adicionar"
E preencher campos disponíveis
E clicar em "Salvar"
E grava dados
Quando clicar "Adicionar Anexo"
E selecionar o arquivo
Então grava anexo

Exemplos:
| OP  |
| 001 |



@Cenario22
@Automatizar
@rdemDeProducao
Esquema do Cenario: Remover anexos nas anotações da ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
E clicar em "Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar em "Anotações"
E selecionar anotação
Quando clicar "Remover Anexo"
E emite <MensagemDeRetorno>
E clicar em "Sim"
Então remove anexo

Exemplos:
| OP  | MensagemDeRetorno                         |
| 001 | Confirma a exclusão do anexo selecionado? |



@Cenario23
@Automatizar
@rdemDeProducao
Esquema do Cenario: Remover anexos nas anotações da ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
E clicar em "Pesquisar"
E clicar <OP>
E clicar em "Anotações"
E selecionar anotação
Quando clicar "Remover Anexo"
E emite <MensagemDeRetorno>
E clicar em "Não"
Então não remove anexo

Exemplos:
| ID  | MensagemDeRetorno                         |
| 001 | Confirma a exclusão do anexo selecionado? |



@Cenario24
@Automatizar
@rdemDeProducao
Esquema do Cenario: Marcador nas anotações da ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
E clicar em "Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar em "Anotações"
E selecionar anotação
Quando clicar "Marcador"
E associar o marcador
E clicar em "Aplicar alterações"
Então insere marcador

Exemplos:
| ID  |
| 001 |



@Cenario25
@Automatizar
@rdemDeProducao
Esquema do Cenario: Remover marcador nas anotações da ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
E clicar em "Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar em "Anotações"
E selecionar anotação
E clicar no marcador
Quando "Desassociar"
Então remove marcador

Exemplos:
| ID  |
| 001 |


@Cenario26
@Automatizar
@rdemDeProducao
Esquema do Cenario: Excluir anotações da ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
E clicar em "Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar em "Anotações"
Quando clicar em "Excluir"
E apresenta a <MensagemDeRetorno>
E clicar em "Sim"
Então exclui anotação

Exemplos:
| MensagemDeRetorno                                                        |
| Confirma a exclusão do registro "Anotações 3418-07/03/2024 07:50-Teste"? |



@Cenario27
@Automatizar
@rdemDeProducao
Esquema do Cenario: Anotações da ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
E clicar em "Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar em "Anotações"
Quando clicar em "Excluir"
E apresenta a <MensagemDeRetorno>
E clicar em "Não"
Então não exclui anotação

Exemplos:
| MensagemDeRetorno                                                        |
| Confirma a exclusão do registro "Anotações 3418-07/03/2024 07:50-Teste"? |



@Cenario28
@Automatizar
@rdemDeProducao
Esquema do Cenario: Marcador da ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
E clicar em "Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
Quando clicar "Marcador"
E associar o marcador
E clicar em "Aplicar alterações"
Então insere marcador

Exemplos:
| ID  |
| 001 |



@Cenario29
@Automatizar
@rdemDeProducao
Esquema do Cenario: Remover marcador da ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
E clicar em "Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar no marcador
Quando "Desassociar"
Então remove marcador

Exemplos:
| ID  |
| 001 |



@Cenario30
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Concluir ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar "Concluir Ordem de produção"
E emite <MensagemDeRetorno>
E clicar em "Não"
Então não conclui a ordem de produção

Exemplos:
| OP  | MensagemDeRetorno                 |
| 001 | Confirma a conclusão do processo? |



@Cenario31
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Concluir ordem de produção de equipamento não patrimõnioado.
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar "Concluir levantamento"
E emite <MensagemDeRetorno>
E clicar em "Sim"
Então conclui a ordem de produção

Exemplos:
| OP  | MensagemDeRetorno                 |
| 001 | Confirma a conclusão do processo? |



@Cenario32
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Concluir ordem de produção de equipamento patrimonioado
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E adicionar <Patrimonio>
E clicar "Concluir levantamento"
E emite <MensagemDeRetorno>
E clicar em "Sim"
Então conclui a ordem de produção

Exemplos:
| OP  | Patrimonio | MensagemDeRetorno                 |
| 001 | 001        | Confirma a conclusão do processo? |



@Cenario33
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Concluir ordem de produção de equipamento patrimonioado sem informar
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E adicionar <Patrimonio>
E clicar "Concluir levantamento"
E emite <MensagemDeRetorno1>
E clicar em "Sim"
Então emite <MensagemDeRetorno2>

Exemplos:
| OP  | Patrimonio | MensagemDeRetorno1                | MensagemDeRetorno2                                                                                                                   |
| 001 |            | Confirma a conclusão do processo? | Pelo motivo abaixo, esta operação não pôde ser executada: Quantidade de patrimônios deve ser igual a informada para produto destino. |



@Cenario34
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Estorno da concluir ordem de produção encerrada
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar "Estornar conclusão da ordem de manutenção"
E emite <MensagemDeRetorno>
E clicar em "Não"
Então não estorna a orde de produção

Exemplos:
| OP  | MensagemDeRetorno                            |
| 001 | Confirma o estorno da conclusão do processo? |



@Cenario35
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Estorno da concluir ordem de produção encerrada
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar "Estornar conclusão da ordem de manutenção"
E emite <MensagemDeRetorno>
E clicar em "Sim"
Então estorna a orde de produção

Exemplos:
| OP  | MensagemDeRetorno                            |
| 001 | Confirma o estorno da conclusão do processo? |



@Cenario36
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Mostrar custo ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar "Mostrar Custo Produção"
Então exibe cuto do produto

Exemplos:
| OP  |
| 001 |



@Cenario37
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Mostrar custo ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar "Mostrar Custo Produção"
Então exibe cuto do produto

Exemplos:
| OP  |
| 001 |



@Cenario38
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Emitir relátório ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar "Emitir relatório"
E selecionar relatório
E clicar "Ok"
Então exibe cuto do produto

Exemplos:
| OP  |
| 001 |



@Cenario39
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Abrir absorção serviço na ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar "Abrir Absorção Serviço"
E clicar "Absorver Serviço"
E preencher campos disponíveis
E clicar "Filtrar Compras"
E selecionar <Servico>
E clicar "Ok"
Então insere o serviço absorvido

Exemplos:
| OP  | Servico |
| 001 | Teste   |



@Cenario40
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Gerar Nf de industrialização de saída na ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E inserir <Pessoa>
E clicar "Gerar Nf Ind. Saída"
E emite <MensagemDeRetorno>
E clicar "Não"
Então não emite NF de industrialização

Exemplos:
| OP  | Pessoa    | MensagemDeRetorno                                                                          |
| 001 | AQS teste | Deseja emitir uma nota fiscal de saída com os itens informados na Requisição de Materiais? |



@Cenario41
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Gerar Nf de industrialização de saída na ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E inserir <Pessoa>
E clicar "Gerar Nf Ind. Saída"
E emite <MensagemDeRetorno>
E clicar "Sim"
Então emite NF de industrialização

Exemplos:
| OP  | Pessoa    | MensagemDeRetorno                                                                          |
| 001 | AQS teste | Deseja emitir uma nota fiscal de saída com os itens informados na Requisição de Materiais? |



@Cenario42
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Gerar Nf de industrialização de saída na ordem de produção sem materiais
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E inserir <Pessoa>
E clicar "Gerar Nf Ind. Saída"
E emite <MensagemDeRetorno1>
E clicar "Sim"
Então emite <MensagemDeRetorno2>

Exemplos:
| OP  | Pessoa    | MensagemDeRetorno1                                                                         | MensagemDeRetorno2                                                               |
| 001 | AQS teste | Deseja emitir uma nota fiscal de saída com os itens informados na Requisição de Materiais? | Não existe materiais para industrialização solicitados na requisição de material |



@Cenario43
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Gerar patrimônio na ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP> com modalidade "Produção"
E selecionar aba "Dados"
E clicar "Gerar patrimônios"
E inserir <Patrimonio>
E preencher campos disponíveis
E clicar "Ok"
Então cria patrimônio

Exemplos:
| OP  | Patrimonio |
| 001 | Pat teste  |



@Cenario44
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Estorno Gerar patrimônio na ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP> com modalidade "Produção"
E selecionar aba "Dados"
E clicar "Estronar patrimônios"
E emite <MensagemDeRetorno>
E clicar "Sim"
Então apaga o patrimônio criado

Exemplos:
| OP  | MensagemDeRetorno                              |
| 001 | Confirma o estorno da geração dos patrimônios? |



@Cenario45
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Editar patrimônio na ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP> com modalidade "Produção"
E selecionar aba "Dados"
E clicar "Editar patrimônios"
E inserir <Patrimonio>
E preencher campos disponíveis
E clicar "Ok"
Então cria patrimônio

Exemplos:
| OP  | Patrimonio |
| 001 | Pat teste  |



@Cenario46
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Concluir a ordem de produção
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E clicar "Concluir"
E emite <MensagemDeRetorno>
E clicar "Sim"
Então conclui a OP

Exemplos:
| OP  | MensagemDeRetorno                 |
| 001 | Confirma a conclusão do processo? |



@Cenario47
@Automatizar
@rdemDeProducao
Esquema do Cenario: Pesquisar ordem de produção no sistema
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E validar <Status>
Então apresenta cadastros

Exemplos:
| Status                 |
| Em Levantamento        |
| Em Execução            |
| Enviado para terceriro |
| Recebido de terceiro   |
| Rateio realizado       |
| Concluído              |



@Cenario48
@Automatizar
@rdemDeProducao
Esquema do Cenario: Imprimir informações de cadastro de pessoa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
E "Pesquisar" cadastro
Quando clicar em "Imprimir"
E selecionar <ModoDeImpressao>
E selecionar campo "MostrarColunas"
E selecionar <MarcarDesmarcarcolunas>
E clicar "Ok"
E exibe <MensagemDeRetorno>
Então exibe o resultado

Exemplos:
| MarcarDesmarcarcolunas | ModoDeImpressao   | MensagemDeRetorno                  |
| Marcar                 | Listagem Retrato  | Alguns campos não serão mostrados. |
| Desmarcar              | Listagem Paisagem | Alguns campos não serão mostrados. |
|                        | Ficha             |                                    |



@Cenario49
@Automatizar
@rdemDeProducao
Cenario: Pesquisar pessoa cadastrada no sistema com a pesquisa avançada
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
E clicar em "Selecionar campos"
E selecionar campos disponíveis
E clicar "Ok"
E exibe os campos selecionados na "Pesquisa avançada"
E preencher dados nos campos exibidos
Quando clicar em "Pesquisar"
Então apresenta cadastros relacionado ao filtro



@Cenario50
@Automatizar
@rdemDeProducao
Esquema do Cenario: Salvar filtro de pesquisa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
E selecionar pesquisa avançada
Quando clicar "Salvar"
E inserir <NomeDoFiltro>
E clicar em "Ok"
Então salva a pesquisa inserida

Exemplos:
| NomeDoFiltro | MensagemDeRetorno                    |
| Teste        | Confirma exclusão do filtro "Teste"? |



@Cenario51
@Automatizar
@rdemDeProducao
Esquema do Cenario: Carregar filtro de pesquisa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar "Carregar"
E clicar <NomeDoFiltro>
Então exibe resultado da pesquisa salva

Exemplos:
| NomeDoFiltro | MensagemDeRetorno                    |
| Teste        | Confirma exclusão do filtro "Teste"? |



@Cenario52
@Automatizar
@rdemDeProducao
Esquema do Cenario: Remover filtro de pesquisa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
E clicar em "Carregar"
E clicar <NomeDoFiltro>
Quando clicar "Remover"
E exibe <MensagemDeRetorno>
E clicar "Sim"
Então exclui pesquisa salva

Exemplos:
| NomeDoFiltro | MensagemDeRetorno                    |
| Teste        | Confirma exclusão do filtro "Teste"? |



@Cenario53
@Automatizar
@rdemDeProducao
Esquema do Cenario: Remover filtro de pesquisa
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
E clicar em "Carregar"
E clicar <NomeDoFiltro>
Quando clicar "Remover"
E exibe <MensagemDeRetorno>
E clicar "Não"
Então não exclui pesquisa salva

Exemplos:
| NomeDoFiltro | MensagemDeRetorno                    |
| Teste        | Confirma exclusão do filtro "Teste"? |



@Cenario54
@Automatizar
@OrdemDeProducaoEtapa
Esquema do Cenario: Editar ordem de produção com nível de acesso
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Estoque"
E acessar "Ordem de produção"
E clicar "Pesquisar"
E acessar ordem de produção
Quando "Editar" campos
Então apresenta a <MensagemDeRetorno>

Exemplos:
| MensagemDeRetorno                                      |
| Usuário não tem permissão para executar esta operação. |



@Cenario55
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Gerar Nf de industrialização de saída na ordem de produção com validação do parâmetro geral de NF-e emitido por terceiros (Nota fiscal > Parâmetros 4)
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E inserir <Pessoa>
E clicar "Gerar Nf Ind. Saída"
E valida parâmetro <ImportarXMLRetornoDeIndustrializacaoNaOPEValidar> em parâmetros geral, aba "Nota fiscal" e sub aba "Parâmetros 4"
E emite <MensagemDeRetorno>
E clicar "Não"
Então não emite NF de industrialização

Exemplos:
| OP  | Pessoa    | ImportarXMLRetornoDeIndustrializacaoNaOPEValidar | MensagemDeRetorno                                                                          |
| 001 | AQS teste | Validar quantidade de itens/NCM                  | Deseja emitir uma nota fiscal de saída com os itens informados na Requisição de Materiais? |



@Cenario56
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Gerar Nf de industrialização de saída na ordem de produção com validação do parâmetro geral de NF-e emitido por terceiros (Nota fiscal > Parâmetros 4)
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E inserir <Pessoa>
E clicar "Gerar Nf Ind. Saída"
E valida parâmetro <ImportarXMLRetornoDeIndustrializacaoNaOPEValidar> em parâmetros geral, aba "Nota fiscal" e sub aba "Parâmetros 4"
E emite <MensagemDeRetorno>
E clicar "Sim"
Então emite NF de industrialização

Exemplos:
| OP  | Pessoa    | ImportarXMLRetornoDeIndustrializacaoNaOPEValidar | MensagemDeRetorno                                                                          |
| 001 | AQS teste | Validar quantidade de itens/NCM                  | Deseja emitir uma nota fiscal de saída com os itens informados na Requisição de Materiais? |



@Cenario57
@Automatizar
@OrdemDeProducao
Esquema do Cenario: Gerar Nf de industrialização de saída na ordem de produção sem materiais com validação do parâmetro geral de NF-e emitido por terceiros (Nota fiscal > Parâmetros 4)
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Estoque"
E acessar "Ordem de produção"
Quando clicar em "+Pesquisar"
E clicar <OP>
E selecionar aba "Dados"
E inserir <Pessoa>
E clicar "Gerar Nf Ind. Saída"
E valida parâmetro <ImportarXMLRetornoDeIndustrializacaoNaOPEValidar> em parâmetros geral, aba "Nota fiscal" e sub aba "Parâmetros 4"
E emite <MensagemDeRetorno1>
E clicar "Sim"
Então emite <MensagemDeRetorno2>

Exemplos:
| OP  | Pessoa    | ImportarXMLRetornoDeIndustrializacaoNaOPEValidar | MensagemDeRetorno1                                                                         | MensagemDeRetorno2                                                               |
| 001 | AQS teste | Validar quantidade de itens/NCM                  | Deseja emitir uma nota fiscal de saída com os itens informados na Requisição de Materiais? | Não existe materiais para industrialização solicitados na requisição de material |