-- seleciona o banco de dados 'db_vendas' para executar as consultas nas tabelas desse banco --
USE db_vendas;

-- exibe as colunas 'id_venda' e 'valor_total' da tabela 'fato_vendas', limitando o resultado aos primeiros 10 registros através de 'LIMIT' --
SELECT
	id_venda,
	valor_total
FROM fato_vendas
LIMIT 10;

-- classifica as vendas em faixas de valor utilizando a estrutura condicional 'CASE', retornando 'Alto Valor' para vendas maiores ou iguais a 1000, 'Médio Valor' para vendas maiores ou iguais a 200 e 'Normal' para os demais casos, criando a coluna 'faixa_valor' através de 'AS' --
SELECT id_venda, valor_total,
	CASE
		WHEN valor_total >= 1000 THEN 'Alto Valor'
		WHEN valor_total >= 200 THEN 'Médio Valor'
		ELSE 'Normal'
	END AS faixa_valor
FROM fato_vendas
LIMIT 10;

-- classifica os pedidos utilizando a estrutura condicional 'CASE', avaliando simultaneamente os campos 'status_pedido' e 'valor_total' através do operador lógico 'AND', gerando categorias para devoluções e vendas mantidas --
SELECT id_venda, status_pedido, valor_total,
	CASE
		WHEN status_pedido = 'Devolvido' AND valor_total >= 1000 THEN 'Devolução grande'
		WHEN status_pedido = 'Devolvido' THEN 'Devolução'
		ELSE 'Venda mantida'
	END AS situacao
FROM fato_vendas
LIMIT 10;

-- classifica os canais de venda utilizando a estrutura condicional simples 'CASE', agrupando os canais 'Online' e 'App' como 'Digital' e o canal 'Física' como 'Presencial', criando a coluna 'tipo_venda' através de 'AS' --
SELECT nome_loja, canal,
	CASE canal
		WHEN 'Online' THEN 'Digital'
		WHEN 'App' THEN 'Digital'
		WHEN 'Física' THEN 'Presencial'
	END AS tipo_venda
FROM dim_loja;

-- classifica os canais de venda utilizando a estrutura condicional 'CASE' e o operador 'IN', agrupando canais digitais e presenciais na coluna 'tipo_venda' criada através de 'AS' --
SELECT nome_loja, canal,
	CASE
		WHEN canal IN ('Online', 'App') THEN 'Digital'
		ELSE 'Presencial'
	END AS tipo_venda
FROM dim_loja;

-- utiliza a função condicional 'IF()' para identificar vendas de alto valor, retornando 'Alto Valor' para valores maiores ou iguais a 1000 e 'Normal' para os demais casos, criando a coluna 'faixa_valor' através de 'AS' --
SELECT id_venda, valor_total,
	IF(valor_total >= 1000, 'Alto Valor', 'Normal') AS faixa_valor
FROM fato_vendas
LIMIT 10;

-- utiliza a função 'IFNULL()' para substituir valores nulos de 'id_cliente' por zero, criando a coluna 'id_cliente_ou_zero' através de 'AS', ordenando os resultados por 'id_cliente' em ordem crescente através de 'ORDER BY' --
SELECT id_venda, IFNULL(id_cliente, 0) AS id_cliente_ou_zero
FROM fato_vendas
ORDER BY id_cliente
LIMIT 10;

-- utiliza uma estrutura 'CASE' aninhada para classificar pedidos entregues de acordo com o valor da venda, retornando classificações diferentes para pedidos entregues de alto valor, valor normal ou devolvidos --
SELECT id_venda, status_pedido, valor_total,
	CASE
		WHEN status_pedido = 'Entregue' THEN
			CASE
				WHEN valor_total >= 1000 THEN 'Entregue - alto valor'
				ELSE 'Entregue - valor normal'
			END
		ELSE 'Devolvido'
	END AS classificacao
FROM fato_vendas
LIMIT 10;

-- ordena os registros da tabela 'dim_loja' utilizando uma ordenação personalizada através de 'CASE' dentro de 'ORDER BY', exibindo primeiro os canais 'Online', depois 'App' e por último os demais canais, utilizando 'nome_loja' como critério secundário de ordenação --
SELECT nome_loja, canal
FROM dim_loja
ORDER BY CASE canal
				WHEN 'Online' THEN 1
				WHEN 'App' THEN 2
				ELSE 3
		 END,
		 nome_loja
LIMIT 6;

-- 'CASE'
-- Cria regras condicionais semelhantes ao IF/ELSE de linguagens de programação.

-- 'WHEN'
-- Define uma condição a ser avaliada dentro do CASE.

-- 'THEN'
-- Define o valor retornado quando a condição for verdadeira.

-- 'ELSE'
-- Define o valor retornado quando nenhuma condição for atendida.

-- 'END'
-- Finaliza a estrutura CASE.

-- 'IF()'
-- Retorna um valor se a condição for verdadeira e outro se for falsa.

-- 'IFNULL()'
-- Substitui valores nulos por um valor informado.

-- 'IN'
-- Verifica se um valor pertence a uma lista de opções.

-- 'AND'
-- Exige que todas as condições sejam verdadeiras.

-- 'ORDER BY'
-- Ordena os resultados da consulta.

-- 'AS'
-- Define apelidos para colunas ou tabelas.

-- 'LIMIT'
-- Limita a quantidade de registros retornados.