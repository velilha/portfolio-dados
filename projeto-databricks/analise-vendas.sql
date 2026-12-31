-- Databricks / Spark SQL: receita mensal e clientes ativos
SELECT DATE_TRUNC('month', data_venda) AS mes,
       SUM(valor) AS receita,
       COUNT(DISTINCT cliente_id) AS clientes_ativos
FROM vendas
GROUP BY 1
ORDER BY 1;
