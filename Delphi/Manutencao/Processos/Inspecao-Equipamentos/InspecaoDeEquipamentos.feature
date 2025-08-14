#language: pt
#InspecaoDeEquipamentos
#Delphi


Funcionalidade: Inspecionar equipamentos 
  Como um usuário do Sisloc
  Eu quero inspecionar os equipamentos 
  Para garantir a disponibilidade do equipamento


@Cenario1
@Automatizar
@InspecaoDeEquipamentos
Esquema do Cenario: Selecionar tipo da OM na inspeção de equipamentos  
Dado esteja logado no Sisloc com Usuário com acesso a manutenção
E selecionar <Empresa>
E acessar "Manutenção"
Quando acessar "Inspeção de Equipamentos"
E selecionar <Conclusao>
E selecionar <Tecnico>
E selecionar <TipoOM>
E clicar em "Processar"
Então grava dados
E abre tela para geração de OM

Exemplos:
| Empresa | Conclusao  | Tecnico | TipoOM    |
| Matriz  | Manutenção | Admin   | Corretiva |



@Cenario2
@Automatizar
@InspecaoDeEquipamentos
Esquema do Cenario: Selecionar tipo da OM na inspeção de equipamentos com Tipo de Ordem de Manutenção inativo 
Dado esteja logado no Sisloc com Usuário com acesso a manutenção
E selecionar <Empresa>
E acessar "Manutenção"
E esteja com <TipoOM> inativo 
E acessar "Inspeção de Equipamentos"
E selecionar <Conclusao>
E selecionar <Tecnico>
Quando clicar "Tipo OM"
Então não apresenta Tipo de Ordem de Manutenção

Exemplos:
| Empresa |  TipoOM    |Conclusao  | Tecnico |
| Matriz  |  Corretiva |Manutenção | Admin   |



@Cenario3
@Automatizar
@InspecaoDeEquipamentos
Esquema do Cenario: Selecionar avaria de equipamentos
Dado esteja logado no Sisloc com Usuário com acesso a manutenção
E selecionar <Empresa>
E acessar "Manutenção"
E acessar "Inspeção de Equipamentos"
E selecionar <Motivo>
E selecionar <Id>
Quando clicar "Avaria" 
Então apresenta a tela de "Avaria"

Exemplos:
| Empresa | Motivo             | Id  |
| Matriz  | Inspeção devolução | 001 |



@Cenario4
@Automatizar
@InspecaoDeEquipamentos
Esquema do Cenario: Selecionar avaria de equipamentos com devoluções diferente
Dado esteja logado no Sisloc com Usuário com acesso a manutenção
E selecionar <Empresa>
E acessar "Manutenção"
E acessar "Inspeção de Equipamentos"
E selecionar <Motivo>
E selecionar <Id>
Quando clicar "Avaria" 
Então emite <MensagemDeRetorno>

Exemplos:
| Empresa | Motivo             | Id  | MensagemDeRetorno                   |
| Matriz  | Inspeção devolução | 001 | Equipamentos de devolução diferente |
| Matriz  | Inspeção devolução | 002 | Equipamentos de devolução diferente |