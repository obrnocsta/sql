# Aula 04 | Agregações e Agrupamento de Dados

Nesta aula foram praticadas funções de agregação para resumir informações, criar métricas e analisar dados de vendas e clientes. Também foram realizados agrupamentos e filtros sobre resultados agregados.

## Funções de Agregação

Funções utilizadas para resumir dados em uma única informação.

### Comandos estudados

- `COUNT()`
- `COUNT(DISTINCT)`
- `SUM()`
- `AVG()`
- `MIN()`
- `MAX()`
- `ROUND()`

### Exercícios realizados

- Contagem de registros
- Contagem de clientes por estado
- Contagem de clientes compradores únicos
- Soma de receitas
- Cálculo de receita por período
- Cálculo de ticket médio
- Identificação da maior e menor venda

## Agrupamento de Dados

Comandos utilizados para consolidar informações por categorias ou dimensões.

### Comandos estudados

- `GROUP BY`
- `HAVING`
- `ORDER BY`
- `LIMIT`

### Exercícios realizados

- Quantidade de clientes por estado
- Receita por loja
- Clientes por estado e gênero
- Filtro de grupos utilizando `HAVING`
- Ranking de lojas por receita

## Formatação de Resultados

Funções utilizadas para melhorar a apresentação dos dados.

### Comandos estudados

- `AS`
- `FORMAT()`
- `CONCAT()`
- `REPLACE()`
- `DATE_FORMAT()`

### Exercícios realizados

- Formatação de valores monetários em reais
- Criação de apelidos para colunas
- Formatação manual de moeda para compatibilidade entre versões
- Formatação de datas no padrão brasileiro (`dd/mm/aaaa`)

## Conceitos praticados

- Diferença entre dados detalhados e dados agregados
- Uso de agregações com filtros (`WHERE`)
- Uso de filtros após agrupamento (`HAVING`)
- Contagem de valores distintos
- Criação de indicadores de negócio como receita total e ticket médio

## Ambiente utilizado

- MariaDB
- HeidiSQL

> Os exercícios foram executados em MariaDB utilizando o HeidiSQL. Os comandos estudados possuem alta compatibilidade com MySQL, sendo aplicáveis na grande maioria dos cenários de análise e exploração de dados.
