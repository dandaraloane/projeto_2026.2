# Matriz de Rastreabilidade — Sistema de Lembretes para Estudantes

## 1. Objetivo

A matriz de rastreabilidade tem como objetivo relacionar os requisitos do sistema às histórias de usuário, à modelagem e aos testes, facilitando o acompanhamento do desenvolvimento e a verificação das funcionalidades.

## 2. Requisitos funcionais

| Requisito | História de usuário relacionada | Modelagem | Teste | Implementação |

|---|---|---|---|---|

| RF01 – Visualizar aulas diárias | HU01 | A confirmar | A confirmar | A confirmar |

| RF02 – Cadastrar lembretes | HU02 | A confirmar | A confirmar | A confirmar |

| RF03 – Receber notificações | HU03 | A confirmar | A confirmar | A confirmar |

| RF04 – Registrar prazos acadêmicos | HU04 | A confirmar | A confirmar | A confirmar |

| RF05 – Editar e excluir lembretes | HU06 e HU07 | A confirmar | A confirmar | A confirmar |

| RF06 – Marcar lembretes como concluídos | HU08 | A confirmar | A confirmar | A confirmar |

| RF07 – Buscar e filtrar lembretes | HU05 | A confirmar | A confirmar | A confirmar |

| RF08 – Importar calendário acadêmico | História relacionada a confirmar | A confirmar | A confirmar | A confirmar |

## 3. Requisitos não funcionais

| Requisito | Descrição | Verificação |

|---|---|---|

| RNF01 | Carregamento da tela principal em até 3 segundos. | Teste de desempenho |

| RNF02 | Cadastro de lembrete em até 2 segundos. | Teste de desempenho |

| RNF03 | Mensagens de erro em até 1 segundo. | Teste de tempo de resposta |

| RNF04 | Utilização de TLS 1.3 na comunicação e bcrypt para armazenamento de senhas. | Verificação de segurança |

## 4. Regras de negócio e domínio

| Identificação | Regra | Requisito relacionado |

|---|---|---|

| RD01 | Respeitar o calendário acadêmico da instituição. | RF04 |

| RN01 | Não permitir lembretes com datas anteriores à data atual. | RF02 e RF04 |

| RN02 | Solicitar autorização para enviar notificações. | RF03 |

| RN03 | Permitir alterar as preferências de notificações. | RF03 |

## 5. Restrições

| Identificação | Restrição |

|---|---|

| REST01 | Aplicação Web. |

| REST02 | Banco de dados relacional. |

| REST03 | Stack tecnológica definida pela equipe. |

| REST04 | Respeitar a LGPD. |

| REST05 | Dependência de conexão com internet. |

| REST06 | Respeitar cronograma e escopo do projeto. |

| REST07 | Utilizar ferramentas gratuitas ou de código aberto. |

## 6. Acompanhamento da implementação

Os campos de modelagem, testes e implementação serão preenchidos conforme os artefatos forem desenvolvidos e as funcionalidades forem implementadas.

| Requisito | Situação |

|---|---|

| RF01 | A confirmar |

| RF02 | A confirmar |

| RF03 | A confirmar |

| RF04 | A confirmar |

| RF05 | A confirmar |

| RF06 | A confirmar |

| RF07 | A confirmar |

| RF08 | A confirmar |

| RNF01 | A confirmar |

| RNF02 | A confirmar |

| RNF03 | A confirmar |

| RNF04 | A confirmar |
