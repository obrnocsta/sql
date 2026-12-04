USE vendas_lab2_db;

SELECT * FROM pedidos;
SELECT * FROM produtos;

-- Tarefa 1: Obter todos os pedidos que custam mais de R$ 25, exibindo 'id_pedido', 'id_produto', 'quantidade' e 'total' --
SELECT pedidos.id_pedido, pedidos.id_produto, pedidos.quantidade, pedidos.total
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
WHERE produtos.preco > 25
ORDER BY produtos.id_produto;