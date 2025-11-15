-- KPI 1: Total de vendas
SELECT SUM(valor_total) AS total_vendas FROM dw.fato_vendas;

-- KPI 2: Quantidade total vendida
SELECT SUM(quantidade) AS total_quantidade FROM dw.fato_vendas;

-- KPI 3: Ticket médio
SELECT SUM(valor_total) / SUM(quantidade) AS ticket_medio FROM dw.fato_vendas;

-- KPI 4: Número de clientes únicos
SELECT COUNT(DISTINCT id_cliente) AS clientes_ativos FROM dw.fato_vendas;

-- KPI 5: Produto mais vendido
SELECT id_produto, SUM(quantidade) AS qtd
FROM dw.fato_vendas
GROUP BY id_produto
ORDER BY qtd DESC LIMIT 1;

-- KPI 6: Receita por categoria
SELECT p.categoria, SUM(f.valor_total)
FROM dw.fato_vendas f
JOIN dw.dim_produto p ON p.id_produto = f.id_produto
GROUP BY p.categoria;

-- KPI 7: Receita por estado
SELECT c.estado, SUM(f.valor_total)
FROM dw.fato_vendas f
JOIN dw.dim_cliente c ON c.id_cliente = f.id_cliente
GROUP BY c.estado;

-- KPI 8: Vendas por ano
SELECT t.ano, SUM(f.valor_total)
FROM dw.fato_vendas f
JOIN dw.dim_tempo t ON t.id_tempo = f.id_tempo
GROUP BY t.ano;

-- KPI 9: Crescimento mensal
SELECT t.ano, t.mes, SUM(f.valor_total)
FROM dw.fato_vendas f
JOIN dw.dim_tempo t ON t.id_tempo = f.id_tempo
GROUP BY t.ano, t.mes;

-- KPI 10: Margem simulada
SELECT SUM(valor_total) * 0.25 AS margem_estimativa FROM dw.fato_vendas;
