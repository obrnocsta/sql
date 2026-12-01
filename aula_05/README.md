## Aula 05 | Junções, Agregações e Subconsultas

Nesta aula foram praticadas técnicas de combinação de tabelas, tratamento de valores nulos, agregações, classificações condicionais e subconsultas para análise de vendas, clientes, produtos e lojas.

### Junções entre Tabelas

Comandos utilizados para relacionar informações armazenadas em diferentes tabelas.

**Comandos estudados**
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- UNION
- ON
- AS

**Exercícios realizados**
- Relacionamento entre vendas e lojas
- Relacionamento entre vendas e clientes
- Relacionamento entre vendas e produtos
- Utilização de aliases para tabelas
- Filtro de vendas por canal
- Identificação de registros sem correspondência
- Simulação de FULL JOIN utilizando UNION

### Tratamento de Valores Nulos e Condicionais

Funções utilizadas para tratar valores ausentes e criar classificações personalizadas.

**Comandos estudados**
- COALESCE()
- IFNULL()
- IF()
- CASE
- IS NULL
- IS NOT NULL

**Exercícios realizados**
- Substituição de valores nulos por texto padrão
- Comparação entre COALESCE e IFNULL
- Classificação de vendas por faixa de valor
- Classificação de pedidos por status
- Agrupamento de canais digitais e presenciais
- Criação de ordenações personalizadas

### Agregações e Métricas

Funções utilizadas para resumir dados e gerar indicadores de negócio.

**Comandos estudados**
- COUNT()
- COUNT(DISTINCT)
- SUM()
- AVG()
- ROUND()

**Exercícios realizados**
- Receita por canal de venda
- Receita por região
- Quantidade de vendas por canal
- Cálculo de ticket médio
- Quantidade de produtos distintos por subcategoria
- Receita anual
- Receita por região e canal

### Análise de Clientes, Produtos e Lojas

Consultas utilizadas para identificar padrões de compra e desempenho comercial.

**Comandos estudados**
- GROUP BY
- ORDER BY
- HAVING
- LIMIT

**Exercícios realizados**
- Produtos mais vendidos
- Clientes com maior gasto total
- Clientes com maior quantidade de compras
- Histórico de compras de um cliente específico
- Comparação de desempenho entre categorias e subcategorias
- Ranking de lojas por receita
- Identificação das lojas com maior e menor faturamento

### Subconsultas e Consultas Avançadas

Comandos utilizados para realizar análises baseadas em resultados de outras consultas.

**Comandos estudados**
- Subqueries
- IN
- EXISTS
- NOT EXISTS
- ANY
- ALL
- WITH (CTE)
- ROW_NUMBER()

**Exercícios realizados**
- Comparação de vendas com a média geral
- Identificação de clientes com compras de alto valor
- Localização de clientes sem devoluções
- Comparação de gasto entre clientes
- Classificação das lojas por receita
- Comparação de custos entre categorias de produtos
- Construção de rankings com funções analíticas

### Conceitos praticados

- Diferença entre INNER JOIN, LEFT JOIN e RIGHT JOIN
- Relacionamento entre tabelas fato e dimensão
- Uso de aliases para simplificar consultas
- Tratamento de dados nulos
- Criação de classificações condicionais
- Identificação de registros órfãos
- Criação de métricas agregadas
- Utilização de subconsultas para suporte à tomada de decisão
- Construção de rankings com funções analíticas
- Comparação de conjuntos de dados utilizando ANY e ALL
- Análise multidimensional utilizando clientes, produtos, lojas e calendário

### Ambiente utilizado

- MariaDB
- HeidiSQL

Os exercícios foram executados em MariaDB utilizando o HeidiSQL. Os comandos estudados possuem alta compatibilidade com MySQL, sendo aplicáveis na construção de consultas analíticas, relatórios e exploração de dados relacionais.
