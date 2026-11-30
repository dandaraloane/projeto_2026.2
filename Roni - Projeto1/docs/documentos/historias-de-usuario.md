# Histórias de Usuário — Sistema de Lembretes para Estudantes

## HU01 – Visualizar aulas diárias

*Como* estudante,

*Quero* visualizar as aulas programadas para cada dia da semana,

*Para* organizar minha rotina diária de estudos.

*Prioridade:* Must Have.

### Critérios de aceitação

*Cenário 1 – Visualizar aulas de um dia*

Dado que o estudante está na tela principal,

Quando seleciona um dia da semana,

Então o sistema deverá exibir as aulas programadas para aquele dia, incluindo horários e salas.

*Cenário 2 – Dia sem aulas*

Dado que o estudante selecionou um dia sem aulas cadastradas,

Quando o sistema consultar as aulas daquele dia,

Então deverá exibir uma mensagem informando que não existem aulas programadas.

---

## HU02 – Cadastrar lembretes

*Como* estudante,

*Quero* cadastrar lembretes personalizados de atividades acadêmicas,

*Para* não esquecer tarefas e compromissos importantes.

*Prioridade:* Must Have.

### Critérios de aceitação

*Cenário 1 – Cadastro realizado*

Dado que o estudante está na tela de cadastro de lembretes,

Quando preenche as informações necessárias e salva,

Então o sistema deverá cadastrar o lembrete e exibi-lo na lista de atividades.

*Cenário 2 – Campo obrigatório não preenchido*

Dado que o estudante está preenchendo o cadastro de lembrete,

Quando deixa um campo obrigatório vazio e tenta salvar,

Então o sistema deverá informar que o preenchimento é necessário e não deverá concluir o cadastro.

---

## HU03 – Receber notificações

*Como* estudante,

*Quero* receber notificações sobre meus compromissos próximos,

*Para* ser lembrado das atividades e evitar perder prazos.

*Prioridade:* Should Have.

### Critérios de aceitação

- O estudante deve receber notificações dos compromissos cadastrados.

- O envio das notificações deverá respeitar as permissões definidas pelo estudante.

---

## HU04 – Registrar prazos acadêmicos

*Como* estudante,

*Quero* registrar prazos importantes, como provas, trabalhos e rematrícula,

*Para* organizar meu calendário acadêmico e não perder datas importantes.

*Prioridade:* Must Have.

### Critérios de aceitação

*Cenário 1 – Cadastro de prazo*

Dado que o estudante está na área de prazos acadêmicos,

Quando informa os dados de um prazo e confirma o cadastro,

Então o sistema deverá registrar o prazo e permitir sua visualização.

*Cenário 2 – Data inválida*

Dado que o estudante está cadastrando um prazo,

Quando informa uma data anterior à data atual,

Então o sistema deverá impedir o cadastro e informar que a data não é válida.

---

## HU05 – Buscar e filtrar lembretes

*Como* estudante,

*Quero* buscar e filtrar lembretes por data e tipo de compromisso,

*Para* encontrar mais facilmente uma atividade específica.

*Prioridade:* Could Have.

### Critérios de aceitação

- O estudante deverá conseguir buscar lembretes utilizando os filtros disponíveis.

- Os resultados deverão corresponder aos filtros selecionados.

---

## HU06 – Editar lembretes

*Como* estudante,

*Quero* editar lembretes que já foram cadastrados,

*Para* corrigir ou atualizar suas informações quando necessário.

*Prioridade:* Should Have.

### Critérios de aceitação

- O estudante deverá conseguir selecionar um lembrete existente para edição.

- Após salvar as alterações, o sistema deverá apresentar as informações atualizadas.

---

## HU07 – Excluir lembretes

*Como* estudante,

*Quero* excluir lembretes que não são mais necessários,

*Para* manter minha lista de atividades organizada.

*Prioridade:* Should Have.

### Critérios de aceitação

- O estudante deverá conseguir selecionar um lembrete para excluir.

- Após a exclusão, o lembrete não deverá aparecer na lista de lembretes ativos.

---

## HU08 – Marcar lembretes como concluídos

*Como* estudante,

*Quero* marcar lembretes como concluídos,

*Para* acompanhar as atividades que já realizei.

*Prioridade:* Could Have.

### Critérios de aceitação

- O estudante deverá conseguir marcar um lembrete como concluído.

- O sistema deverá indicar que a atividade foi realizada.

---

## Priorização – MoSCoW

| Prioridade | Histórias |

|---|---|

| Must Have | HU01, HU02 e HU04 |

| Should Have | HU03, HU06 e HU07 |

| Could Have | HU05 e HU08 |

