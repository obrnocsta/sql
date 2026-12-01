-- seleciona o banco de dados 'db_vendas' para executar consultas e alterações nas tabelas desse banco --
USE db_vendas;

-- exibe a estrutura da tabela 'fato_vendas' utilizando 'DESCRIBE', mostrando informações como nome das colunas, tipo de dados, chaves e valores nulos permitidos --
DESCRIBE fato_vendas;

-- une as tabelas 'fato_vendas' e 'dim_loja' utilizando 'INNER JOIN', retornando apenas registros com correspondência entre as tabelas através dos campos 'id_loja', exibindo as colunas 'id_venda', 'valor_total' e 'nome_loja' e limitando o resultado a 10 registros com 'LIMIT' --
SELECT fato_vendas.id_venda,
       fato_vendas.valor_total,
       dim_loja.nome_loja
FROM fato_vendas
INNER JOIN dim_loja
ON fato_vendas.id_loja = dim_loja.id_loja
LIMIT 10;

-- utiliza apelidos 'AS' para simplificar a escrita das tabelas, une as tabelas 'fato_vendas' e 'dim_loja' através de 'INNER JOIN' e retorna os 10 primeiros registros utilizando 'LIMIT' --
SELECT f.id_venda,
       f.valor_total,
       l.nome_loja
FROM fato_vendas AS f
INNER JOIN dim_loja AS l
ON f.id_loja = l.id_loja
LIMIT 10;

-- une as tabelas 'fato_vendas' e 'dim_cliente' utilizando 'INNER JOIN', retornando apenas registros com correspondência entre as tabelas através do campo 'id_cliente' e limitando o resultado a 10 registros utilizando 'LIMIT' --
SELECT f.id_venda,
       f.valor_total,
       c.nome
FROM fato_vendas AS f
INNER JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
LIMIT 10;

-- une as tabelas 'fato_vendas' e 'dim_loja' utilizando 'INNER JOIN', filtra apenas registros onde o campo 'canal' seja igual '=' ao valor 'Online' através de 'WHERE' e retorna os 10 primeiros registros utilizando 'LIMIT' --
SELECT f.id_venda,
       f.valor_total,
       l.nome_loja
FROM fato_vendas AS f
INNER JOIN dim_loja AS l
ON f.id_loja = l.id_loja
WHERE l.canal = 'Online'
LIMIT 10;

-- une as tabelas 'fato_vendas' e 'dim_cliente' utilizando 'LEFT JOIN', retornando todos os registros da tabela da esquerda e os registros correspondentes da tabela da direita, limitando o resultado a 10 registros utilizando 'LIMIT' --
SELECT f.id_venda,
       f.valor_total,
       c.nome
FROM fato_vendas AS f
LEFT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
LIMIT 10;

-- une as tabelas 'fato_vendas' e 'dim_cliente' utilizando 'LEFT JOIN', mantém apenas registros que possuem correspondência na tabela 'dim_cliente' através da condição 'IS NOT NULL' e retorna os 10 primeiros registros utilizando 'LIMIT' --
SELECT f.id_venda,
       f.valor_total,
       c.nome
FROM fato_vendas AS f
LEFT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
WHERE c.id_cliente IS NOT NULL
LIMIT 10;

-- une as tabelas 'fato_vendas' e 'dim_cliente' utilizando 'RIGHT JOIN', retornando todos os registros da tabela da direita e os registros correspondentes da tabela da esquerda, limitando o resultado a 10 registros utilizando 'LIMIT' --
SELECT f.id_venda,
       f.valor_total,
       c.nome
FROM fato_vendas AS f
RIGHT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
LIMIT 10;

-- simula um 'FULL JOIN' no MySQL utilizando a combinação de 'LEFT JOIN', 'RIGHT JOIN' e 'UNION', retornando registros sem correspondência entre as tabelas 'fato_vendas' e 'dim_cliente' --
SELECT f.id_venda,
       f.valor_total,
       c.nome
FROM fato_vendas AS f
LEFT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
WHERE f.id_venda IS NULL

UNION

SELECT f.id_venda,
       f.valor_total,
       c.nome
FROM fato_vendas AS f
RIGHT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
WHERE c.id_cliente IS NULL;

-- simula um 'FULL JOIN' no MySQL utilizando 'LEFT JOIN', 'RIGHT JOIN' e 'UNION', retornando apenas registros que não possuem correspondência entre as tabelas através das condições 'c.id_cliente IS NULL' e 'f.id_venda IS NULL' --
SELECT f.id_venda,
       f.valor_total,
       c.nome
FROM fato_vendas AS f
LEFT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
WHERE c.id_cliente IS NULL

UNION

SELECT f.id_venda,
       f.valor_total,
       c.nome
FROM fato_vendas AS f
RIGHT JOIN dim_cliente AS c
ON f.id_cliente = c.id_cliente
WHERE f.id_venda IS NULL;


-- 'DESCRIBE'
-- Exibe a estrutura da tabela, incluindo colunas, tipos de dados e chaves.

-- 'INNER JOIN'
-- Retorna apenas registros que possuem correspondência em ambas as tabelas.

-- 'LEFT JOIN'
-- Retorna todos os registros da tabela da esquerda e os correspondentes da direita.

-- 'RIGHT JOIN'
-- Retorna todos os registros da tabela da direita e os correspondentes da esquerda.

-- 'UNION'
-- Combina os resultados de duas consultas removendo registros duplicados.

-- 'ON'
-- Define a condição de relacionamento entre as tabelas.

-- 'WHERE'
-- Filtra registros antes da exibição do resultado.

-- 'IS NULL'
-- Retorna apenas valores nulos.

-- 'IS NOT NULL'
-- Retorna apenas valores que não são nulos.

-- 'AS'
-- Define apelidos para tabelas ou colunas.

-- 'LIMIT'
-- Limita a quantidade de registros retornados.