# Plano de Testes — Gerenciador de Pedidos e Relatório de Vendas

## 1. Identificação

- **Projeto:** Gerenciador de Pedidos e Relatório de Vendas
- **Escopo analisado:** implementações em Python e Java disponibilizadas para análise.
- **Objetivo:** especificar verificações para as regras de processamento de pedidos, cálculo de orçamento, estoque, histórico, relatório de vendas e mensagens promocionais.

## 2. Objetivos

- Verificar as validações de dados do cliente e do pedido.
- Verificar cálculos de subtotal, descontos, frete e formas de pagamento.
- Verificar atualização do estoque após o processamento de um pedido válido.
- Verificar geração do histórico e do relatório de vendas.
- Verificar alertas de estoque baixo e mensagens promocionais.
- Identificar diferenças de comportamento entre as versões Python e Java.

## 3. Escopo

### 3.1 Funcionalidades incluídas

- `adicionar_item` / `adicionarItem`;
- `processar_pedido` / `processarPedido`;
- `calcular_orcamento` / `calcularOrcamento`;
- `gerar_relatorio` / `gerarRelatorio`;
- `verificar_estoque` / `verificarEstoque`;
- `mensagem_promocional` / `mensagemPromocional`.

### 3.2 Fora do escopo

- Interface gráfica ou aplicação Web;
- integração real com serviço de e-mail;
- integração com gateway de pagamento;
- testes de carga, segurança e usabilidade;
- validação de requisitos que não estejam demonstrados no código-fonte analisado.

## 4. Estratégia de testes

- **Testes unitários:** verificar cada método isoladamente, utilizando dados controlados.
- **Testes de regras de negócio:** verificar limites de desconto, frete, parcelamento e estoque.
- **Testes de integração local:** verificar o efeito do processamento sobre estoque, histórico, total vendido e arquivo `pedidos.csv`.
- **Testes comparativos:** executar os mesmos cenários nas versões Python e Java e comparar os resultados.

Os casos descritos no arquivo `casos-de-teste.md` são uma especificação proposta. Não há evidência, nos materiais disponibilizados para esta organização, de que esses casos tenham sido executados.

## 5. Ambiente de teste

| Item | Ambiente/observação |
|---|---|
| Linguagens identificadas | Python e Java |
| Persistência observada | Arquivo local `pedidos.csv` |
| Dados iniciais de estoque | CANETA: 100; CADERNO: 50; MOCHILA: 10; CALCULADORA: 5 |
| Dependências | Bibliotecas padrão das respectivas linguagens, conforme os fontes analisados |
| Dados de teste | Dados fictícios, sem informações pessoais reais |

Registrar nas execuções as versões exatas de Python, Java, sistema operacional e ferramenta de teste utilizadas.

## 6. Critérios de entrada

- Código-fonte disponível;
- ambiente de execução configurado;
- dados de teste preparados;
- arquivo de saída `pedidos.csv` controlado ou isolado para evitar misturar execuções.

## 7. Critérios de saída

- Todos os casos planejados executados ou formalmente justificados como não executados;
- resultados reais registrados;
- falhas documentadas com evidências;
- diferenças entre Python e Java registradas para análise.

## 8. Riscos e pontos de atenção identificados no código

1. Em `calcular_orcamento` / `calcularOrcamento`, a lista de estados com frete regional não é idêntica à utilizada em `processar_pedido` / `processarPedido`: a versão de orçamento não inclui `MA` na condição regional.
2. Em `processar_pedido` / `processarPedido`, a gravação em `pedidos.csv` captura falhas de escrita e continua o processamento, portanto o retorno de sucesso não garante que o arquivo foi atualizado.
3. A validação de e-mail verifica apenas a presença de `@` e `.`, não uma sintaxe completa.
4. Não foi identificada validação para quantidade ou preço negativos/zero no método de inclusão de itens.
5. A regra de frete grátis usa `subtotal - desconto > 300` (estritamente maior que 300); o limite exato deve ser testado.
6. O alerta de estoque baixo considera quantidade inferior a 5; estoque exatamente igual a 5 não gera alerta.
7. Os testes automatizados existentes não foram fornecidos nesta análise; não afirmar cobertura ou aprovação sem execução.

## 9. Métricas de qualidade

Registrar, após a execução:

- **Taxa de aprovação:** casos aprovados ÷ casos executados × 100.
- **Taxa de falha:** casos reprovados ÷ casos executados × 100.
- **Execução:** casos executados ÷ casos planejados × 100.
- **Defeitos encontrados:** quantidade de defeitos distintos registrados.
- **Cobertura de requisitos/funcionalidades:** funcionalidades com ao menos um caso executado ÷ funcionalidades no escopo × 100.

Não preencher valores antes da execução dos testes.

## 10. Entregáveis

- `plano-de-testes.md`;
- `casos-de-teste.md`;
- `relatorio-de-testes.md`;
- arquivos de evidência em `evidencias/`.
