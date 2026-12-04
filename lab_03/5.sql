-- Tarefa 5: Liste cada pedido com os três primeiros caracteres do nome do cliente, o nome do produto e o valor total do pedido --
USE vendas_lab2_db;

SELECT 
	pedidos.id_pedido,
   SUBSTRING(clientes.nome_cliente, 1, 3) AS nome_cliente_abreviado,
   produtos.nome_produto,
   pedidos.total
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
ORDER BY produtos.nome_produto, pedidos.id_pedido;