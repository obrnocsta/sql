-- crie o 'banco de dados' 'db_vendas' --
CREATE DATABASE db_vendas;
-- use o banco de dados 'db_vendas' --
USE db_vendas;

-- mostre as tabelas existentes --
SHOW TABLES;

-- crie a tabela 'tb_clientes' com os 'campos' e seus 'tipos' --
CREATE TABLE tb_clientes (
	id_cliente INT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(100) NOT NULL,
	email VARCHAR(120),
	cidade VARCHAR(60),
	estado VARCHAR(2),
	data_cadastro DATE
);

-- insira dentro de 'tb_cliente' nos 'campos' os 'valores' --
INSERT INTO tb_clientes (nome, email, cidade, estado, data_cadastro) 
VALUES 
	('Carla Mendes', 'carla.mendes@email.com', 'Belo Horizonte', 'MG', '2024-02-20'), 
	('Diego Ramos', 'diego.ramos@email.com', 'Curitiba', 'PR', '2024-03-08'), 
	('Elisa Prado', 'elisa.prado@email.com', 'São Paulo', 'SP', '2024-03-25'),
	('Fábio Nunes', 'fabio.nunes@email.com', 'Salvador', 'BA', '2024-04-10'),
	('Giovana Reis', 'giovana.reis@email.com', 'Recife', 'PE', '2024-05-02');
 
-- selecione tudo de 'tb_clientes' --
SELECT *
FROM tb_clientes;

-- selecione os campos '...' de 'tb_clientes' onde o 'campo' é '...' --
SELECT nome, cidade 
FROM tb_clientes 
WHERE estado = 'PE';

-- selecione tudo de 'tb_clientes' e ordene por 'campo' de forma 'descendente' --
SELECT * 
FROM tb_clientes 
ORDER BY cidade DESC;

-- atualize 'tb_clientes' e ddefina o 'campo' como 'valor' onde 'id' é 'valor' --
UPDATE tb_clientes SET email = 'bruno.lima@email.com' 
WHERE id_cliente = 2;

-- deletar tudo de 'tb_clientes' onde 'id' é 'valor' --
DELETE 
FROM tb_clientes 
WHERE id_cliente = 2;

-- adiciona uma nova coluna 'telefone' do tipo 'VARCHAR(20)' na tabela 'tb_clientes' utilizando 'ALTER TABLE' e 'ADD COLUMN' --
ALTER TABLE tb_clientes ADD COLUMN telefone VARCHAR(20);

-- confere --
SELECT * 
FROM tb_clientes;

-- altera o tamanho da coluna 'telefone' para 'VARCHAR(25)' na tabela 'tb_clientes' utilizando 'ALTER TABLE' e 'MODIFY COLUMN' --
ALTER TABLE tb_clientes MODIFY COLUMN telefone VARCHAR(25);

-- confere --
DESCRIBE tb_clientes;

-- renomeia a coluna 'telefone' para 'telefone_celular' na tabela 'tb_clientes' utilizando 'ALTER TABLE' e 'RENAME COLUMN' --
ALTER TABLE tb_clientes RENAME COLUMN telefone TO telefone_celular;

-- confere --
SELECT * 
FROM tb_clientes;

-- remove a coluna 'telefone_celular' da tabela 'tb_clientes' utilizando 'ALTER TABLE' e 'DROP COLUMN' --
ALTER TABLE tb_clientes DROP COLUMN telefone_celular;

-- confere --
SELECT * 
FROM tb_clientes;

DESCRIBE tb_clientes;

-- exclui a tabela 'tb_clientes' do banco de dados utilizando 'DROP TABLE' --
DROP TABLE tb_clientes;

-- confere --
SHOW TABLES;

-- exclui o banco de dados 'db_vendas' utilizando 'DROP DATABASE' --
DROP DATABASE db_vendas;
