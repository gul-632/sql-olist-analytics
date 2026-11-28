# Olist E-Commerce Project

20 SQL questions on Olist E-Commerce Data using PostgreSQL.

## Key findings

### Dataset table row counts

| # | Table | Row count |
|---|---|---:|
| 1 | product_category_name_translation | 72 |
| 2 | sellers | 3,095 |
| 3 | products | 32,951 |
| 4 | order_payments | 103,886 |
| 5 | customers | 99,441 |
| 6 | orders | 99,441 |
| 7 | order_items | 112,650 |
| 8 | order_reviews | 99,224 |
| 9 | geolocation | 1,000,163 |

## What is inside

- `sql/` — SQL queries, organized in the order to run them
- `results/` — Output of the SQL queries
- `docs/findings.md` — A one-page summary of findings

## How to run

1. Install PostgreSQL.
2. Create a database for the project.
3. Create the tables using the SQL scripts in `sql/`.
4. Load the Olist CSV files into the corresponding tables.
5. Run the analysis queries in the `sql/` folder.

## Data

This project uses the Olist Brazilian E-Commerce dataset.

The raw CSV files are stored locally in `data/raw/` and are not included in this repository because of their size and to keep the repository focused on SQL analysis and project files.

## Skills shown

- SQL joins
- Aggregate functions
- `GROUP BY` and `HAVING`
- `CASE` statements
- Common Table Expressions (CTEs)
- Window functions
- Data quality checks
- E-commerce data analysis

## Limits

- The analysis is based on the available Olist dataset.
- The row counts reflect the data currently loaded into the PostgreSQL tables.
- The project focuses on SQL-based analysis and does not include a production application or live e-commerce data.
