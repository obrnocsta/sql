USE vendas_lab2_db;

SELECT * FROM clientes;
SELECT * FROM pedidos;

-- Tarefa 2: Liste cada cliente e a quantidade total de produtos solicitados, ordenados pela maior quantidade total --
SELECT clientes.nome_cliente, SUM(pedidos.quantidade) AS quantidade_total
FROM clientes
INNER JOIN pedidos ON clientes.id_cliente = pedidos.id_cliente
GROUP BY clientes.id_cliente
ORDER BY quantidade_total DESC, clientes.nome_cliente;