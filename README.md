# Estudos de SQL

Repositório com aulas, exercícios e laboratórios práticos desenvolvidos durante meus estudos de SQL para análise de dados.

O objetivo é consolidar os principais conceitos de consulta, manipulação e análise de dados utilizando bancos relacionais.

## Conteúdo estudado

### DDL (Data Definition Language)

Comandos utilizados para criar e alterar estruturas do banco de dados.

- `CREATE DATABASE`
- `CREATE TABLE`
- `ALTER TABLE`
- `DROP TABLE`
- `DROP DATABASE`

### DML (Data Manipulation Language)

Comandos utilizados para inserir, atualizar e remover registros.

- `INSERT INTO`
- `UPDATE`
- `DELETE`

### DQL (Data Query Language)

Comandos utilizados para consultar e analisar dados.

- `SELECT`
- `WHERE`
- `ORDER BY`
- `LIMIT`
- `AS`
- `DESCRIBE`

### Operadores e filtros

- `=`
- `<>`
- `AND`
- `OR`
- `NOT`
- `IN`
- `NOT IN`
- `BETWEEN`
- `LIKE`
- `IS NULL`

### Funções de agregação

- `COUNT()`
- `COUNT(DISTINCT)`
- `SUM()`
- `AVG()`
- `MIN()`
- `MAX()`
- `ROUND()`

### Agrupamento e análise

- `GROUP BY`
- `HAVING`

### Formatação de resultados

- `CONCAT()`
- `FORMAT()`
- `REPLACE()`
- `DATE_FORMAT()`

## Exercícios realizados

### Aula 01 | Fundamentos de SQL

- Criação de bancos e tabelas
- Inserção de registros
- Consultas básicas
- Atualização e exclusão de dados
- Alteração da estrutura de tabelas

### Aula 02 e 03 | Consultas e Filtros

- Filtros com múltiplas condições
- Operadores lógicos
- Pesquisa com `LIKE`
- Tratamento de valores nulos
- Operações matemáticas em consultas

### Aula 04 | Agregações e Agrupamentos

- Contagens e somatórios
- Cálculo de médias
- Agrupamento de dados
- Indicadores de negócio
- Formatação de datas e valores monetários

### Lab SQL 01 | GenSocial

- Consultas em uma base de rede social
- Filtros por gênero e data
- Contagem de registros
- Soma e média de métricas
- Agrupamento por categoria
- Resolução completa do laboratório (8/8 tarefas)

## Ambiente utilizado

- MariaDB
- HeidiSQL

> Os exercícios foram executados em MariaDB utilizando o HeidiSQL. Os comandos estudados possuem alta compatibilidade com MySQL, sendo aplicáveis na grande maioria dos cenários de estudo, análise e manipulação de dados.

## Próximos tópicos

- `JOINs` (`INNER`, `LEFT`, `RIGHT`)
- Relacionamento entre tabelas
- Subconsultas
- Views
- Funções de janela
- Projetos de análise de dados com SQL
