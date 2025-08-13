#language: pt
#PermissoesdeAcesso
#Delphi

Funcionalidade: Permissão de acesso
  Como permitir o acesso ao sistema
  Eu quero permitir acesso ao sistema
  Para acessar o sistema Sisloc com diferentes níveis de acesso


@Cenario1
@Automatizar
@Administrador
Esquema do Cenário: Permissão de acesso ao sistema Sisloc com o nível de Administrador
Dado usuário com <Nivel> de acesso
E inserir <Usuario>
E inserir <Senha>
Quando clicar em "Ok"
Então valida usuário
E acessa o sistema com as rotinas contratadas

Exemplos:
| Nivel         | Usuário | Senha  |
| Administrador | AQS     | 123456 |



@Cenario2
@Automatizar
@Administrador
Esquema do Cenário: Permissão de acesso ao sistema Sisloc com o nível de Administrador e dados inválidos
Dado usuário com <Nivel> de acesso
E inserir <Usuario>
E inserir <Senha>
Quando clicar em "Ok"
Então não valida usuário
E apresenta <MensagemDeRetorno>

Exemplos:
| Nivel         | Usuário | Senha  | MensagemDeRetorno                                   |
| Administrador | AQS     | 654321 | Erro validando usuário. Senha não confere.          |
| Administrador | AQS     |        | Erro validando usuário. Senha não confere.          |
| Administrador | AQS1    | 123456 | Erro validando usuário. Usuário deve ser informado. |



@Cenario3
@Automatizar
@Usuário
Esquema do Cenário: Permissão de acesso ao sistema Sisloc com usuário com limite no nível de acesso
Dado usuário com <Nivel> de acesso
E inserir <Usuario>
E inserir <Senha>
Quando clicar em "Ok"
Então valida usuário
E apresenta <MensagemDeSucesso>
E acessa o sistema com as rotinas de acordo com o nível de acesso

Exemplos:
| Nivel    | Usuário     | Senha  |
| Limitado | Omar Júnior | 123456 |




@Cenario4
@Automatizar
@Usuário
Esquema do Cenário: Permissão de acesso ao sistema Sisloc com usuário com limite no nível de acesso e dados inválidos
Dado usuário com <Nivel> de acesso
E inserir <Usuario>
E inserir <Senha>
Quando clicar em "Ok"
Então valida usuário
E apresenta <MensagemDeRetorno>
E acessa o sistema com as rotinas de acordo com o nível de acesso

Exemplos:
| Nivel    | Usuário     | Senha  | MensagemDeRetorno                                   |
| Limitado | Omar Júnior | 654321 | Erro validando usuário. Senha não confere.          |
| Limitado | Omar Júnior |        | Erro validando usuário. Senha não confere.          |
| Limitado | NULL        | 123456 | Erro validando usuário. Usuário deve ser informado. |



@Cenario5
@Automatizar
@Perfil
Esquema do Cenário: Permissão de acesso ao sistema Sisloc com o usuário Perfil
Dado usuário "Perfil"
E inserir <Usuario>
E inserir <Senha>
Quando clicar em "Ok"
Então valida usuário
E acessa todas as rotinas do sistema
E apresenta <MensagemDeSucesso>

Exemplos:
| Usuário | Senha  | MensagemDeSucesso                                   |
| NULL    | XXXXXX |                                                     |
| NULL    | XXXXX1 | Erro validando usuário. Usuário deve ser informado. |



@Cenario6
@Automatizar
@Perfil
Esquema do Cenário: Permissão de acesso ao sistema com o usuário Perfil e dados inválidos
Dado usuário "Perfil"
E inserir <Usuario>
E inserir <Senha>
Quando clicar em "Ok"
Então valida usuário
E acessa todas as rotinas do sistema
E apresenta <MensagemDeRetorno>

Exemplos:
| Usuário | Senha  | MensagemDeRetorno                                   |
| NULL    | XXXXX1 | Erro validando usuário. Usuário deve ser informado. |