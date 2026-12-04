-- Tarefa 6: Agrupe os pedidos pelo nome do produto, converta os nomes dos produtos para minúsculas e mostre a quantidade total pedida para cada produto, ordenando pelo nome do produto --
USE vendas_lab2_db;

SELECT 
	LOWER(produtos.nome_produto) AS nome_produto_minusculo,
   SUM(pedidos.quantidade) AS quantidade_total_pedida
FROM pedidos
INNER JOIN produtos ON pedidos.id_produto = produtos.id_produto
GROUP BY produtos.id_produto
ORDER BY produtos.nome_produto;