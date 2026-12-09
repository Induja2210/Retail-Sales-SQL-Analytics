# Retail Sales & Customer Analytics (SQL)

A portfolio-ready SQL project that models a small online retail business and answers practical business questions using PostgreSQL.

## What this project demonstrates
- Relational database design with primary keys, foreign keys, `NOT NULL`, `UNIQUE`, and `CHECK` constraints
- Multi-table queries using `JOIN`
- Aggregation with `GROUP BY` and `HAVING`
- Subqueries and Common Table Expressions (CTEs)
- Window functions (`RANK`, `LAG`, running totals)
- Views and indexes
- Business analysis: revenue, best-selling products, repeat customers, customer lifetime value, and inventory alerts

## Project structure

```text
retail-sales-sql-project/
├── README.md
├── sql/
│   ├── 01_schema.sql
│   ├── 02_sample_data.sql
│   └── 03_business_analysis.sql
└── docs/
    └── business_questions.md
```

## Requirements
- PostgreSQL 13 or later
- pgAdmin, DBeaver, or `psql`

## Run the project

Create a database (for example, `retail_analytics`) in PostgreSQL, then execute these files in order:

1. `sql/01_schema.sql`
2. `sql/02_sample_data.sql`
3. `sql/03_business_analysis.sql`

Using `psql`:

```bash
createdb retail_analytics
psql -d retail_analytics -f sql/01_schema.sql
psql -d retail_analytics -f sql/02_sample_data.sql
psql -d retail_analytics -f sql/03_business_analysis.sql
```

The analysis script contains commented queries. Uncomment and run each section to explore the results. It also creates a reusable view and indexes.

## Database relationships

- One customer can place many orders.
- One order can contain many order items.
- One product can appear in many order items.
- Each product belongs to one category.

## Business problem

A small online retailer wants to understand its sales performance, identify valuable and repeat customers, discover its best-performing products, and monitor stock levels. This database provides a structured way to answer those questions with SQL.

## Notes

The records are fictional sample data created for demonstration. This is a learning/portfolio project, not a production retail database.
