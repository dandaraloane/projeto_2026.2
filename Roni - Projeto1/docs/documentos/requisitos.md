Especificação de Requisitos

Sistema de Lembretes para Estudantes

1. Visão do problema

Os estudantes universitários enfrentam dificuldades frequentes na gestão de suas rotinas diárias, resultando no esquecimento de prazos de entregas, datas de exames e períodos de rematrícula devido à pulverização de informações e à ausência de lembretes estruturados.

Esse cenário pode gerar atrasos acadêmicos, sobrecarga mental e prejuízo no desempenho dos alunos ao longo do semestre.

O sistema tem como objetivo auxiliar os estudantes na organização de suas atividades acadêmicas, permitindo visualizar aulas, cadastrar lembretes, acompanhar prazos importantes e receber notificações sobre compromissos próximos.

A meta definida para o projeto é reduzir em 40% o índice de perda de prazos e esquecimento de compromissos acadêmicos entre os estudantes usuários no primeiro semestre de aplicação.

2. Stakeholders

Os principais envolvidos no sistema foram identificados considerando suas necessidades e participação no funcionamento da aplicação.

SH-01 – Estudante

Tipo: Usuário final.
Necessidade: Visualizar aulas, cadastrar lembretes e receber notificações de compromissos.
Influência: Alta.

SH-02 – Coordenação acadêmica

Tipo: Indireto.
Necessidade: Garantir que as informações sobre aulas e prazos estejam corretas.
Influência: Alta.

SH-03 – Equipe de suporte / Operação

Tipo: Operação.
Necessidade: Manter o sistema funcionando e solucionar problemas dos usuários.
Influência: Média.

SH-04 – Responsável pela LGPD e segurança

Tipo: Conformidade.
Necessidade: Garantir a proteção dos dados dos estudantes e o uso adequado das informações.
Influência: Média.

SH-05 – Serviço de notificações

Tipo: Sistema externo.
Necessidade: Enviar corretamente as notificações e lembretes cadastrados.
Influência: Média.

2.1 Técnicas de elicitação

Foram utilizadas entrevistas e questionários para identificar as principais necessidades dos estudantes.

Entrevistas: foram realizadas com estudantes para identificar suas principais dificuldades relacionadas à organização das atividades acadêmicas. As entrevistas revelaram a necessidade de visualizar as aulas programadas, cadastrar lembretes e acompanhar prazos importantes, como provas, trabalhos e rematrícula.

Questionários: foram aplicados para coletar informações de forma mais ampla sobre as necessidades dos estudantes. As respostas reforçaram a importância de receber notificações sobre compromissos acadêmicos e de poder cadastrar, editar e excluir lembretes de forma simples.

2.2 Conflito entre stakeholders

Foi identificado um conflito entre o estudante (SH-01) e o responsável pela LGPD e segurança (SH-04).

O estudante deseja receber notificações de compromissos sem barreiras de autenticação ou etapas extras. Em contrapartida, o responsável pela LGPD e segurança exige consentimento prévio explícito (opt-in) para o envio de alertas, além de controle de privacidade sobre os dados armazenados.

Como proposta de negociação, o sistema deverá exibir um termo de consentimento claro e solicitar a autorização para notificações no primeiro acesso do estudante, permitindo que ele gerencie e altere suas permissões de privacidade a qualquer momento nas configurações da conta.

Os requisitos afetados são RF-03, RNF-04 e RD-01, conforme identificados na atividade do Ciclo 1.

3. Requisitos funcionais

Os requisitos funcionais apresentam as funcionalidades que o sistema deverá oferecer aos estudantes.

RF-01 – Visualização das aulas

O sistema deve permitir que o estudante visualize as aulas programadas para cada dia da semana.

Fonte: Entrevista.
Stakeholder: SH-01.
História relacionada: US-01.
Prioridade: Must Have.

RF-02 – Cadastro de lembretes

O sistema deve permitir que o estudante cadastre lembretes personalizados de atividades acadêmicas.

Fonte: Questionário.
Stakeholder: SH-01.
História relacionada: US-02.
Prioridade: Must Have.

RF-03 – Notificação de compromissos

O sistema deve enviar notificações push e alertas ao estudante sobre compromissos próximos.

Fonte: Questionário.
Stakeholder: SH-01.
História relacionada: US-03.
Prioridade: Should Have.

RF-04 – Lembretes de prazos acadêmicos

O sistema deve permitir o registro e a visualização de prazos acadêmicos críticos, como provas, rematrículas e trabalhos.

Fonte: Análise de documentos.
Stakeholder: SH-02.
História relacionada: US-04.
Prioridade: Must Have.

RF-05 – Edição e exclusão de lembretes

O sistema deve permitir que o estudante edite e exclua lembretes já cadastrados.

Fonte: Questionário.
Stakeholder: SH-01.
Histórias relacionadas: US-06 e US-07.
Prioridade: Should Have.

RF-06 – Marcação de lembretes como concluídos

O sistema deve permitir a marcação de lembretes como concluídos ou realizados.

Fonte: Entrevista.
Stakeholder: SH-01.
História relacionada: US-08.
Prioridade: Should Have.

RF-07 – Filtro e busca de lembretes

O sistema deve disponibilizar filtro e busca de lembretes por data e tipo de compromisso.

Fonte: Entrevista.
Stakeholder: SH-01.
História relacionada: US-05.
Prioridade: Could Have.

RF-08 – Importação do calendário acadêmico

O sistema deve permitir a importação automática das datas oficiais do calendário acadêmico da instituição.

Fonte: Análise de documentos.
Stakeholder: SH-02.
História relacionada: US-04.
Prioridade: Could Have.

4. Requisitos não funcionais

Os requisitos não funcionais apresentam características relacionadas ao funcionamento e à qualidade do sistema.

RNF-01 – Desempenho

O sistema deve carregar a tela principal de aulas e lembretes em até 3 segundos, sob conexões 4G/Wi-Fi padrões.

Característica: Desempenho.
Fonte: Análise técnica.
Stakeholder: SH-03.
História relacionada: US-01.
Prioridade: Should Have.

Verificação: Teste de desempenho e carga, considerando o tempo de resposta da API.

RNF-02 – Usabilidade

O estudante deve conseguir concluir o cadastro de um novo lembrete em até 1 minuto no primeiro acesso, sem treinamento prévio.

Característica: Usabilidade.
Fonte: Questionário.
Stakeholder: SH-02.
História relacionada: US-02.
Prioridade: Should Have.

Verificação: Teste de usabilidade, medindo o tempo necessário para concluir o cadastro.

RNF-03 – Disponibilidade

O sistema deve manter uma taxa de disponibilidade mínima de 99% durante todo o período do semestre acadêmico.

Característica: Disponibilidade.
Fonte: Análise técnica.
Stakeholder: SH-03.
Histórias relacionadas: US-01 a US-08.
Prioridade: Must Have.

Verificação: Monitoramento do uptime do servidor durante o semestre.

RNF-04 – Segurança e privacidade

O sistema deve criptografar 100% dos dados em trânsito via TLS 1.3 e armazenar senhas com hash bcrypt de 10 rounds.

Característica: Segurança e privacidade.
Fonte: Análise normativa.
Stakeholder: SH-04.
História relacionada: US-03.
Prioridade: Must Have.

Verificação: Teste de segurança para validação da criptografia TLS 1.3 e do hash bcrypt.

5. Requisito de domínio

RD-01 – Regulamento acadêmico

O sistema deve obedecer ao regulamento acadêmico da instituição, bloqueando o cadastro de prazos finais em datas posteriores ao encerramento do semestre letivo.

Fonte: Regra de negócio.
Stakeholder: SH-02.
História relacionada: US-04.
Prioridade: Must Have.

Verificação: Teste de regra de negócio para verificar o bloqueio de prazos cadastrados fora do período permitido.

6. Considerações finais

Os requisitos apresentados neste documento foram organizados a partir das atividades de levantamento e especificação realizadas pela equipe.

Eles servirão como referência para a modelagem, o desenvolvimento das funcionalidades e a elaboração dos testes.

Durante o desenvolvimento, os requisitos deverão ser utilizados para acompanhar as funcionalidades previstas e verificar se o sistema atende às necessidades identificadas.
