# Aula 01 | Fundamentos de SQL

Nesta aula foram praticados comandos para criação e manipulação de bancos de dados, tabelas e registros utilizando SQL.

## Comandos DDL (Data Definition Language)

Comandos utilizados para criar, alterar e excluir estruturas do banco de dados.

### Comandos estudados

- `CREATE DATABASE`
- `CREATE TABLE`
- `ALTER TABLE`
  - `ADD COLUMN`
  - `MODIFY COLUMN`
  - `RENAME COLUMN`
  - `DROP COLUMN`
- `DROP TABLE`
- `DROP DATABASE`

### Exercícios realizados

- Criação do banco de dados `db_vendas`
- Criação da tabela `tb_clientes`
- Adição da coluna `telefone`
- Alteração do tamanho da coluna `telefone`
- Renomeação da coluna para `telefone_celular`
- Remoção da coluna `telefone_celular`
- Exclusão da tabela `tb_clientes`
- Exclusão do banco de dados `db_vendas`

## Comandos DML (Data Manipulation Language)

Comandos utilizados para inserir, consultar, atualizar e remover registros.

### Comandos estudados

- `INSERT INTO`
- `SELECT`
- `WHERE`
- `ORDER BY`
- `UPDATE`
- `DELETE`

### Exercícios realizados

- Inserção de registros na tabela `tb_clientes`
- Consulta de todos os registros
- Consulta com filtro por estado
- Ordenação de registros por cidade
- Atualização de e-mail de cliente
- Exclusão de registro por identificador (`id_cliente`)

## Ambiente utilizado

- MariaDB
- HeidiSQL

> Os exercícios foram executados em MariaDB utilizando o HeidiSQL. Os comandos estudados possuem alta compatibilidade com MySQL, sendo aplicáveis na grande maioria dos exemplos introdutórios de SQL.
