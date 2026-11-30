-- seleciona o banco de dados --
USE db_vendas;

-- lista todas as tabelas do banco de dados --
SHOW TABLES;

-- exibe a estrutura/características de uma tabela
DESCRIBE dim_loja;

-- seleciona tudo da talela 'dim_loja' --
SELECT * 
FROM dim_loja;

-- seleciona campos 'nome_loja' e 'cidade' da tabela 'dim_loja' --
SELECT nome_loja, cidade 
FROM dim_loja;

-- seleciona tudo da tabela 'dim_loja' onde campo 'cidade' é igual a 'valor' --
SELECT * 
FROM dim_loja 
WHERE cidade = 'são paulo';

-- retorna informações sobre uso de acentos e caracteres do banco de dados 'utf8mb4_uca1400_ai_ci' --
SELECT @@collation_database;

-- seleciona tudo da tabela 'dim_loja' onde campo 'cidade' é igual a 'valor' ordenado pelo campo 'canal' do menor para o maior 'ASC' --
SELECT * 
FROM dim_loja 
WHERE cidade = 'são paulo' 
ORDER BY canal 
ASC;

-- seleciona tudo da tabela 'dim_loja' onde campo 'cidade' é igual a 'valor' ordenado pelo campo 'canal' do maior para o menor DESC' --
SELECT * 
FROM dim_loja 
WHERE cidade = 'são paulo' 
ORDER BY canal 
DESC;

-- seleciona tudo da tabela 'fato_vendas' com 'limite' de 5 registros --
SELECT * 
FROM fato_vendas 
LIMIT 5;

-- descreve as características da tabela 'dim_produto' --
DESCRIBE dim_produto;

-- seleciona e exibe campos 'nome_produto', 'custo', e 'custo + 10' apelidado como 'custo_mais_dez' da tabela 'dim_produto' onde a soma do campo 'custo' + '10' sendo maior que '500' limitado a '50' registros --
SELECT nome_produto, custo, custo + 10 AS custo_mais_dez 
FROM dim_produto 
WHERE (custo + 10) > 500 
LIMIT 50;

-- seleciona os campos 'id_venda', 'quantidade', 'quantidade' com apelido 'AS' de 'divisao', 'quantidade' dividido 'DIV' por 2 com apelido 'AS' de 'divisao_inteira', o resto da divisão do campo 'quantidade' com 2 com apelido 'AS' de 'resto' da tabela 'fato_vendas' com limite 'LIMIT' de 5 registros --
SELECT id_venda, quantidade, quantidade / 2 AS divisao, quantidade DIV 2 AS divisao_inteira, quantidade % 2 AS resto 
FROM fato_vendas 
LIMIT 5;

-- seleciona os campos 'nome_loja' e 'canal' da tabela 'dim_loja' onde o campo 'canal' é diferente '<>' do valor 'Física' -- 
SELECT nome_loja, canal
FROM dim_loja
WHERE canal <> 'Física';

-- seleciona tudo da tabela 'dim_cliente' onde o campo 'estado' é igual ao valor 'SP' e 'AND' o campo 'genero' é igual ao valor 'Feminino' -- 
SELECT * 
FROM dim_cliente
WHERE estado = 'SP' AND genero = 'Feminino';

-- seleciona tudo da tabela 'dim_cliente' onde o campo 'estado' é igual ao valor 'SP' ou 'OR' o campo 'estado' é igual ao valor 'RJ' -- 
SELECT * 
FROM dim_cliente
WHERE estado = 'SP' OR estado = 'RJ';

-- seleciona tudo da tabela 'dim_cliente' onde o campo 'estado' não 'NOT' é igual ao valor 'SP' -- 
SELECT * 
FROM dim_cliente
WHERE NOT estado = 'SP';

-- seleciona tudo da tabela 'dim_cliente' onde o campo 'estado' é igual ao valor 'SP' ou 'OR' o campor 'estado' é igual ao valor 'RJ' e 'AND' o campo 'genero' é igual ao valor 'Feminino' ordenado por 'ORDER BY' campor 'nome' -- 
SELECT * 
FROM dim_cliente
WHERE (estado = 'SP' OR estado = 'RJ') AND genero = 'Feminino'
ORDER BY nome;

-- conta o total de registros 'COUNT(*)' com apelido 'AS' de 'total_encontrado' da tabela 'dim_cliente' onde o campo 'estado' é igual ao valor 'SP' ou 'OR' o campo 'estado' é igual ao valor 'RJ' e 'AND' o campo 'genero' é igual ao valor 'Feminino' ordenado por 'ORDER BY' campo 'nome' --
SELECT COUNT(*) AS 'total_encontrado'
FROM dim_cliente
WHERE (estado = 'SP' OR estado = 'RJ') AND genero = 'Feminino'
ORDER BY nome;

-- seleciona tudo da tabela 'dim_cliente' onde o campo 'id_cliente' esteja dentro da lista 'IN' de valores '1, 3, 5, 10' --
SELECT * 
FROM dim_cliente 
WHERE id_cliente IN (1, 3, 5, 10);

-- seleciona tudo da tabela 'dim_cliente' onde o campo 'data_nascimento' esteja entre 'BETWEEN' os valores '1900-01-01' e 'AND' '2000-12-31' --
SELECT * 
FROM dim_cliente 
WHERE data_nascimento BETWEEN '1900-01-01' AND '2000-12-31';

-- seleciona os campos 'nome_loja' e 'estado' da tabela 'dim_loja' onde o campo 'estado' não esteja na lista 'NOT IN' de valores 'SP', 'RJ', 'MG' -- 
SELECT nome_loja, estado
FROM dim_loja
WHERE estado NOT IN ('SP', 'RJ', 'MG');

-- seleciona os campos 'id_venda', 'id_cliente' e 'valor_total' da tabela 'fato_vendas' onde o campo 'id_cliente' é nulo 'IS NULL' com limite 'LIMIT' de 5 registros -- 
SELECT id_venda, id_cliente, valor_total
FROM fato_vendas
WHERE id_cliente IS NULL
LIMIT 5;

-- seleciona os campos 'id_venda' e 'id_cliente' da tabela 'fato_vendas' onde o campo 'id_cliente' é igual '=' a 'NULL'--
SELECT id_venda, id_cliente
FROM fato_vendas
WHERE id_cliente = NULL;
-- '= NULL' não retorna nenhum registro porque 'NULL' representa ausência de valor/desconhecido e não pode ser comparado com '='; para filtrar nulos, o correto é usar 'IS NULL' --

-- seleciona o campo 'nome' da tabela 'dim_cliente' onde o campo 'nome' comece com 'Ma' usando o operador 'LIKE' e o curinga '%' no final -- 
SELECT nome
FROM dim_cliente
WHERE nome LIKE 'Ma%';

-- seleciona o campo 'nome' da tabela 'dim_cliente' onde o campo 'nome' contenha 'Ma' em qualquer posição usando o operador 'LIKE' e o curinga '%' antes e depois -- 
SELECT nome
FROM dim_cliente
WHERE nome LIKE '%Ma%';

-- seleciona o campo 'nome' da tabela 'dim_cliente' onde o campo 'nome' termine com 'Ma' usando o operador 'LIKE' e o curinga '%' no início -- 
SELECT nome
FROM dim_cliente
WHERE nome LIKE '%Ma';

-- seleciona os campos 'nome_loja' e 'estado' da tabela 'dim_loja' onde o campo 'estado' pareça 'LIKE' com 'S' seguido de apenas um caractere qualquer '_' -- 
SELECT nome_loja, estado
FROM dim_loja
WHERE estado LIKE 'S_';

-- seleciona os campos 'nome' e 'telefone' da tabela 'dim_cliente' onde o campo 'telefone' pareça 'LIKE' com o início '(' seguido de qualquer texto '%' com limite 'LIMIT' de 5 registros --
SELECT nome, telefone
FROM dim_cliente
WHERE telefone LIKE '(%'
LIMIT 5;

-- Desafio 1: liste nome_produto e custo dos produtos da subcategoria 'Calçados' com custo entre 100 e 300, do mais barato para o mais caro. --
DESCRIBE dim_produto;

SELECT  nome_produto, custo, subcategoria
FROM dim_produto
WHERE subcategoria = 'Calçados' AND custo BETWEEN 100 AND 300;

-- Desafio 2: liste nome e estado das clientes (gênero Feminino) de SP ou do RJ. Mostre só as 10 primeiras, em ordem alfabética. --
DESCRIBE dim_cliente;

SELECT nome, estado
FROM dim_cliente
WHERE genero = 'Feminino' AND estado IN ('SP', 'RJ') LIMIT 10;
