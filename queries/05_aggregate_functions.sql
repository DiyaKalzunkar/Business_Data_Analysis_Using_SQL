
-- Project: Business Data Analysis Using SQL
-- File: 05_aggregate_functions.sql
-- Purpose: Calculate business performance metrics

USE business_analysis;

-- ==========================================
-- 1. COUNT() - Count records
-- ==========================================

-- Total number of customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- Total number of products
SELECT COUNT(*) AS total_products
FROM products;

-- Total number of orders
SELECT COUNT(*) AS total_orders
FROM orders;


-- ==========================================
-- 2. SUM() - Calculate total values
-- ==========================================

-- Total inventory value
SELECT SUM(price * stock_quantity) AS inventory_value
FROM products;

-- Total units available in stock
SELECT SUM(stock_quantity) AS total_stock
FROM products;


-- ==========================================
-- 3. AVG() - Calculate averages
-- ==========================================

-- Average product price
SELECT AVG(price) AS average_product_price
FROM products;

-- Average product stock
SELECT AVG(stock_quantity) AS average_stock
FROM products;


-- ==========================================
-- 4. MAX() - Find maximum values
-- ==========================================

-- Highest product price
SELECT MAX(price) AS highest_product_price
FROM products;

-- Maximum available stock
SELECT MAX(stock_quantity) AS highest_stock
FROM products;


-- ==========================================
-- 5. MIN() - Find minimum values
-- ==========================================

-- Lowest product price
SELECT MIN(price) AS lowest_product_price
FROM products;

-- Minimum available stock
SELECT MIN(stock_quantity) AS lowest_stock
FROM products;


-- ==========================================
-- 6. BUSINESS PERFORMANCE METRICS
-- ==========================================

-- Total revenue from delivered orders
SELECT
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered';

-- Average value of delivered orders
SELECT
    AVG(order_total) AS average_order_value
FROM (
    SELECT
        o.order_id,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY o.order_id
) AS order_summary;
