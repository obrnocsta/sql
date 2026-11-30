# Base de Dados

Arquivos contendo a base de dados utilizada nas aulas e exercícios de SQL.

A base representa um cenário fictício de vendas de varejo e foi criada para praticar consultas, filtros, agregações, agrupamentos e análises de dados.

## Sobre a base

A empresa fictícia **Compre+** realiza vendas por diferentes canais:

- Loja física
- Site
- Aplicativo

Cada venda registra informações sobre:

- Cliente
- Produto
- Loja/canal
- Data da venda
- Quantidade
- Preço
- Desconto
- Valor total
- Status do pedido

A estrutura segue o modelo **Star Schema**, composto por uma tabela fato e tabelas dimensão.

## Tabelas principais

### Tabela fato

- `fato_vendas`

### Tabelas dimensão

- `dim_calendario`
- `dim_cliente`
- `dim_produto`
- `dim_loja`

## Escala da base

- 10.000 registros de vendas
- 500 clientes
- 500 produtos
- 30 lojas/canais
- 1.096 datas (2023 a 2025)

## Objetivo de uso

Esta base foi utilizada para praticar:

- Consultas com `SELECT`
- Filtros com `WHERE`
- Ordenação com `ORDER BY`
- Funções de agregação (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`)
- Agrupamentos com `GROUP BY`
- Filtros de agregação com `HAVING`
- Análises de vendas, clientes, produtos e canais

## Observação

A base contém algumas inconsistências intencionais para permitir exercícios de exploração, validação e tratamento de dados.
