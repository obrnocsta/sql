-- seleciona o banco de dados 'db_vendas' para executar consultas e alterações nas tabelas desse banco --
USE db_vendas;

-- calcula a média do campo 'valor_total' utilizando a função de agregação 'AVG()', retornando um único valor com a média das vendas registradas --
SELECT AVG(valor_total)
FROM fato_vendas
LIMIT 10;

-- exibe as colunas 'id_venda' e 'valor_total' da tabela 'fato_vendas', filtrando apenas vendas com valor superior a 768.52 através de 'WHERE' e limitando o resultado aos primeiros 10 registros utilizando 'LIMIT' --
SELECT id_venda, valor_total
FROM fato_vendas
WHERE valor_total > 768.52
LIMIT 10;

-- utiliza uma subconsulta para calcular a média dos valores de venda através de 'AVG()', retornando apenas registros cujo 'valor_total' seja maior que a média geral das vendas --
SELECT id_venda, valor_total
FROM fato_vendas
WHERE valor_total > (
	SELECT AVG(valor_total)
	FROM fato_vendas
)
LIMIT 10;

-- utiliza uma subconsulta com o operador 'IN' para retornar clientes que possuem ao menos uma venda onde o campo 'preco_unitario' seja maior que 5000 --
SELECT id_cliente, nome
FROM dim_cliente
WHERE id_cliente IN (
	SELECT id_cliente
	FROM fato_vendas
	WHERE preco_unitario > 5000
);

-- utiliza uma subconsulta correlacionada com 'NOT EXISTS' para retornar apenas clientes que não possuem pedidos com status 'Devolvido', ordenando os resultados pelo identificador do cliente através de 'ORDER BY' --
SELECT c.id_cliente, c.nome
FROM dim_cliente AS c
WHERE NOT EXISTS (
	SELECT 1
	FROM fato_vendas AS f
	WHERE f.id_cliente = c.id_cliente
	AND f.status_pedido = 'Devolvido'
)
ORDER BY id_cliente;

-- agrupa os registros por cliente utilizando 'GROUP BY', calcula o gasto total através de 'SUM()', mantém apenas clientes cujo gasto seja maior que o gasto total do cliente de identificador 1 utilizando uma subconsulta dentro de 'HAVING' e retorna os 5 maiores valores através de 'ORDER BY DESC' e 'LIMIT' --
SELECT id_cliente,
       SUM(valor_total) AS gasto_total
FROM fato_vendas
WHERE id_cliente IS NOT NULL
GROUP BY id_cliente
HAVING SUM(valor_total) > (
	SELECT SUM(valor_total)
	FROM fato_vendas
	WHERE id_cliente = 1
)
ORDER BY gasto_total DESC
LIMIT 5;

-- cria uma expressão de tabela comum 'WITH' chamada 'receita_loja', calculando a receita total de cada loja através da função 'SUM()' e agrupando os registros por 'id_loja' --
WITH receita_loja AS (
    SELECT id_loja,
           SUM(valor_total) AS receita
    FROM fato_vendas
    GROUP BY id_loja
),

-- cria uma segunda expressão de tabela comum chamada 'ranqueado', utilizando a função analítica 'ROW_NUMBER() OVER()' para gerar rankings das maiores e menores receitas --
ranqueado AS (
    SELECT id_loja,
           receita,
           ROW_NUMBER() OVER (ORDER BY receita DESC) AS pos_maior,
           ROW_NUMBER() OVER (ORDER BY receita ASC) AS pos_menor
    FROM receita_loja
)

-- exibe as 5 lojas com maiores receitas e as 5 lojas com menores receitas utilizando os rankings gerados anteriormente, classificando os registros através de 'CASE' e ordenando o resultado pela receita em ordem decrescente --
SELECT id_loja,
       receita,
       CASE
           WHEN pos_maior <= 5 THEN 'Top 5 maiores'
           ELSE 'Top 5 menores'
       END AS ranking
FROM ranqueado
WHERE pos_maior <= 5 OR pos_menor <= 5
ORDER BY receita DESC;

-- utiliza 'UNION' para combinar duas consultas, retornando as 5 lojas com maior receita e as 5 lojas com menor receita através da soma de 'valor_total' agrupada por loja --
(
  SELECT l.id_loja,
         l.nome_loja,
         SUM(f.valor_total) AS receita,
         'Top 5 maiores' AS ranking
  FROM fato_vendas AS f
  JOIN dim_loja AS l
    ON l.id_loja = f.id_loja
  GROUP BY l.id_loja, l.nome_loja
  ORDER BY receita DESC
  LIMIT 5
)

UNION

(
  SELECT l.id_loja,
         l.nome_loja,
         SUM(f.valor_total) AS receita,
         'Top 5 menores' AS ranking
  FROM fato_vendas AS f
  JOIN dim_loja AS l
    ON l.id_loja = f.id_loja
  GROUP BY l.id_loja, l.nome_loja
  ORDER BY receita ASC
  LIMIT 5
)

ORDER BY ranking, receita DESC;

-- utiliza uma subconsulta com o operador 'ANY' para retornar produtos da subcategoria 'Calçados' cujo custo seja maior que pelo menos um dos custos encontrados na subcategoria 'Livros' --
SELECT nome_produto, custo
FROM dim_produto
WHERE subcategoria = 'Calçados'
	AND custo > ANY (
  		SELECT custo
		FROM dim_produto
		WHERE subcategoria = 'Livros'
	);

-- utiliza uma subconsulta com o operador 'ALL' para retornar produtos da subcategoria 'Calçados' cujo custo seja maior que todos os custos encontrados na subcategoria 'Livros' --
SELECT nome_produto, custo
FROM dim_produto
WHERE subcategoria = 'Calçados'
	AND custo > ALL (
  		SELECT custo
		FROM dim_produto
		WHERE subcategoria = 'Livros'
	);
	
-- 'AVG()'
-- Calcula a média dos valores de uma coluna.

-- Subconsulta
-- Consulta executada dentro de outra consulta para fornecer valores ou critérios de comparação.

-- 'IN'
-- Verifica se um valor existe em uma lista ou conjunto de resultados.

-- 'EXISTS'
-- Verifica se uma subconsulta retorna registros.

-- 'NOT EXISTS'
-- Verifica se uma subconsulta não retorna registros.

-- 'HAVING'
-- Filtra resultados após o agrupamento dos dados.

-- 'WITH'
-- Cria uma expressão de tabela comum (CTE) para reutilizar consultas temporárias.

-- CTE (Common Table Expression)
-- Resultado temporário nomeado que pode ser referenciado em consultas posteriores.

-- 'ROW_NUMBER()'
-- Gera uma numeração sequencial para cada linha do resultado.

-- 'OVER()'
-- Define como funções analíticas serão aplicadas e ordenadas.

-- 'UNION'
-- Combina os resultados de múltiplas consultas removendo registros duplicados.

-- 'ANY'
-- Retorna verdadeiro quando a condição é atendida por pelo menos um valor da subconsulta.

-- 'ALL'
-- Retorna verdadeiro apenas quando a condição é atendida para todos os valores da subconsulta.

-- 'GROUP BY'
-- Agrupa registros para realização de cálculos agregados.

-- 'SUM()'
-- Soma os valores de uma coluna.

-- 'ORDER BY'
-- Ordena os resultados da consulta.

-- 'LIMIT'
-- Limita a quantidade de registros retornados.

-- 'AS'
-- Define apelidos para colunas ou tabelas.