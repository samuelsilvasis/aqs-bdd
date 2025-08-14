#language: pt
#FaturaDeLocacaoASeremGeradas
#Delphi


Funcionalidade: Filtra e faturar fichas de locação em massa
  Como filtrar fichas de locação específicas e faturar em massa
  Eu quero filtrar e faturar fichas de locação em massa com determinadas especificações
  Para gerenciar as fichas de locação em aberto


@Cenario1
@Automatizar
@FaturasAGerar
Cenario: Acessar faturas a gerar com nível de acesso à consulta
Dado acessar o sistema Sisloc com usuário AQS SA
E acessar "Locação"
Quando acessar "Faturas a gerar"
Então não exibe a rotina



@Cenario2
@Automatizar
@FaturasAGerar
Esquema do Cenario: Filtrar fichas de locação exibindo somente fichas sem movimentações
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Manutenção"
E acessar "Faturas a Gerar"
E escolher opção no campo <ExibirSomenteFichasSemMovimentacoes>
Quando clicar "Filtrar"
Então exibe <Fichas>

Exemplos:
| ExibirSomenteFichasSemMovimentacoes | Fichas                                                          |
| Marcado                             | Com remessa, mas sem devoluções, substituições ou serviço extra |
| Desmarcado                          | Todas as fichas de locação                                      |



@Cenario3
@Automatizar
@FaturasAGerar
Esquema do Cenario: Filtrar fichas de locação exibindo somente fichas sem movimentações com seleção de campos
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Manutenção"
E acessar "Faturas a Gerar"
E selecionar campos disponíveis
E clicar opções disponíveis
E escolher opção no campo <ExibirSomenteFichasSemMovimentacoes>
Quando clicar "Filtrar"
Então exibe <Fichas>

Exemplos:
| ExibirSomenteFichasSemMovimentacoes | Fichas                                                          |
| Marcado                             | Com remessa, mas sem devoluções, substituições ou serviço extra |
| Desmarcado                          | Todas as fichas de locação                                      |



@Cenario4
@Automatizar
@FaturasAGerar
Esquema do Cenario: Validação de filtros ao marcar o filtro Exibir Somente Fichas Sem Movimentações
Dado acessar o sistema Sisloc com usuário Administrador
E acessar "Manutenção"
E acessar "Faturas a Gerar"
E selecionar campos disponíveis
E clicar opções disponíveis
Quando escolher opção no campo <ExibirSomenteFichasSemMovimentacoes>
E validar <ListarTambemAsFichaDeLocacaoFaturaNaoGrada>
E validar <NaoListarRenovacoes>
E validar <FichasDeLocacooJaDevolvidasTotalmente>
E clicar "Filtrar"
Então exibe <Fichas>

Exemplos:
| ExibirSomenteFichasSemMovimentacoes | ListarTambemAsFichaDeLocacaoFaturaNaoGrada | NaoListarRenovacoes | FichasDeLocacooJaDevolvidasTotalmente | Fichas                                                          |
| Marcado                             | Desmarcado                                 | Desmarcado          | Não Listar                            | Com remessa, mas sem devoluções, substituições ou serviço extra |
| Desmarcado                          | Marcado                                    | Marcado             | Não acrescentar                       | Todas as fichas de locação                                      |