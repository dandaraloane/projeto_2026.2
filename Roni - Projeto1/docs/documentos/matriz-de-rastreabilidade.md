Matriz de Rastreabilidade

Sistema de Lembretes para Estudantes

1. Introdução

A matriz de rastreabilidade apresenta a relação entre os requisitos, as histórias de usuário e os critérios utilizados para verificar o funcionamento do sistema.

Ela permite acompanhar a origem dos requisitos, identificar as histórias relacionadas e verificar quais critérios deverão ser utilizados durante os testes.

2. Matriz de rastreabilidade dos requisitos funcionais

RF-01 – Visualização das aulas

Origem: SH-01 / Primeira entrega.
História relacionada: US-01.
Critérios de teste:
- Cenário 1: Visualização de aulas com sucesso.
- Cenário 2: Sem aulas programadas no dia.
Prioridade: Must Have.
Status: Especificado.

RF-02 – Cadastro de lembretes

Origem: SH-01 / Primeira entrega.
História relacionada: US-02.
Critérios de teste:
- Cenário 1: Cadastro de lembrete com dados válidos.
- Cenário 2: Tentativa sem preencher campo obrigatório.
Prioridade: Must Have.
Status: Especificado.

RF-03 – Notificação de compromissos

Origem: SH-01 / Primeira entrega.
História relacionada: US-03.
Critério de teste: Teste funcional de disparo de notificação push antes do prazo e verificação do consentimento opt-in.
Prioridade: Must Have.
Status: Especificado.

RF-04 – Prazos acadêmicos

Origem: SH-02 / Primeira entrega.
Histórias relacionadas: US-04 e US-05.
Critério de teste: Registro de prazo acadêmico crítico e exibição no calendário.
Prioridade: Must Have.
Status: Especificado.

RF-05 – Edição e exclusão de lembretes

Origem: SH-01 / Primeira entrega.
Histórias relacionadas: US-06 e US-07.
Critério de teste: Alteração dos dados do lembrete e remoção da lista.
Prioridade: Should Have.
Status: Especificado.

RF-06 – Marcação de lembretes como concluídos

Origem: SH-01 / Primeira entrega.
História relacionada: US-08.
Critério de teste: Atualização do status do lembrete para "Concluído".
Prioridade: Should Have.
Status: Especificado.

RF-07 – Filtro e busca de lembretes

Origem: SH-01.
História relacionada: US-05.
Critério de teste: Filtragem de lembretes por data e tipo de compromisso.
Prioridade: Could Have.
Status: Especificado.

RF-08 – Importação do calendário acadêmico

Origem: SH-02.
História relacionada: US-04.
Critério de teste: Importação automática de datas do calendário acadêmico.
Prioridade: Could Have.
Status: Especificado.

3. Matriz de rastreabilidade dos requisitos não funcionais

RNF-01 – Desempenho

Origem: SH-03.
História relacionada: US-01.
Critério de teste: Teste de desempenho e carga, verificando o tempo de resposta da API em até 3 segundos sob conexões 4G/Wi-Fi.
Prioridade: Should Have.
Status: Especificado.

RNF-02 – Usabilidade

Origem: SH-01.
História relacionada: US-02.
Critério de teste: Teste de usabilidade, verificando a conclusão do cadastro de lembrete em até 1 minuto.
Prioridade: Should Have.
Status: Especificado.

RNF-03 – Disponibilidade

Origem: SH-03.
Histórias relacionadas: US-01 a US-08.
Critério de teste: Monitoramento do uptime do servidor, considerando disponibilidade mínima de 99%.
Prioridade: Must Have.
Status: Especificado.

RNF-04 – Segurança e privacidade

Origem: SH-04.
História relacionada: US-03.
Critério de teste: Teste de segurança para validação da criptografia TLS 1.3 e do hash bcrypt.
Prioridade: Must Have.
Status: Especificado.

4. Matriz de rastreabilidade do requisito de domínio

RD-01 – Regulamento acadêmico

Origem: SH-02 / Primeira entrega.
História relacionada: US-04.
Critério de teste: Bloqueio de prazos criados fora do período letivo.
Prioridade: Must Have.
Status: Especificado.

5. Relação com o conflito entre stakeholders

Durante o levantamento dos requisitos, foi identificado um conflito entre o estudante (SH-01) e o responsável pela LGPD e segurança (SH-04).

O estudante deseja receber notificações sobre seus compromissos sem precisar passar por etapas extras. Por outro lado, o responsável pela LGPD e segurança exige consentimento prévio explícito para o envio de alertas, além da proteção dos dados armazenados.

Como proposta de negociação, ficou definido que o sistema deverá apresentar um termo de consentimento no primeiro acesso do estudante, solicitando autorização para o recebimento de notificações.

O estudante também poderá gerenciar e alterar suas permissões de privacidade a qualquer momento nas configurações da conta.

Requisitos afetados: RF-03, RNF-04 e RD-01.

História relacionada: US-03.

6. Relação com a modelagem

A atividade de modelagem do projeto apresenta os seguintes artefatos:

- Diagrama de casos de uso com os atores identificados.
- Descrição textual do caso de uso UC01 – Visualizar Aulas Diárias.
- Modelo de domínio (classes) com multiplicidades.
- Diagrama de sequência de um fluxo que envolve sistema externo.
- Diagrama de estados da entidade principal do domínio.

UC01 – Visualizar Aulas Diárias

Requisito relacionado: RF-01.
Ator: Estudante.
Objetivo: Permitir que o estudante visualize as aulas programadas para cada dia da semana.

Pré-condição: O estudante está na tela principal da aplicação.

Gatilho: O estudante seleciona um dia da semana.

Fluxo principal: O estudante abre a tela principal, seleciona o dia desejado e o sistema verifica e apresenta as aulas programadas para aquele dia, incluindo horários e salas.

Fluxo de exceção: Caso o dia selecionado não possua aulas programadas, o sistema exibe a mensagem "Não existem aulas programadas para este dia".

Pós-condição: As aulas do dia selecionado ficam disponíveis para consulta pelo estudante ou, caso não existam aulas, a ausência de programação é informada pelo sistema.

7. Relação com a implementação

A implementação deverá ser acompanhada conforme as funcionalidades forem desenvolvidas no código-fonte.

Os requisitos funcionais e não funcionais deverão ser utilizados como referência para verificar se as funcionalidades implementadas correspondem ao que foi especificado.

Os arquivos e componentes de código responsáveis por cada requisito deverão ser identificados pela equipe durante o desenvolvimento.

Status da implementação: A verificar no código-fonte.

8. Considerações finais

A matriz foi organizada para facilitar o acompanhamento dos requisitos durante o desenvolvimento do sistema.

Conforme as funcionalidades forem implementadas e testadas, os status poderão ser atualizados de acordo com os resultados obtidos.

Dessa forma, será possível acompanhar a relação entre os requisitos, as histórias de usuário, a modelagem e a implementação do projeto.
