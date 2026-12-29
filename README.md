# SQL: From Fundamentals to Advanced Queries

A structured, hands-on SQL course I worked through: **12 modules and 70+ runnable scripts**, each module with its own sample dataset. Written for **PostgreSQL** (uses `ILIKE`, materialized views and other Postgres features).

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?logo=postgresql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-scripts-blue)

## Modules

| # | Module | Topics |
|---|---|---|
| 01 | [Fundamentals](_01_fundamentals) | Schemas, tables, inserts, `SELECT`, `DISTINCT`, aliases, `LIMIT` |
| 02 | [Filtering data](_02_filtering_data) | `WHERE`, comparison and logical operators, `BETWEEN`, `IN`, `LIKE`/`ILIKE`, `IS NULL`, `ORDER BY`, `OFFSET` |
| 03 | [Single-row functions](_03_single_row_functions) | String, numeric, date/time, conversion and conditional (`CASE`) functions |
| 04 | [Aggregate functions](_04_aggregate_functions) | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING` |
| 05 | [Joins](_05_joins) | Inner, left, right, full outer, cross and self joins |
| 06 | [Subqueries](_06_subqueries) | Scalar, multi-row and correlated subqueries, `EXISTS`, `ANY`/`ALL`, CTEs |
| 07 | [Window functions](_07_window_functions) | `OVER`, `PARTITION BY`, `ROW_NUMBER`, `RANK` vs `DENSE_RANK`, `NTILE`, `LEAD`/`LAG`, `FIRST_VALUE`/`LAST_VALUE` |
| 08 | [Views](_08_views) | Views over joins, updatable views, materialized views |
| 09 | [Indexes](_09_indexes) | Creating and dropping indexes, index types |
| 10 | [Set operations](_10_set_operations) | `UNION`, `UNION ALL`, `INTERSECT`, `EXCEPT` |
| 11 | [DDL](_11_DDL) | `CREATE`, `ALTER`, `TRUNCATE`, `DROP` |
| 12 | [DML](_12_DML) | `INSERT`, `UPDATE`, `DELETE` |

## How to use

Run the `_00_dataset.sql` file in a module first (where present) to create its sample tables, then run the numbered scripts in order:

```bash
psql -d <database> -f _05_joins/_00_dataset.sql
psql -d <database> -f _05_joins/_01_inner_join.sql
```

## Author

**Thanuku Samuel Gullison Kishore Patro** · B.Tech CSE, VIT Vellore · [GitHub](https://github.com/samuelpatro2007-svg)
