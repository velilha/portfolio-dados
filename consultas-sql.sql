-- Exemplos de consultas SQL (KPIs de vendas/clientes)

-- Total de pedidos por cliente, inclusive quem nunca pediu
SELECT c.id, c.nome, COUNT(p.id) AS total_pedidos
FROM clientes c
LEFT JOIN pedidos p ON p.cliente_id = c.id
GROUP BY c.id, c.nome
ORDER BY total_pedidos DESC;

-- Faturamento mensal
SELECT DATE_TRUNC('month', data_venda) AS mes,
       SUM(valor) AS faturamento,
       COUNT(*) AS pedidos
FROM vendas
GROUP BY 1
ORDER BY 1;
