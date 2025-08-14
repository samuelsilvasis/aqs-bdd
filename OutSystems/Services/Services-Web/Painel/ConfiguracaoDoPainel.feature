#language: pt
#ConfiguracaoDePainel
#ServicesWeb


Funcionalidade: Configurar a exibição dos paineis de Locação e OMs 
  Como um usuário do Services Web
  Eu quero configurar a exibição dos paineis 
  Para melhorar a visualização das informações 
 

Dado esteja logado ao Services Web


@Cenario1
@Manual
@ConfiguracaoDePainel
Cenario: Configurações de visibilidade dos Paineis
E esteja logado como funcionário 
E estiver na <Aba>
Quando estiver na <Coluna> 
E configurar <Visibilidade>
E configurar <TextoMovel>
E  preencher <LarguraDeColuna> 
E preencher <OrdemColunas> 
E clicar em "Salvar Configurações (Painel Locação)"
Então grava os dados
E apresenta <MensagemDeSucesso>

Exemplos:
| Aba               | Coluna  | Visibilidade | TextoMovel | LarguraDeColuna | OrdemColunas | MensagemDeSucesso                                                    |
| Painel de Locação | Cidade  | Marcado      | Marcado    | 8               | 1            | Configurações de Painel "Painel de locação" concluído(a) com sucesso |
| Painel de OMs     | Cliente | Marcado      | Marcado    | 8               | 1            | Configurações de Painel "Painel de locação" concluído(a) com sucesso |



@Cenario2
@Manual
@ConfiguracaoDePainel
Cenario: Configurações gerais Painel de Locação
E esteja logado como funcionário 
E estiver na aba "Painel de Locação"
Quando selecionar "Configurações gerais"
E configurar <Darkmode>
E configurar <NomeColuna>
E selecionar <CorDoRegistroNaTolerancia>
E selecionar <CorRegistroComAtraso>
E configurar <TempoTolerancia> 
E selecionar "Velocidade"
E clicar em "Salvar Configurações (Painel Locação)"
Então grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Darkmode | NomeColuna | CorDoRegistroNaTolerancia | CorRegistroComAtraso | TempoTolerancia | MensagemDeSucesso                                                    |
| Marcado  | Marcado    | 235,235,11                | 250,5,5              | 00:05           | Configurações de Painel "Painel de locação" concluído(a) com sucesso |



@Cenario3
@Manual
@ConfiguracaoDePainel
Cenario: Configurações gerais Painel de OMs
E esteja logado como funcionário 
E estiver na aba "Painel de OMs"
Quando selecionar "Configurações gerais"
E configurar <Darkmode>
E configurar <NomeColuna>
E selecionar "Velocidade"
E clicar em "Salvar Configurações (Painel Locação)"
Então grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Darkmode | NomeColuna | MensagemDeSucesso                                                    |
| Marcado  | Marcado    | Configurações de Painel "Painel de locação" concluído(a) com sucesso |



@Cenario4
@Manual
@ConfiguracaoDePainel
Cenario: Configurações gerais Painel de OMs de acordo com o parâmetro empresa executora 
E esteja com parâmetro "Executar OM em outra empresa" habilitado no Sisloc
E esteja logado como funcionário 
E estiver na aba "Painel de Locação"
Quando selecionar "Configurações gerais"
E configurar <Darkmode>
E configurar <NomeColuna>
E selecionar <CorDoRegistroNaTolerancia>
E selecionar <CorRegistroComAtraso>
E configurar <TempoTolerancia> 
E selecionar "Velocidade"
E clicar em "Salvar Configurações (Painel Locação)"
Então grava os dados 
E apresenta <MensagemDeSucesso>

Exemplos:
| Darkmode | NomeColuna       | CorDoRegistroNaTolerancia | CorRegistroComAtraso | TempoTolerancia | MensagemDeSucesso                                                    |
| Marcado  | Empresa Executor | 235,235,11                | 250,5,5              | 00:05           | Configurações de Painel "Painel de locação" concluído(a) com sucesso |
