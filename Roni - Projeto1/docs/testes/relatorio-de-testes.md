# Relatório de Execução de Testes

## 1. Identificação

- **Projeto:** Gerenciador de Pedidos e Relatório de Vendas
- **Implementações:** Python e Java
- **Período de execução:** A preencher
- **Responsáveis pela execução:** A preencher
- **Versões das linguagens e ambiente:** A preencher

## 2. Situação da execução

Este documento é um modelo de relatório. Os arquivos de teste automatizado (`test_gerenciador_pedidos.py` e `test_relatorio_vendas.py`) e seus resultados de execução não foram disponibilizados para inspeção nesta preparação. Portanto, nenhum teste é declarado como aprovado ou reprovado neste momento.

| Indicador | Valor |
|---|---:|
| Casos planejados | 36 |
| Casos executados | A preencher |
| Aprovados | A preencher |
| Reprovados | A preencher |
| Bloqueados | A preencher |
| Não executados | A preencher |
| Taxa de aprovação | A preencher |

## 3. Resumo por funcionalidade

| Funcionalidade | Casos relacionados | Situação |
|---|---|---|
| Validação e processamento de pedidos | CT-001 a CT-010 | Não executado nesta documentação |
| Cálculos comerciais | CT-011 a CT-024 | Não executado nesta documentação |
| Orçamento | CT-025 e CT-026 | Não executado nesta documentação |
| Relatório de vendas | CT-027 a CT-030 | Não executado nesta documentação |
| Estoque | CT-031 e CT-032 | Não executado nesta documentação |
| Mensagens promocionais | CT-033 a CT-036 | Não executado nesta documentação |

## 4. Defeitos e divergências a investigar

| ID | Descrição | Evidência/observação | Situação |
|---|---|---|---|
| DEF-001 | Diferença na regra de frete para MA | O método de orçamento não inclui MA na lista regional, enquanto o processamento do pedido inclui. | A confirmar por execução |
| DEF-002 | Falta de validação explícita de quantidade e preço | O método de adicionar item converte/armazenha valores, mas não valida valores negativos ou zero. | A confirmar com regra de negócio |
| DEF-003 | Persistência pode falhar sem cancelar o pedido | A exceção de escrita no CSV é capturada e o método continua o fluxo. | A confirmar por teste controlado |

## 5. Evidências

Adicionar nesta seção referências às capturas de tela, logs ou saídas dos testes. Armazenar os arquivos em `testes/evidencias/`.

| Evidência | Caso relacionado | Descrição | Arquivo |
|---|---|---|---|
| EV-001 | A preencher | A preencher | `evidencias/` |

## 6. Conclusão

A execução dos testes ainda precisa ser realizada e registrada. A análise estática dos códigos permitiu elaborar casos para as principais funcionalidades e identificar pontos que merecem verificação, mas não substitui a execução automatizada ou manual.

Após a execução, atualizar os indicadores, anexar evidências e registrar a decisão sobre cada divergência identificada.
