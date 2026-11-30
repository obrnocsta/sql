-- seleciona o banco de dados 'db_vendas' para executar as consultas nas tabelas desse banco --
USE db_vendas;

-- conta o total de registros 'COUNT(*)' da tabela 'dim_cliente' --
SELECT COUNT(*)
FROM dim_cliente;

-- conta o total de registros 'COUNT(*)' com apelido 'AS' de 'total_clientes_sp' da tabela 'dim_cliente' onde o campo 'estado' é igual '=' ao valor 'SP' --
SELECT COUNT(*) AS 'total_clientes_sp'
FROM dim_cliente
WHERE estado = 'SP';

-- soma todos os valores do campo 'valor_total' usando a função de agregação 'SUM()' com apelido 'AS' de 'receita_total' da tabela 'fato_vendas' --
SELECT SUM(valor_total) AS 'receita_total'
FROM fato_vendas;

-- soma todos os valores do campo 'valor_total' usando 'SUM()', formata o resultado com duas casas decimais através de 'FORMAT()', adiciona o texto 'R$ ' utilizando 'CONCAT()' e exibe com apelido 'AS' de 'receita_total' --
SELECT CONCAT('R$ ', FORMAT(SUM(valor_total), 2, 'pt_BR')) AS 'receita_total'
FROM fato_vendas;

-- soma todos os valores do campo 'valor_total' usando 'SUM()' com apelido 'AS' de 'receita_total' da tabela 'fato_vendas' onde o campo 'status_pedido' é igual '=' ao valor 'Devolvido' --
SELECT SUM(valor_total) AS 'receita_total'
FROM fato_vendas
WHERE status_pedido = 'Devolvido';

-- soma todos os valores do campo 'valor_total' usando 'SUM()' com apelido 'AS' de 'receita_total_2025' da tabela 'fato_vendas' onde o campo 'data_venda' seja maior ou igual '>=' a '2025-01-01' e 'AND' menor '<' que '2026-01-01' --
SELECT SUM(valor_total) AS 'receita_total_2025'
FROM fato_vendas
WHERE data_venda >= '2025-01-01' AND data_venda < '2026-01-01';

-- calcula a média dos valores do campo 'valor_total' usando a função de agregação 'AVG()' com apelido 'AS' de 'ticket_medio' da tabela 'fato_vendas' --
SELECT AVG(valor_total) AS 'ticket_medio'
FROM fato_vendas;

-- calcula a média dos valores do campo 'valor_total' usando 'AVG()', arredonda o resultado para 2 casas decimais através de 'ROUND()' e exibe com apelido 'AS' de 'ticket_medio' --
SELECT ROUND(AVG(valor_total), 2) AS 'ticket_medio'
FROM fato_vendas;

-- retorna o maior valor do campo 'valor_total' utilizando 'MAX()' com apelido 'AS' de 'maior_venda' e o menor valor utilizando 'MIN()' com apelido 'AS' de 'menor_venda' da tabela 'fato_vendas' --
SELECT MAX(valor_total) AS 'maior_venda', MIN(valor_total) AS 'menor_venda'
FROM fato_vendas;

-- conta a quantidade de clientes diferentes 'COUNT(DISTINCT)' no campo 'id_cliente' com apelido 'AS' de 'clientes_compradores' da tabela 'fato_vendas' --
SELECT COUNT(DISTINCT id_cliente) AS 'clientes_compradores'
FROM fato_vendas;

-- agrupa os registros pelo campo 'estado' utilizando 'GROUP BY', conta o total de registros 'COUNT(*)' com apelido 'AS' de 'quantidade_clientes', ordena por 'quantidade_clientes' do maior para o menor 'DESC' e em seguida por 'estado' do menor para o maior 'ASC' retornando apenas os 5 primeiros registros com 'LIMIT' --
SELECT estado, COUNT(*) AS 'quantidade_clientes'
FROM dim_cliente
GROUP BY estado
ORDER BY quantidade_clientes DESC, estado ASC LIMIT 5;

-- agrupa os registros pelo campo 'id_loja' utilizando 'GROUP BY', soma os valores do campo 'valor_total' através de 'SUM()' com apelido 'AS' de 'receita', ordena a receita do maior para o menor 'DESC' e retorna apenas os 5 primeiros registros com 'LIMIT' --
SELECT id_loja, SUM(valor_total) AS 'receita'
FROM fato_vendas
GROUP BY id_loja
ORDER BY receita DESC LIMIT 5;

-- agrupa os registros pelo campo 'estado' utilizando 'GROUP BY', conta o total de registros 'COUNT(*)' com apelido 'AS' de 'quantidade_cliente' da tabela 'dim_cliente' onde o campo 'genero' é igual '=' ao valor 'Feminino' e mantém apenas os grupos com quantidade maior '>' que 15 utilizando 'HAVING' --
SELECT estado, COUNT(*) AS 'quantidade_cliente'
FROM dim_cliente
WHERE genero = 'Feminino'
GROUP BY estado
HAVING COUNT(*) > 15;

-- agrupa os registros pelo campo 'id_loja' utilizando 'GROUP BY', soma os valores do campo 'valor_total' através de 'SUM()', formata o resultado para moeda com 'FORMAT()' e 'CONCAT()', exibe com apelido 'AS' de 'receita' e mantém apenas as lojas cuja soma das vendas seja maior '>' que 300000 utilizando 'HAVING' --
SELECT id_loja, CONCAT('R$ ', FORMAT(SUM(valor_total), 2, 'pt_BR')) AS 'receita'
FROM fato_vendas
GROUP BY id_loja
HAVING SUM(valor_total) > 300000;

-- agrupa os registros pelo campo 'id_loja' utilizando 'GROUP BY', soma os valores do campo 'valor_total' através de 'SUM()', formata o resultado manualmente utilizando 'FORMAT()' e múltiplas funções 'REPLACE()' para trocar os separadores de milhar e decimal, exibe com apelido 'AS' de 'receita' e mantém apenas as lojas cuja soma das vendas seja maior '>' que 300000 utilizando 'HAVING' --
SELECT id_loja,
CONCAT('R$ ', REPLACE(REPLACE(REPLACE(FORMAT(SUM(valor_total),2),'.', '@'), ',','.'),'@',',')) as receita
FROM fato_vendas
GROUP BY id_loja
HAVING SUM(valor_total) > 300000;

-- a vantagem desta abordagem é que ela funciona em versões do MySQL que não suportam o parâmetro de localização 'pt_BR' da função 'FORMAT()'; entretanto, a consulta fica mais complexa e menos legível do que utilizar diretamente 'FORMAT(valor, 2, ''pt_BR'')' --

-- seleciona o campo 'id_produto' e o campo 'data_venda' formatado pela função 'DATE_FORMAT()' no padrão 'dia/mês/ano' '%d/%m/%Y' da tabela 'fato_vendas' com limite 'LIMIT' de 5 registros --
SELECT id_produto, DATE_FORMAT(data_venda, '%d/%m/%Y') AS data_venda
FROM fato_vendas
LIMIT 5;
