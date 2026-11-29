# Olist E-Commerce Project

20 SQL questions on Olist E-Commerce Data using PostgreSQL.

## Key Findings

### 1. Dataset Overview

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

### 2. Order Status Distribution

| Order status | Number of orders |
|---|---:|
| Delivered | 96,478 |
| Shipped | 1,107 |
| Canceled | 625 |
| Unavailable | 609 |
| Invoiced | 314 |
| Processing | 301 |
| Created | 5 |
| Approved | 2 |

Delivered orders represent the largest group in the dataset.

### 3. Order Date Coverage

| Metric | Result |
|---|---|
| First order | 2016-09-04 21:15:19 |
| Last order | 2018-10-17 17:30:18 |

The dataset covers approximately two years of order activity.

### 4. Orders Without Delivery Dates

| Metric | Result |
|---|---:|
| Orders with missing delivery dates | 2,965 |

These orders have NULL values in `order_delivered_customer_date`.

### 5. Data Quality Checks

| Check | Result |
|---|---:|
| Repeated review ID occurrences beyond distinct IDs | 814 |
| Products without a category | 610 |
| Product categories without an English translation | 1 |

**Additional observations:**

- The `order_reviews` table contains repeated `review_id` values. Therefore, `review_id` is not used as a primary key.
- The `geolocation` table contains multiple records for the same ZIP code prefix. Therefore, the ZIP code prefix is not used as a primary key.
- Some product categories do not have an English translation. Therefore, no foreign key is enforced between `products` and `product_category_name_translation`.
- A `LEFT JOIN` is used when checking for missing category translations so that products without matching translations are retained.

The category without an English translation is:

`portateis_cozinha_e_preparadores_de_alimentos`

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

The raw CSV files are stored locally in `data/raw/` and are not included in this repository.

## Skills shown

- SQL joins
- Aggregate functions
- GROUP BY and HAVING
- CASE statements
- Common Table Expressions (CTEs)
- Window functions
- Data quality checks
- Primary and foreign key constraints
- E-commerce data analysis

## Limits

- The analysis is based on the available Olist dataset.
- Row counts reflect the data loaded into the PostgreSQL tables.
- The project focuses on SQL-based analysis and does not include live e-commerce data.
