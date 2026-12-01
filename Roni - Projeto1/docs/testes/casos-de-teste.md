# Casos de Teste — Gerenciador de Pedidos e Relatório de Vendas

## 1. Convenções

- **Status inicial:** Não executado.
- **Resultado obtido:** preencher somente após executar.
- Os casos são propostas derivadas do comportamento visível nos códigos Python e Java disponibilizados.
- Repetir os mesmos dados nas duas implementações para permitir comparação.

## 2. Processamento de pedidos

| ID | Cenário | Dados/ação | Resultado esperado | Prioridade |
|---|---|---|---|---|
| CT-001 | Nome vazio | Processar pedido com nome vazio ou apenas espaços | Retornar erro `cliente sem nome`; não concluir pedido | Alta |
| CT-002 | E-mail inválido | Usar e-mail nulo ou sem `@` ou `.` | Retornar erro `email invalido` | Alta |
| CT-003 | Pedido vazio | Processar sem adicionar itens | Retornar erro `pedido vazio` | Alta |
| CT-004 | CEP inválido | Usar CEP nulo ou com quantidade de dígitos diferente de 8 após remover hífen | Retornar erro `cep invalido` | Alta |
| CT-005 | Produto inexistente | Adicionar produto que não consta no estoque | Retornar erro indicando produto inexistente | Alta |
| CT-006 | Estoque insuficiente | Solicitar quantidade superior ao estoque disponível | Retornar erro `estoque insuficiente`; estoque não deve ser reduzido | Alta |
| CT-007 | Tipo de cliente inválido | Informar categoria diferente de COMUM, VIP ou FUNCIONARIO | Retornar erro `tipo de cliente desconhecido` | Alta |
| CT-008 | Pagamento inválido | Informar forma diferente de PIX, BOLETO ou CARTAO | Retornar erro `forma de pagamento invalida` | Alta |
| CT-009 | Parcelas inválidas | Pagamento CARTAO com 0 ou mais de 12 parcelas | Retornar erro `parcelas invalidas` | Alta |
| CT-010 | Pedido válido | Cliente e endereço válidos, produto disponível e pagamento válido | Retornar confirmação com total calculado; atualizar estoque, histórico e total vendido; limpar itens | Alta |

## 3. Cálculos comerciais

| ID | Cenário | Dados/ação | Resultado esperado | Prioridade |
|---|---|---|---|---|
| CT-011 | Cliente comum abaixo do limite | Subtotal menor ou igual a R$ 500,00 | Não aplicar desconto de cliente comum | Média |
| CT-012 | Cliente comum acima do limite | Subtotal maior que R$ 500,00 | Aplicar desconto de 5% | Alta |
| CT-013 | Cliente VIP até R$ 500,00 | Subtotal menor ou igual a R$ 500,00 | Aplicar desconto de 10% e frete grátis | Alta |
| CT-014 | Cliente VIP acima de R$ 500,00 | Subtotal maior que R$ 500,00 | Aplicar desconto de 15% e frete grátis | Alta |
| CT-015 | Funcionário | Pedido de cliente FUNCIONARIO | Aplicar desconto de 20% | Alta |
| CT-016 | Frete Pernambuco | UF igual a PE, sem condição de frete grátis | Aplicar R$ 12,50 | Média |
| CT-017 | Frete regional | UF em PB, AL, RN, BA, SE, CE, PI ou MA, sem condição de frete grátis | No processamento, aplicar R$ 22,90 | Média |
| CT-018 | Frete demais estados | UF fora das regiões listadas, sem condição de frete grátis | Aplicar R$ 39,90 | Média |
| CT-019 | Limite do frete grátis | Valor após desconto exatamente R$ 300,00 e depois R$ 300,01 | Em R$ 300,00 não atende à condição `> 300`; em R$ 300,01 atende | Alta |
| CT-020 | Pagamento PIX | Pedido válido com pagamento PIX | Aplicar redução de 5% sobre o total calculado | Média |
| CT-021 | Pagamento boleto | Pedido válido com pagamento BOLETO | Acrescentar R$ 2,50 | Média |
| CT-022 | Cartão até 3 parcelas | Pagamento CARTAO com 1 e 3 parcelas | Não aplicar acréscimo por parcelamento | Média |
| CT-023 | Cartão acima de 3 parcelas | Pagamento CARTAO com 4 parcelas | Aplicar acréscimo conforme fórmula `1 + 0,0199 × parcelas` | Alta |
| CT-024 | Arredondamento | Cenário cujo cálculo gere mais de duas casas decimais | Retornar total arredondado para duas casas decimais | Média |

## 4. Orçamento, relatório e estoque

| ID | Cenário | Dados/ação | Resultado esperado | Prioridade |
|---|---|---|---|---|
| CT-025 | Orçamento sem itens | Chamar cálculo de orçamento com lista vazia | Calcular orçamento considerando subtotal zero e frete conforme UF e categoria, conforme implementação | Média |
| CT-026 | Diferença de frete no orçamento para MA | Comparar cálculo de orçamento e processamento com UF MA e subtotal que não gere frete grátis | Verificar divergência: orçamento classifica MA no frete padrão, processamento classifica como regional | Alta |
| CT-027 | Relatório sem vendas | Gerar relatório sem histórico | Exibir contagens zeradas e total vendido igual a zero | Média |
| CT-028 | Relatório por categoria | Processar pedidos COMUM, VIP e FUNCIONARIO e gerar relatório | Contabilizar pedidos por categoria e listar os registros | Alta |
| CT-029 | Meta mensal | Gerar relatório com total vendido acima de R$ 10.000,00 | Incluir mensagem `Meta mensal atingida!` | Média |
| CT-030 | Limite da meta | Comparar total vendido igual a R$ 10.000,00 e maior que esse valor | A mensagem só deve aparecer quando o total for estritamente maior que R$ 10.000,00 | Média |
| CT-031 | Estoque baixo | Consultar estoque com produto abaixo de 5 unidades | Incluir alerta para o produto | Alta |
| CT-032 | Estoque no limite | Consultar produto com exatamente 5 unidades | Não incluir alerta para esse produto | Média |
| CT-033 | Mensagem VIP | Solicitar mensagem promocional para VIP | Retornar texto promocional específico para VIP | Baixa |
| CT-034 | Mensagem comum | Solicitar mensagem promocional para COMUM | Retornar texto promocional específico para cliente comum | Baixa |
| CT-035 | Mensagem funcionário | Solicitar mensagem promocional para FUNCIONARIO | Retornar texto promocional específico para funcionário | Baixa |
| CT-036 | Categoria desconhecida na promoção | Solicitar mensagem para categoria não reconhecida | Retornar texto vazio | Baixa |

## 5. Modelo de registro de execução

Para cada caso, preencher:

- **Data da execução:**
- **Executor:**
- **Implementação:** Python ou Java
- **Ambiente/versão:**
- **Resultado obtido:**
- **Status:** Aprovado / Reprovado / Bloqueado / Não executado
- **Evidência:** nome do arquivo ou caminho da captura
- **Defeito relacionado:** identificador, se houver

## 6. Observação

Os resultados esperados acima foram derivados da leitura do código-fonte. Eles descrevem o comportamento implementado, inclusive pontos que podem representar defeitos ou inconsistências. Um resultado esperado baseado no código não significa que o comportamento seja necessariamente o comportamento correto do negócio; regras comerciais devem ser confirmadas com o responsável pelo projeto.
