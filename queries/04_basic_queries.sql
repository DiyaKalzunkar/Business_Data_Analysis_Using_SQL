
-- Project: Business Data Analysis Using SQL
-- File: 04_basic_queries.sql
-- Purpose: Perform basic business data analysis

USE business_analysis;

-- ==========================================
-- 1. SELECT QUERIES
-- ==========================================

-- Display all customers
SELECT * FROM customers;

-- Display all products
SELECT * FROM products;

-- Display customer names and cities
SELECT customer_name, city
FROM customers;

-- Display product names and prices
SELECT product_name, price
FROM products;


-- ==========================================
-- 2. WHERE QUERIES
-- ==========================================

-- Find customers from Mumbai
SELECT *
FROM customers
WHERE city = 'Mumbai';

-- Find products costing more than 10000
SELECT *
FROM products
WHERE price > 10000;

-- Find delivered orders
SELECT *
FROM orders
WHERE order_status = 'Delivered';


-- ==========================================
-- 3. ORDER BY QUERIES
-- ==========================================

-- Display products from highest to lowest price
SELECT *
FROM products
ORDER BY price DESC;

-- Display products from lowest to highest price
SELECT *
FROM products
ORDER BY price ASC;

-- Display latest orders first
SELECT *
FROM orders
ORDER BY order_date DESC;


-- ==========================================
-- 4. GROUP BY QUERIES
-- ==========================================

-- Count customers in each city
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city;

-- Count products in each category
SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category;

-- Count orders by status
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;


-- ==========================================
-- 5. LIMIT QUERIES
-- ==========================================

-- Find five most expensive products
SELECT *
FROM products
ORDER BY price DESC
LIMIT 5;
