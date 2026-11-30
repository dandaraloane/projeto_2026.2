# Requisitos do Sistema de Lembretes para Estudantes

## 1. Objetivo

O Sistema de Lembretes para Estudantes tem como objetivo ajudar os estudantes a organizar sua rotina acadêmica, reunindo informações sobre aulas, lembretes e prazos importantes em um só lugar.

A proposta é facilitar o acompanhamento das atividades e diminuir o esquecimento de compromissos acadêmicos.

## 2. Público-alvo

O sistema será voltado para estudantes universitários que precisam organizar suas aulas, atividades e prazos ao longo do semestre.

## 3. Escopo

O sistema contará com funcionalidades de visualização de aulas, cadastro e gerenciamento de lembretes, acompanhamento de prazos acadêmicos e recebimento de notificações.

Também estão previstas funcionalidades de busca e filtro de lembretes e importação de datas do calendário acadêmico, conforme a priorização definida no backlog.

---

## 4. Requisitos Funcionais (RF)

Os requisitos funcionais descrevem as funcionalidades que o sistema deverá oferecer.

### RF01 – Visualizar aulas diárias

*Descrição:* O sistema deverá permitir que o estudante visualize as aulas programadas para cada dia da semana.

*Prioridade:* Must Have.

*Critério de aceitação:* O estudante deverá conseguir selecionar um dia e visualizar as aulas programadas. Caso não existam aulas para o dia selecionado, deverá ser exibida uma mensagem informando que não há aulas cadastradas.

### RF02 – Cadastrar lembretes

*Descrição:* O sistema deverá permitir que o estudante cadastre lembretes personalizados de atividades acadêmicas.

*Prioridade:* Must Have.

*Critério de aceitação:* Ao preencher as informações necessárias e salvar, o lembrete deverá ser cadastrado e aparecer na lista de atividades.

### RF03 – Receber notificações

*Descrição:* O sistema deverá enviar notificações sobre compromissos próximos, auxiliando o estudante a não esquecer suas atividades.

*Prioridade:* Should Have.

*Critério de aceitação:* O estudante deverá receber notificações referentes aos compromissos cadastrados, desde que tenha autorizado o recebimento.

### RF04 – Registrar prazos acadêmicos

*Descrição:* O sistema deverá permitir o registro e a visualização de prazos acadêmicos importantes, como provas, trabalhos e rematrícula.

*Prioridade:* Must Have.

*Critério de aceitação:* O estudante deverá conseguir cadastrar e consultar os prazos acadêmicos registrados no sistema.

### RF05 – Editar e excluir lembretes

*Descrição:* O sistema deverá permitir que o estudante edite ou exclua lembretes já cadastrados.

*Prioridade:* Should Have.

*Critério de aceitação:* O estudante deverá conseguir alterar as informações de um lembrete ou excluí-lo, e as alterações deverão ser refletidas na lista.

### RF06 – Marcar lembretes como concluídos

*Descrição:* O sistema deverá permitir que o estudante marque lembretes como concluídos.

*Prioridade:* Should Have.

*Critério de aceitação:* Após marcar um lembrete como concluído, o sistema deverá atualizar seu status para indicar que a atividade foi realizada.

### RF07 – Buscar e filtrar lembretes

*Descrição:* O sistema deverá permitir que o estudante busque e filtre lembretes por data e tipo de compromisso.

*Prioridade:* Could Have.

*Critério de aceitação:* O estudante deverá conseguir utilizar os filtros disponíveis para localizar lembretes de acordo com a data ou o tipo de compromisso.

### RF08 – Importar calendário acadêmico

*Descrição:* O sistema deverá permitir a importação automática de datas oficiais do calendário acadêmico da instituição.

*Prioridade:* Could Have.

*Critério de aceitação:* A funcionalidade deverá permitir a importação das datas do calendário acadêmico quando estiver disponível e implementada.

---

## 5. Requisitos Não Funcionais (RNF)

Os requisitos não funcionais estão relacionados ao desempenho, usabilidade e segurança do sistema.

### RNF01 – Carregamento da tela principal

A tela principal deverá carregar em até 3 segundos, considerando condições normais de utilização.

*Característica:* Desempenho.

### RNF02 – Tempo de cadastro

O cadastro de um lembrete deverá ser realizado em até 2 segundos, mesmo com vários usuários utilizando o sistema.

*Característica:* Desempenho.

### RNF03 – Mensagens de erro

As mensagens de erro relacionadas a campos obrigatórios deverão aparecer em até 1 segundo.

*Característica:* Desempenho.

### RNF04 – Segurança

A comunicação entre cliente e servidor deverá utilizar TLS 1.3, e as senhas deverão ser armazenadas utilizando bcrypt.

*Característica:* Segurança.

---

## 6. Requisitos de Domínio (RD)

### RD01 – Calendário acadêmico

O sistema deverá respeitar as regras do calendário acadêmico da instituição, incluindo o período de encerramento do semestre letivo e os prazos estabelecidos.

> A descrição específica sobre bloqueio de datas posteriores ao encerramento do semestre deve ser conferida com a versão original do requisito de domínio antes da entrega.

---

## 7. Regras de Negócio (RN)

As regras de negócio definem condições que deverão ser respeitadas durante o funcionamento do sistema.

### RN01 – Datas dos lembretes

O sistema não deverá permitir o cadastro de lembretes com datas anteriores à data atual.

### RN02 – Consentimento para notificações

O sistema deverá solicitar autorização do estudante antes de enviar notificações.

### RN03 – Preferências de notificações

O estudante deverá poder alterar suas preferências de recebimento de notificações.

---

## 8. Restrições (REST)

### REST01

O sistema será desenvolvido como uma aplicação Web.

### REST02

O sistema deverá utilizar um banco de dados relacional.

### REST03

O desenvolvimento deverá seguir a stack tecnológica definida pela equipe.

### REST04

O sistema deverá respeitar as determinações da Lei Geral de Proteção de Dados (LGPD).

### REST05

O funcionamento do sistema dependerá de conexão com a internet.

### REST06

O desenvolvimento deverá respeitar o cronograma e o escopo definido para o projeto.

### REST07

Deverão ser utilizadas ferramentas gratuitas ou de código aberto.

---

## 9. Prioridades

As prioridades das funcionalidades seguem a classificação MoSCoW utilizada no backlog do projeto:

- *Must Have:* funcionalidades essenciais para o funcionamento do sistema.

- *Should Have:* funcionalidades importantes, mas que podem ser desenvolvidas após as essenciais.

- *Could Have:* funcionalidades que podem ser incluídas caso haja tempo disponível.

A priorização deverá ser mantida de acordo com o backlog definido pela equipe.

---

## 10. Observações

Este documento reúne os requisitos do projeto e serve como base para a modelagem, implementação e testes do sistema.

Os requisitos deverão ser revisados sempre que houver alteração no escopo ou nas funcionalidades definidas pela equipe.
