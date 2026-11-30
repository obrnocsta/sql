# Base de Dados | Compre+

Arquivos da base de dados utilizada nas aulas, exercícios e laboratórios de SQL.

A base representa uma empresa fictícia de varejo chamada **Compre+**, que realiza vendas por diferentes canais, como lojas físicas, site e aplicativo. Foi criada para praticar consultas, análises e construção de indicadores de negócio.

## Modelo de dados

A estrutura utiliza o modelo **Star Schema**, composto por uma tabela fato central e tabelas dimensão.

### Tabela fato

- `fato_vendas`

### Tabelas dimensão

- `dim_calendario`
- `dim_cliente`
- `dim_produto`
- `dim_loja`

## Volume de dados

- 10.000 registros de vendas
- 500 clientes
- 500 produtos
- 30 lojas e canais de venda
- 1.096 datas entre 2023 e 2025

## Principais análises

A base permite praticar análises como:

- Receita por período
- Ticket médio
- Vendas por produto e categoria
- Vendas por loja, canal e região
- Comportamento de clientes
- Impacto de devoluções
- Indicadores de desempenho comercial

## Tópicos praticados nas aulas

- Consultas com `SELECT`
- Filtros com `WHERE`
- Ordenação com `ORDER BY`
- Funções de agregação (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`)
- Agrupamentos com `GROUP BY`
- Filtros com `HAVING`
- Formatação de resultados
- Exploração e validação de dados

## Observação

A base contém algumas inconsistências intencionais para permitir exercícios de qualidade, exploração e tratamento de dados durante as aulas.
