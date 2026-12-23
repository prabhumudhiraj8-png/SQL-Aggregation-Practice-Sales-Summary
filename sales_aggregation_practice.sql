-- Assignment: SQL Aggregation Practice - Sales Summary
-- SQL dialect: MySQL 8.0+
-- Purpose: Practice COUNT, SUM, AVG, MIN, MAX, GROUP BY, WHERE, and HAVING.

-- 1. Create the sales table.
DROP TABLE IF EXISTS sales;

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    sale_date DATE NOT NULL,
    quantity INT NOT NULL,
    sale_amount DECIMAL(10, 2) NOT NULL
);

-- 2. Insert exactly 50 sample sales transactions.
INSERT INTO sales (sale_id, product_name, sale_date, quantity, sale_amount) VALUES
(1, 'Laptop', '2025-10-02', 1, 899.99),
(2, 'Mouse', '2025-10-03', 2, 49.98),
(3, 'Keyboard', '2025-10-04', 1, 79.99),
(4, 'Monitor', '2025-10-05', 1, 249.99),
(5, 'Laptop', '2025-10-07', 1, 929.99),
(6, 'Mouse', '2025-10-09', 3, 74.97),
(7, 'Keyboard', '2025-10-11', 2, 159.98),
(8, 'Headphones', '2025-10-12', 1, 129.99),
(9, 'Monitor', '2025-10-14', 2, 499.98),
(10, 'Laptop', '2025-10-16', 1, 899.99),
(11, 'Mouse', '2025-10-18', 1, 24.99),
(12, 'Keyboard', '2025-10-20', 1, 79.99),
(13, 'Headphones', '2025-10-22', 2, 259.98),
(14, 'Monitor', '2025-10-25', 1, 249.99),
(15, 'Laptop', '2025-10-28', 1, 949.99),
(16, 'Mouse', '2025-11-01', 4, 99.96),
(17, 'Keyboard', '2025-11-03', 1, 84.99),
(18, 'Laptop', '2025-11-05', 1, 979.99),
(19, 'Monitor', '2025-11-07', 1, 259.99),
(20, 'Headphones', '2025-11-09', 1, 139.99),
(21, 'Mouse', '2025-11-11', 2, 49.98),
(22, 'Keyboard', '2025-11-13', 3, 239.97),
(23, 'Laptop', '2025-11-15', 1, 999.99),
(24, 'Monitor', '2025-11-17', 2, 519.98),
(25, 'Headphones', '2025-11-19', 2, 279.98),
(26, 'Mouse', '2025-11-21', 1, 24.99),
(27, 'Keyboard', '2025-11-23', 2, 169.98),
(28, 'Laptop', '2025-11-25', 1, 949.99),
(29, 'Monitor', '2025-11-27', 1, 269.99),
(30, 'Headphones', '2025-11-29', 1, 149.99),
(31, 'Laptop', '2025-12-01', 1, 1029.99),
(32, 'Mouse', '2025-12-03', 5, 124.95),
(33, 'Keyboard', '2025-12-05', 2, 179.98),
(34, 'Monitor', '2025-12-07', 1, 279.99),
(35, 'Headphones', '2025-12-09', 3, 449.97),
(36, 'Laptop', '2025-12-11', 1, 1049.99),
(37, 'Mouse', '2025-12-13', 2, 49.98),
(38, 'Keyboard', '2025-12-15', 1, 89.99),
(39, 'Monitor', '2025-12-17', 2, 579.98),
(40, 'Headphones', '2025-12-19', 1, 159.99),
(41, 'Laptop', '2025-12-20', 1, 999.99),
(42, 'Mouse', '2025-12-21', 3, 74.97),
(43, 'Keyboard', '2025-12-22', 2, 189.98),
(44, 'Monitor', '2025-12-23', 1, 289.99),
(45, 'Headphones', '2025-12-24', 2, 319.98),
(46, 'Laptop', '2025-12-26', 1, 1099.99),
(47, 'Mouse', '2025-12-27', 1, 29.99),
(48, 'Keyboard', '2025-12-28', 1, 94.99),
(49, 'Monitor', '2025-12-29', 1, 299.99),
(50, 'Headphones', '2025-12-30', 1, 169.99);

-- 3. Verify the number of inserted records (expected result: 50).
SELECT COUNT(*) AS total_records
FROM sales;

-- 4. Total number of sales across the entire table.
SELECT COUNT(*) AS total_number_of_sales
FROM sales;

-- 5. Total revenue across all sales.
SELECT SUM(sale_amount) AS total_revenue
FROM sales;

-- 6. Average quantity sold per transaction.
SELECT AVG(quantity) AS average_quantity_sold
FROM sales;

-- 7. Minimum and maximum sale amount across the entire table.
SELECT
    MIN(sale_amount) AS minimum_sale_amount,
    MAX(sale_amount) AS maximum_sale_amount
FROM sales;

-- 8. Total quantity sold for each product.
SELECT
    product_name,
    SUM(quantity) AS total_quantity_sold
FROM sales
GROUP BY product_name
ORDER BY product_name;

-- 9. Total revenue per month (grouped by year and month).
SELECT
    YEAR(sale_date) AS sale_year,
    MONTH(sale_date) AS sale_month,
    SUM(sale_amount) AS monthly_revenue
FROM sales
GROUP BY YEAR(sale_date), MONTH(sale_date)
ORDER BY sale_year, sale_month;

-- 10. Products whose total revenue exceeds 1000.
-- HAVING filters groups after GROUP BY aggregation.
SELECT
    product_name,
    SUM(sale_amount) AS total_revenue
FROM sales
GROUP BY product_name
HAVING SUM(sale_amount) > 1000
ORDER BY total_revenue DESC;

-- 11. Average sale amount per product, keeping products
--     whose average sale amount is at least 100.
SELECT
    product_name,
    AVG(sale_amount) AS average_sale_amount
FROM sales
GROUP BY product_name
HAVING AVG(sale_amount) >= 100
ORDER BY average_sale_amount DESC;

-- 12. Total revenue for the last quarter (October 1 through December 31, 2025).
-- WHERE filters individual rows before SUM performs aggregation.
SELECT
    SUM(sale_amount) AS last_quarter_revenue
FROM sales
WHERE sale_date >= '2025-10-01'
  AND sale_date <  '2026-01-01';

-- Optional validation: show all transactions in chronological order.
SELECT sale_id, product_name, sale_date, quantity, sale_amount
FROM sales
ORDER BY sale_date, sale_id;
