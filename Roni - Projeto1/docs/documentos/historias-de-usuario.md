Histórias de Usuário

Sistema de Lembretes para Estudantes

1. Introdução

Este documento apresenta as histórias de usuário desenvolvidas para o Sistema de Lembretes para Estudantes.

As histórias representam as necessidades dos estudantes em relação à organização de suas atividades acadêmicas e foram elaboradas durante as primeiras entregas do projeto.

2. Histórias de usuário – Primeira entrega

HU01 – Visualizar Aulas Diárias

Como estudante, quero visualizar as aulas programadas para cada dia da semana, para organizar a minha rotina de estudos.

Avaliação INVEST: Pequena, independente, testável e valiosa.

HU02 – Cadastrar Lembrete Acadêmico

Como estudante, quero cadastrar um lembrete de atividade acadêmica, para não me esquecer de tarefas importantes.

Avaliação INVEST: Simples e focada em valor imediato.

HU03 – Receber Notificações de Compromissos

Como estudante, quero receber notificações automáticas sobre os meus compromissos, para ser alertado a tempo.

Avaliação INVEST: Depende do cadastro (HU02), mas é testável isoladamente simulando um compromisso existente.

HU04 – Cadastrar Prazos Importantes (Rematrícula/Provas)

Como estudante, quero registrar prazos críticos, como rematrícula, exames e entrega de trabalhos, para gerir melhor o meu calendário escolar.

Avaliação INVEST: Independente e de alto valor prático.

HU05 – Visualizar Prazos Cadastrados

Como estudante, quero consultar a lista de prazos acadêmicos importantes num calendário ou dashboard, para ter uma visão geral do semestre.

Avaliação INVEST: Pequena e muito útil.

HU06 – Editar Lembrete

Como estudante, quero editar um lembrete já existente, para corrigir informações erradas ou mudar datas.

Avaliação INVEST: Rápida de implementar e testar.

HU07 – Excluir Lembrete

Como estudante, quero excluir um lembrete obsoleto, para manter a minha lista de tarefas limpa e organizada.

Avaliação INVEST: Totalmente independente.

HU08 – Desempenho de Carregamento Rápido

Como utilizador, quero que a tela principal carregue em até 3 segundos, para não perder tempo com lentidão.

Avaliação INVEST: Focada em restrição não funcional (RNF01).

3. Critérios de aceitação – Primeira entrega

Os critérios de aceitação foram elaborados utilizando o padrão Gherkin para as histórias priorizadas.

3.1 HU02 – Cadastrar Lembrete

Cenário feliz – Cadastro de lembrete com sucesso

Dado que o estudante está na tela de criação de lembretes.

Quando preenche o título "Prova de engenharia de requisitos", a data "25/10/2026" e clica em "Salvar".

Então o lembrete deve ser guardado com sucesso.

E o estudante deve visualizar o lembrete na sua lista de atividades.

Cenário de exceção – Tentativa de cadastro com campos obrigatórios vazios

Dado que o estudante está na tela de criação de lembretes.

Quando tenta enviar o formulário sem preencher o título.

Então o sistema deve exibir uma mensagem de erro "O campo título é obrigatório".

E o lembrete não deve ser criado.

3.2 HU04 – Cadastrar Prazos Importantes

Cenário feliz – Registro de prazo de rematrícula com sucesso

Dado que o estudante abre a aba de prazos acadêmicos.

Quando seleciona o tipo "Rematrícula", define o prazo limite para "30/11/2026" e confirma.

Então o prazo deve ficar visível na agenda do estudante com destaque de prioridade.

Cenário de exceção – Data de prazo inválida

Dado que o estudante está registrando um novo prazo acadêmico.

Quando coloca uma data que já passou.

Então o sistema deve bloquear o registro e mostrar a mensagem "A data limite não pode ser anterior ao dia atual".

3.3 HU01 – Visualizar Aulas Diárias

Cenário feliz – Visualização de aulas para o dia selecionado

Dado que o estudante abre a tela principal da aplicação.

Quando seleciona o dia "Quarta-feira".

Então o sistema deve exibir a lista de aulas programadas para esse dia com horários e salas.

Cenário de exceção – Ausência de aulas no dia selecionado

Dado que o estudante abre a tela principal da aplicação.

Quando seleciona um dia em que não existem aulas programadas.

Então o sistema deve exibir a mensagem "Não existem aulas programadas para este dia".

4. Backlog da primeira entrega – MoSCoW

O backlog inicial foi organizado de acordo com a importância das funcionalidades para o estudante.

Must Have:

HU01 – Visualizar Aulas. É a funcionalidade central de valor imediato para o estudante.

HU02 – Cadastrar Lembrete. Permite ao usuário interagir ativamente com a aplicação.

HU04 – Cadastrar Prazos e HU05 – Visualizar Prazos. Resolvem a dificuldade de acompanhar prazos acadêmicos.

Should Have:

HU03 – Receber Notificações. É importante para a permanência do usuário, mas depende de os lembretes já estarem sendo criados.

HU06 – Editar e HU07 – Excluir Lembrete. Facilitam a atualização dos dados, mas não são obrigatórios na primeira versão.

Could Have:

HU08 – Aceleração extra para evitar travamentos.

5. Histórias de usuário – Ciclo 1

As histórias foram organizadas novamente durante o Ciclo 1, mantendo as funcionalidades do projeto e incluindo ajustes na descrição e nos requisitos relacionados.

US-01 – Visualizar aulas diárias

Como estudante, quero visualizar as aulas programadas para cada dia da semana, para organizar minha rotina diária de estudos.

Requisitos atendidos: RF-01 e RNF-01.

US-02 – Cadastrar lembrete

Como estudante, quero cadastrar um lembrete de atividade acadêmica, para não me esquecer de tarefas e compromissos importantes.

Requisitos atendidos: RF-02 e RNF-02.

US-03 – Receber notificações

Como estudante, quero receber notificações automáticas sobre meus compromissos próximos, para ser alertado a tempo sem perder prazos.

Requisitos atendidos: RF-03 e RNF-04.

US-04 – Registrar prazos importantes

Como estudante, quero registrar prazos críticos, como exames, trabalhos e rematrícula, para gerir meu calendário escolar de acordo com as regras da instituição.

Requisitos atendidos: RF-04 e RD-01.

US-05 – Buscar e filtrar lembretes

Como estudante, quero buscar e filtrar lembretes por data e tipo de compromisso, para localizar rapidamente uma atividade específica no semestre.

Requisitos atendidos: RF-07.

US-06 – Editar lembrete

Como estudante, quero editar as informações de um lembrete existente, para corrigir dados incorretos ou alterar datas.

Requisitos atendidos: RF-05.

US-07 – Excluir lembrete

Como estudante, quero excluir um lembrete obsoleto, para manter minha lista de tarefas limpa e organizada.

Requisitos atendidos: RF-05.

US-08 – Marcar lembrete como concluído

Como estudante, quero marcar um lembrete como concluído, para acompanhar meu progresso diário nas atividades acadêmicas.

Requisitos atendidos: RF-06.

6. Avaliação INVEST – Ciclo 1

As histórias foram avaliadas considerando os critérios de independência, possibilidade de negociação, valor, estimativa, tamanho e possibilidade de teste.

US-01

I: Sim.
N: Sim.
V: Sim.
E: Sim.
S: Sim.
T: Sim.

Observação: mantida, focada e independente para a tela inicial.

US-02

I: Sim.
N: Sim.
V: Sim.
E: Sim.
S: Sim.
T: Sim.

Observação: focada no cadastro rápido em até 1 minuto (RNF-02).

US-03

I: Sim.
N: Sim.
V: Sim.
E: Sim.
S: Sim.
T: Sim.

Observação: ajustada para incluir gestão de consentimento (opt-in/LGPD).

US-04

I: Sim.
N: Sim.
V: Sim.
E: Sim.
S: Sim.
T: Sim.

Observação: alinhada à regra de negócio (RD-01) de limites do semestre.

US-05

I: Sim.
N: Sim.
V: Sim.
E: Sim.
S: Sim.
T: Sim.

Observação: criada para atender à funcionalidade de busca e filtro (RF-07).

US-06

I: Sim.
N: Sim.
V: Sim.
E: Sim.
S: Sim.
T: Sim.

Observação: pequena e focada estritamente na edição de dados.

US-07

I: Sim.
N: Sim.
V: Sim.
E: Sim.
S: Sim.
T: Sim.

Observação: totalmente independente das demais histórias.

US-08

I: Sim.
N: Sim.
V: Sim.
E: Sim.
S: Sim.
T: Sim.

Observação: substituiu a antiga história técnica de carregamento, que passou a ser tratada como RNF-01, focando na capacidade do usuário.

7. Critérios de aceitação – Ciclo 1

Os critérios foram elaborados em Gherkin para as três histórias mais bem priorizadas, com um cenário de sucesso e um cenário de exceção para cada uma.

7.1 US-01 – Visualizar aulas diárias

Cenário feliz

Dado que o estudante está na tela principal da aplicação.

Quando seleciona o dia "Quarta-feira".

Então o sistema deve exibir a lista de aulas programadas para esse dia com horários, salas e lembretes programados para o dia.

Cenário de exceção

Dado que o estudante está na tela principal da aplicação.

Quando seleciona um dia em que não existem aulas programadas, como em um sábado ou domingo.

Então o sistema deve exibir a mensagem "Não existem aulas programadas para este dia".

7.2 US-02 – Cadastrar lembrete

Cenário feliz

Dado que o estudante está na tela de criação de lembretes.

Quando preenche o título "Prova de engenharia de requisitos", a data "25/10/2026" e clica em "Salvar".

Então o lembrete deve ser salvo com sucesso.

E o estudante deve visualizar o lembrete na lista de atividades do dia indicado.

Cenário de exceção

Dado que o estudante está na tela de criação de lembretes.

Quando tenta enviar o formulário sem preencher o título.

Então o sistema deve exibir a mensagem "O campo título é obrigatório".

E o lembrete não deve ser criado.

7.3 US-04 – Cadastrar prazos importantes

Cenário feliz

Dado que o estudante abre a aba de prazos acadêmicos.

Quando seleciona o tipo "Rematrícula", define o prazo limite para "30/06/2026" e confirma.

Então o prazo deve ficar visível na agenda do estudante com destaque de prioridade.

Cenário de exceção

Dado que o estudante está registrando um novo prazo acadêmico.

Quando coloca uma data que já passou.

Então o sistema deve bloquear o registro e mostrar a mensagem "A data limite não pode ser anterior ao dia atual".

8. Backlog priorizado – Ciclo 1

O backlog foi organizado utilizando a técnica MoSCoW.

1. Must Have – US-01: Visualizar aulas diárias.

2. Must Have – US-02: Cadastrar lembrete.

3. Must Have – US-04: Cadastrar prazos importantes.

4. Must Have – US-05: Visualizar prazos cadastrados.

5. Should Have – US-03: Receber notificações.

6. Should Have – US-06: Editar lembrete.

7. Should Have – US-07: Excluir lembrete.

8. Could Have – US-08: Desempenho e otimização extra, conforme a descrição do backlog do Ciclo 1.

A ordem mantém os itens centrais da primeira entrega como Must Have e preserva a lógica de dependência das notificações. O risco de perda de prazos é tratado cedo por meio do cadastro e visualização de prazos.

9. Definição de Preparado (DoR)

Para que uma história possa entrar em uma Sprint, deverá atender aos seguintes critérios:

- A história possui ID, descrição no formato Como/Quero/Para e benefício claro.
- Os requisitos relacionados estão identificados e possuem fonte e stakeholder.
- Os critérios de aceite estão definidos e são testáveis.
- Exceções e validações relevantes foram identificadas.
- Dependências com outras histórias ou sistemas foram registradas.
- Não há ambiguidade relevante sobre dados de entrada e resultado esperado.
- A equipe consegue estimar e dividir o trabalho sem criar uma nova história técnica.
- Os requisitos não funcionais aplicáveis possuem métricas, limites e condições de teste.

10. Considerações finais

As histórias de usuário representam as funcionalidades e necessidades identificadas durante as primeiras entregas do Sistema de Lembretes para Estudantes.

Elas servem como referência para o desenvolvimento e os testes, permitindo acompanhar as funcionalidades previstas e seus critérios de aceitação.
