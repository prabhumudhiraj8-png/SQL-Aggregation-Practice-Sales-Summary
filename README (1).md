# SQL Aggregation Practice: Sales Summary

## Overview
This assignment creates a retail `sales` table, inserts exactly 50 sample transactions, and demonstrates SQL aggregate functions with and without `GROUP BY`.

## Database compatibility
- **SQL dialect:** MySQL 8.0+
- Uses `YEAR()` and `MONTH()` for monthly grouping.
- Uses a half-open date range for the fourth-quarter filter (`>= 2025-10-01` and `< 2026-01-01`).

## Files
- `sales_aggregation_practice.sql` — complete, executable SQL script.
- `README.md` — assignment overview and execution instructions.
- `SQL_Aggregation_Sales_Summary.pdf` — readable copy of the assignment and SQL statements.

## How to run
1. Open MySQL Workbench and connect to your MySQL server.
2. Open `sales_aggregation_practice.sql`.
3. Execute the script from top to bottom.
4. Check that the validation query returns `50`.
5. Review each result grid for the aggregate queries.

> The script starts with `DROP TABLE IF EXISTS sales;`. This recreates the assignment table each time it is run, so any existing table named `sales` and its data will be deleted.

## Queries demonstrated
1. `COUNT(*)` — total number of records/sales.
2. `SUM(sale_amount)` — total revenue.
3. `AVG(quantity)` — average quantity per transaction.
4. `MIN()` and `MAX()` — smallest and largest sale amounts.
5. `GROUP BY product_name` — total quantity per product.
6. `GROUP BY YEAR(sale_date), MONTH(sale_date)` — revenue per month.
7. `HAVING SUM(sale_amount) > 1000` — products above the revenue threshold.
8. `HAVING AVG(sale_amount) >= 100` — products meeting the average sale threshold.
9. `WHERE` followed by `SUM()` — revenue in the final quarter of 2025.

## Dataset validation
- Number of inserted rows: **50**
- Distinct products: **Headphones, Keyboard, Laptop, Monitor, Mouse**
- Date range: **2025-10-02 to 2025-12-30**
- Total revenue: **$18,324.22**
- Average quantity per transaction: **1.56**
- Minimum sale amount: **$24.99**
- Maximum sale amount: **$1,099.99**

## Important SQL concept
`WHERE` filters individual rows before grouping and aggregation. `HAVING` filters the grouped results after aggregate values have been calculated.
