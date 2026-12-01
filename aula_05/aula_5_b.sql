-- seleciona o banco de dados 'db_vendas' para executar as consultas nas tabelas desse banco --
USE db_vendas;

-- substitui valores nulos através da função 'COALESCE()', retornando o nome do cliente ou o texto 'Não Identificação', realiza um 'LEFT JOIN' entre as tabelas 'fato_vendas' e 'dim_cliente' e exibe apenas registros sem cliente correspondente onde 'c.id_cliente IS NULL' --
SELECT f.id_venda, COALESCE(c.nome, 'Não Identificação') AS 'cliente'
FROM fato_vendas AS f
LEFT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
WHERE c.id_cliente IS NULL;

-- substitui valores nulos através da função 'IFNULL()', retornando o nome do cliente ou o texto 'Não Identificação', realiza um 'LEFT JOIN' entre as tabelas 'fato_vendas' e 'dim_cliente' e exibe apenas registros sem cliente correspondente onde 'c.id_cliente IS NULL' --
SELECT f.id_venda, IFNULL(c.nome, 'Não Identificação') AS 'cliente'
FROM fato_vendas AS f
LEFT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
WHERE c.id_cliente IS NULL;

-- une as tabelas 'fato_vendas', 'dim_loja', 'dim_cliente' e 'dim_produto' utilizando 'INNER JOIN' para exibir informações da venda, loja, cliente e produto relacionados --
SELECT f.id_venda, f.valor_total, l.nome_loja, c.nome, p.nome_produto
FROM fato_vendas AS f
INNER JOIN dim_loja AS l ON f.id_loja = l.id_loja
INNER JOIN dim_cliente AS c ON f.id_cliente = c.id_cliente
INNER JOIN dim_produto AS p ON f.id_produto = p.id_produto;

-- agrupa os registros pelo campo 'canal' utilizando 'GROUP BY' e soma os valores do campo 'valor_total' através da função 'SUM()' com apelido 'AS' de 'receita' --
SELECT l.canal, SUM(f.valor_total) AS receita
FROM fato_vendas AS f
INNER JOIN dim_loja AS l ON f.id_loja = l.id_loja
GROUP BY l.canal;

-- agrupa os registros pelo campo 'canal' utilizando 'GROUP BY', conta o total de vendas com 'COUNT(*)', soma a receita através de 'SUM()' e calcula o ticket médio usando 'AVG()' arredondado por 'ROUND()' para 2 casas decimais --
SELECT l.canal,
       COUNT(*) AS qtd_vendas,
       SUM(f.valor_total) AS receita,
       ROUND(AVG(f.valor_total), 2) AS ticket_medio
FROM fato_vendas AS f
INNER JOIN dim_loja AS l ON f.id_loja = l.id_loja
GROUP BY l.canal;

-- agrupa os registros pelo campo 'regiao' utilizando 'GROUP BY', conta o total de vendas com 'COUNT(*)', soma a receita através de 'SUM()' e calcula o ticket médio usando 'AVG()' arredondado por 'ROUND()', ordenando a receita do maior para o menor através de 'ORDER BY DESC' --
SELECT l.regiao,
       COUNT(*) AS qtd_vendas,
       SUM(f.valor_total) AS receita,
       ROUND(AVG(f.valor_total), 2) AS ticket_medio
FROM fato_vendas AS f
INNER JOIN dim_loja AS l ON f.id_loja = l.id_loja
GROUP BY l.regiao
ORDER BY receita DESC;

-- agrupa os registros pela 'subcategoria' utilizando 'GROUP BY', soma a quantidade vendida através de 'SUM()' e conta a quantidade de produtos diferentes usando 'COUNT(DISTINCT)', ordenando as subcategorias mais vendidas através de 'ORDER BY DESC' --
SELECT p.subcategoria,
       SUM(f.quantidade) AS unidades_vendidas,
       COUNT(DISTINCT p.id_produto) AS produtos_diferentes
FROM fato_vendas AS f
INNER JOIN dim_produto AS p ON f.id_produto = p.id_produto
GROUP BY p.subcategoria
ORDER BY unidades_vendidas DESC;

-- agrupa os registros por produto utilizando 'GROUP BY', soma as quantidades vendidas através de 'SUM()', ordena do maior para o menor com 'ORDER BY DESC' e retorna apenas os 5 produtos mais vendidos usando 'LIMIT' --
SELECT p.nome_produto,
       SUM(f.quantidade) AS unidades
FROM fato_vendas AS f
INNER JOIN dim_produto AS p ON f.id_produto = p.id_produto
GROUP BY p.id_produto, p.nome_produto
ORDER BY unidades DESC
LIMIT 5;

-- agrupa os registros por cliente utilizando 'GROUP BY', soma o valor gasto através de 'SUM()', ordena do maior para o menor com 'ORDER BY DESC' e retorna os 5 clientes com maior gasto total utilizando 'LIMIT' --
SELECT c.nome,
       c.genero,
       SUM(f.valor_total) AS gasto_total
FROM fato_vendas AS f
INNER JOIN dim_cliente AS c ON f.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome
ORDER BY gasto_total DESC
LIMIT 5;

-- exibe as vendas realizadas pelo cliente 'Brenda Cassiano', unindo as tabelas através de 'INNER JOIN' e ordenando os resultados pelo identificador do cliente utilizando 'ORDER BY' --
SELECT f.id_venda,
       f.valor_total,
       f.id_cliente,
       c.nome,
       p.nome_produto
FROM fato_vendas AS f
INNER JOIN dim_cliente AS c ON f.id_cliente = c.id_cliente
INNER JOIN dim_produto AS p ON f.id_produto = p.id_produto
WHERE c.nome = 'Brenda Cassiano'
ORDER BY f.id_cliente;

-- agrupa os registros por cliente utilizando 'GROUP BY', conta a quantidade de compras através de 'COUNT(*)', mantém apenas clientes com mais de 40 compras utilizando 'HAVING' e ordena do maior para o menor através de 'ORDER BY DESC' --
SELECT c.nome,
       COUNT(*) AS compras
FROM fato_vendas AS f
INNER JOIN dim_cliente AS c ON f.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome
HAVING COUNT(*) > 40
ORDER BY compras DESC;

-- agrupa os registros pelo campo 'ano' da tabela 'dim_calendario' utilizando 'GROUP BY', soma a receita através de 'SUM()' e ordena os anos em ordem crescente utilizando 'ORDER BY' --
SELECT d.ano,
       SUM(f.valor_total) AS receita
FROM fato_vendas AS f
INNER JOIN dim_calendario AS d ON f.id_data = d.id_data
GROUP BY d.ano
ORDER BY d.ano;

-- agrupa os registros pelos campos 'regiao' e 'canal' utilizando 'GROUP BY' e soma os valores do campo 'valor_total' através da função 'SUM()' com apelido 'AS' de 'receita' --
SELECT l.regiao,
       l.canal,
       SUM(f.valor_total) AS receita
FROM fato_vendas AS f
INNER JOIN dim_loja AS l
ON f.id_loja = l.id_loja
GROUP BY l.regiao, l.canal;

-- 'COALESCE()'
-- Retorna o primeiro valor não nulo da lista informada.

-- 'IFNULL()'
-- Retorna um valor alternativo quando o valor analisado for nulo.

-- 'INNER JOIN'
-- Retorna apenas registros com correspondência entre as tabelas relacionadas.

-- 'LEFT JOIN'
-- Retorna todos os registros da tabela da esquerda e os correspondentes da tabela da direita.

-- 'SUM()'
-- Soma os valores de uma coluna.

-- 'AVG()'
-- Calcula a média dos valores.

-- 'ROUND()'
-- Arredonda um número para a quantidade de casas decimais informada.

-- 'COUNT(*)'
-- Conta a quantidade total de registros.

-- 'COUNT(DISTINCT)'
-- Conta apenas valores diferentes, ignorando duplicidades.

-- 'GROUP BY'
-- Agrupa registros para permitir cálculos agregados.

-- 'ORDER BY'
-- Ordena o resultado da consulta.

-- 'DESC'
-- Ordena do maior para o menor.

-- 'ASC'
-- Ordena do menor para o maior.

-- 'WHERE'
-- Filtra registros antes do agrupamento.

-- 'HAVING'
-- Filtra grupos após o agrupamento.

-- 'LIMIT'
-- Limita a quantidade de registros retornados.

-- 'AS'
-- Define um apelido para colunas ou tabelas.