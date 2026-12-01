## Aula 05 | Junções e Análise Multidimensional

Nesta aula foram praticadas técnicas de combinação de tabelas através de junções, tratamento de valores nulos e análises utilizando múltiplas dimensões do modelo de dados. Também foram realizados agrupamentos para gerar indicadores de vendas, clientes, produtos e lojas.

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
- Utilização de aliases para tabelas
- Filtro de vendas por canal
- Identificação de registros sem correspondência
- Simulação de FULL JOIN utilizando UNION

### Tratamento de Valores Nulos

Funções utilizadas para substituir ou identificar valores ausentes.

**Comandos estudados**
- COALESCE()
- IFNULL()
- IS NULL
- IS NOT NULL

**Exercícios realizados**
- Identificação de clientes sem cadastro relacionado
- Substituição de valores nulos por texto padrão
- Comparação entre COALESCE e IFNULL
- Análise de registros sem correspondência entre tabelas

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

### Análise de Clientes e Produtos

Consultas utilizadas para identificar padrões de compra e desempenho de produtos.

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

### Conceitos praticados

- Diferença entre INNER JOIN, LEFT JOIN e RIGHT JOIN
- Relacionamento entre tabelas fato e dimensão
- Uso de aliases para simplificar consultas
- Tratamento de dados nulos
- Identificação de registros órfãos
- Criação de métricas agregadas
- Análise multidimensional utilizando clientes, produtos, lojas e calendário
- Construção de rankings com agrupamentos e ordenação

### Ambiente utilizado

- MariaDB
- HeidiSQL

Os exercícios foram executados em MariaDB utilizando o HeidiSQL. Os comandos estudados possuem alta compatibilidade com MySQL, sendo aplicáveis na construção de consultas analíticas, relatórios e exploração de dados relacionais.
