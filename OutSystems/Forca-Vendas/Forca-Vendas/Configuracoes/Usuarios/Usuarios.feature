#language: pt
#Usuarios
#ServicesWeb


Funcionalidade: Gerenciar cadastro de usuários 
  Como um usuário do Força de Vendas
  Eu quero alterar os dados de usuário 
  Para controlar o acesso dos usuários ao Força de Vendas 


Dado Esteja logado no Força de Vendas 


@Cenario1
@Manual
@Usuarios
Cenario: Pesquisar usuário 
E selecionar "Configurações"
E selecionar "Usuários"
Quando clicar "Pesquisar"
E preenhcer os dados 
E clicar "Lupa - Pesquisar"
Entao exibe dados  



@Cenario2
@Manual
@Usuarios
Cenario: Atualizar listagem 
E selecionar "Configurações"
E selecionar "Usuários"
Quando clicar "Atualizar"
Entao atualiza listagem 



@Cenario3
@Manual
@Usuarios
Esquema do Cenario: Mostrar Ativos/inativos  
E selecionar "Configurações"
E selecionar "Usuários"
Quando clicar <StatusUsuario>
Entao exibe usuários

Exemplos: 
| StatusUsuario |
| Ativo         |
| Inativo       |


@Cenario4
@Manual
@Usuarios
Esquema do Cenario: Sincronizar com Sisloc 
E selecionar "Configurações"
E selecionar "Usuários"
Quando clicar "Atualizar/Sincronizar com Sisloc"
E preencher "ID"
E confirmar "OK"
Entao sincroniza com Sisloc 
E retorna <MensagemRetorno>

Exemplos:
| MensagemDeRetorno                                                                                                        |
| Usuário ID 3 foi atualizada/sincronizada com sucesso! Ultima atualização desse registro no sisloc: 08/11/2023 18:08:16 |
                                                                                                                              


@Cenario5
@Manual
@Usuarios
Esquema do Cenario: Acesso Mobile 
E selecionar "Configurações"
E selecionar "Usuários"
E selecionar "Acesso Mobile"
Quando clicar <Acesso>
Entao grava os dados no <Usuario> 
E retorna <MensagemDeRetorno>

Exemplos:
| Acesso   | Usuario | MensagemAcesso                                   |
| Liberado | AQS     | Licença do usuário AQS foi alterada com sucesso! |



@Cenario6
@Manual
@Usuarios
Cenario: Inserir foto usuário   
E selecionar "Configurações"
E selecionar "Usuários"
Quando clicar "Ações"
E clicar "Editar Foto"
E clicar "Carregar Imagem"
E selecionar imagem 
Entao grava foto do usuário  



@Cenario7
@Automatizar
@Usuarios
Cenario: Remover foto usuário   
E selecionar "Configurações"
E selecionar "Usuários"
Quando clicar "Ações"
E clicar "Editar Foto"
E clicar "Remover Imagem"
E clicar "Sim"
Entao remove foto do usuário  



@Cenario8
@Manual
@ServicesUsuarios
Esquema do Cenario: Editar informações do usuário 
E selecionar "Configurações"
E selecionar "Usuários"
Quando clicar "Ações"
E clicar "Editar Informações"
E inserir <Nome>
E inserir <Apelido>
E inserir <Celular>
E inserir <Email>
E inserir <TimeZone>
E inserir <TokenAutentique>
E gerar <APIKey>
E configurar <Cor>
E configurar <Administrador>
E clicar "Salvar"
Entao grava os dados 
E retorna <MensagemDeRetorno>

Exemplos:
| Nome         | Apelido | Celular    | Email                      | TimeZone             | TokenAutentique | APIKey                               | Cor  | Administrador | MensagemDeRetorno        |
| Samuel Silva | Samuel  | 99999-9999 | samuel.silva@sisloc.com.br | (UTC-03:00) Brasília |                 | 8f067b30-a22d-4548-8e8a-a00c5041b629 | Azul | Marcado       | Edição salva com sucesso |



@Cenario9
@Manual
@ServicesUsuarios
Esquema do Cenario: Configurar acesso a empresa 
E selecionar "Configurações"
E selecionar "Usuários"
Quando clicar "Ações"
E clicar "Acesso Empresa"
E configurar <Padrao>
E configurar <PermitirAcesso>
E clicar "Salvar"
Entao grava os dados 
E retorna <MensagemDeRetorno>

Exemplos:
| Padrao     | PermitirAcesso                                                            | MensagemDeRetorno              |
| BHLOCADORA | BHLOCADORA,  IPATINGA, LOC MG, MATRIZ BH, RECIFE, RIO, SALGUEIRO, VITÓRIA | Configuração salva com sucesso |
| IPATINGA   | BHLOCADORA,  IPATINGA, LOC MG                                             | Configuração salva com sucesso |



@Cenario10
@Manual
@ServicesUsuarios
Esquema do Cenario: Configurar permissões do usuário  
E selecionar "Configurações"
E selecionar "Usuários"
Quando clicar "Ações"
E clicar "Permissões"
E selecionar <Permissao> 
E clicar "Salvar"
Entao grava os dados 
E retorna <MensagemDeRetorno>

Exemplos:
| Permissao               | MensagemDeRetorno              |
| AdminPortalRole         | Configuração salva com sucesso |
| Assitente_ForcaDeVendas | Configuração salva com sucesso |
| Gerente_ForcaDeVendas   | Configuração salva com sucesso |
| GerenteRota             | Configuração salva com sucesso |
| GestaoAvistaUser        | Configuração salva com sucesso |
| ServicesUser            | Configuração salva com sucesso |
| VendedorForcaDeVendas   | Configuração salva com sucesso |



@Cenario11
@Manual
@ServicesUsuarios
Esquema do Cenario: Remover permissões do usuário  
E selecionar "Configurações"
E selecionar "Usuários"
Quando clicar "Ações"
E clicar "Permissões"
E selecionar <Permissao> 
E clicar "Remover"
E clicar "Salvar"
Entao grava os dados 
E retorna <MensagemDeRetorno>

Exemplos:
| Permissao               | MensagemDeRetorno              |
| AdminPortalRole         | Configuração salva com sucesso |
| Assitente_ForcaDeVendas | Configuração salva com sucesso |
| Gerente_ForcaDeVendas   | Configuração salva com sucesso |
| GerenteRota             | Configuração salva com sucesso |
| GestaoAvistaUser        | Configuração salva com sucesso |
| ServicesUser            | Configuração salva com sucesso |
| VendedorForcaDeVendas   | Configuração salva com sucesso |



@Cenario12
@Manual
@Usuarios
Esquema do Cenario: Configurar idioma 
E selecionar "Configurações"
E selecionar "Usuários"
Quando clicar "Ações"
E clicar "Editar Informações"
E clicar "Idioma"
E selecionar <Idioma> 
E clicar "Salvar"
Entao traduz o sistema 
E retorna <MensagemDeRetorno>

Exemplos:
| Idioma     | MensagemDeRetorno          |
| English GB | Usuário salvo com sucesso! |



@Cenario13
@Manual
@ServicesUsuarios
Esquema do Cenario: Transferir responsável
E selecionar "Configurações"
E selecionar "Usuários"
Quando clicar "Ações"
E clicar "Transferir responsável"
E clicar na aba "Responsável"
E selecionar <ResponsavelDestino>
E selecionar <Processo>
E clicar "Transferir Responsável"
E clicar "Sim"
Entao grava os dados 
E retorna <MensagemDeRetorno>

Exemplos:
| ResponsavelDestino | Processo | MensagemDeRetorno                                                                                               |
| AQS                | aqs 10   | O processo de transferência dos itens foi selecionados iniciada. Assim que for concluído, você será notificado. |



@Cenario14
@Manual
@ServicesUsuarios
Esquema do Cenario: Visualizar transferência de responsável em andamento
E selecionar "Configurações"
E selecionar "Usuários"
E selecionar <Usuario>
E selecionar "Transferir Responsável/Vendedor"
E esteja na aba "Transferir Responsável"
E esteja com transferência em andamento 
Quando clicar na <transferencia>
Entao exibe tarefa de transferência 

Exemplos:
| Usuario | transferencia |
| Admin   | 1             |



@Cenario15
@Manual
@ServicesUsuarios
Esquema do Cenario: Transferir Vendedor
E selecionar "Configurações"
E selecionar "Usuários"
Quando clicar "Ações"
E clicar "Transferir responsável"
E clicar na aba "Responsável"
E selecionar <VendedorDestino>
E selecionar <Processo>
E clicar "Transferir Responsável"
E clicar "Sim"
Entao grava os dados 
E retorna <MensagemDeRetorno>

Exemplos:
| VendedorDestino | Processo | MensagemDeRetorno                                                                                               |
| AQS             | aqs 10   | O processo de transferência dos itens foi selecionados iniciada. Assim que for concluído, você será notificado. |



@Cenario16
@Manual
@ServicesUsuarios
Esquema do Cenario: Visualizar transferência de responsável em andamento
E selecionar "Configurações"
E selecionar "Usuários"
E selecionar <Usuario>
E selecionar "Transferir Responsável/Vendedor"
E esteja na aba "Transferir Responsável"
E esteja com transferência em andamento 
Quando clicar na <transferencia>
Entao exibe tarefa de transferência 

Exemplos:
| Usuario | transferencia |
| Admin   | 1             |
