# Aulas 02 e 03 | Consultas, Filtros e Operadores SQL

Nesta aula foram praticadas consultas em tabelas existentes, aplicação de filtros, ordenação de resultados, operadores lógicos e pesquisa de dados utilizando diferentes condições.

## Comandos DQL (Data Query Language)

Comandos utilizados para consulta de dados.

### Comandos estudados

- `SELECT`
- `FROM`
- `WHERE`
- `ORDER BY`
- `LIMIT`
- `AS`
- `COUNT(*)`
- `DESCRIBE`
- `SHOW TABLES`

### Exercícios realizados

- Consulta de todos os registros de tabelas
- Consulta de campos específicos
- Filtros por cidade, estado, gênero e data
- Ordenação crescente (`ASC`) e decrescente (`DESC`)
- Limitação da quantidade de registros retornados
- Criação de colunas calculadas utilizando apelidos (`AS`)
- Contagem de registros com `COUNT(*)`
- Consulta da estrutura de tabelas com `DESCRIBE`

## Operadores e Condições

Operadores utilizados para comparação e filtragem de dados.

### Operadores estudados

- `=`
- `<>`
- `AND`
- `OR`
- `NOT`
- `IN`
- `NOT IN`
- `BETWEEN`
- `IS NULL`

### Exercícios realizados

- Filtrar clientes por estado e gênero
- Filtrar registros utilizando múltiplas condições
- Filtrar valores presentes em listas
- Filtrar intervalos de datas
- Filtrar registros nulos
- Comparar diferentes formas de realizar filtros

## Pesquisa de Texto

Comandos utilizados para localizar padrões em textos.

### Comandos estudados

- `LIKE`
- `%`
- `_`

### Exercícios realizados

- Buscar nomes iniciados por um texto
- Buscar nomes contendo um texto
- Buscar nomes terminados por um texto
- Buscar estados seguindo um padrão específico
- Buscar telefones com formato determinado

## Operações Matemáticas

Operações aplicadas diretamente durante a consulta.

### Comandos estudados

- `+`
- `/`
- `DIV`
- `%` (resto da divisão)

### Exercícios realizados

- Soma de valores em colunas
- Divisão comum
- Divisão inteira
- Cálculo de resto da divisão
- Criação de campos calculados durante a consulta

## Desafios Práticos

- Produtos da subcategoria `Calçados` com custo entre 100 e 300
- Clientes do gênero `Feminino` dos estados `SP` e `RJ`
- Aplicação de filtros combinados utilizando `IN`, `BETWEEN` e `AND`

## Próximos tópicos

- `SUM()`
- `AVG()`
- `MIN()`
- `MAX()`
- `GROUP BY`
- `HAVING`

## Ambiente utilizado

- MariaDB
- HeidiSQL

> Os exercícios foram executados em MariaDB utilizando o HeidiSQL. Os comandos estudados possuem alta compatibilidade com MySQL, sendo aplicáveis na grande maioria dos exemplos de consultas e análises de dados.
