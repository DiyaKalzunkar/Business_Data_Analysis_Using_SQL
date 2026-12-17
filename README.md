# Business Data Analysis Using SQL

## Project Overview

This project focuses on analyzing business sales data using MySQL. It demonstrates how SQL can be used to manage relational data, analyze sales performance, understand customer purchasing behavior, and generate useful business insights.

The project uses a sample business dataset created for learning and demonstration purposes.

## Objectives

- Create and manage a relational database.
- Store customer, product, order, and order-item information.
- Retrieve and filter business data using SQL.
- Analyze data using aggregate functions.
- Combine multiple tables using SQL JOINs.
- Identify sales trends and business performance metrics.

## Tools and Technologies

- **Database:** MySQL 8.0
- **Language:** SQL
- **Code Editor:** Visual Studio Code

## Database Structure

The project contains four tables:

| Table | Description |
|---|---|
| customers | Stores customer information |
| products | Stores product details and stock |
| orders | Stores customer order information |
| order_items | Stores products and quantities in each order |

### Table Relationships

- One customer can place multiple orders.
- One order can contain multiple order items.
- Each order item refers to a product.

## SQL Concepts Used

1. CREATE DATABASE and CREATE TABLE
2. INSERT INTO
3. SELECT and WHERE
4. ORDER BY and LIMIT
5. GROUP BY
6. Aggregate functions: COUNT, SUM, AVG, MIN, MAX
7. INNER JOIN and LEFT JOIN
8. Multiple-table JOINs
9. Subqueries
10. Date formatting and sales analysis

## Business Analysis Performed

- Total revenue from delivered orders.
- Top five customers by spending.
- Best-selling products by quantity.
- City-wise revenue analysis.
- Monthly revenue analysis.
- Order status distribution.
- Category-wise revenue analysis.

## Key Business Findings

- **Total delivered revenue:** ₹2,65,100.
- **Delivered orders:** 11.
- **Pending orders:** 3.
- **Cancelled orders:** 1.

Revenue is calculated using quantity multiplied by unit price for delivered orders only. Pending and cancelled orders are excluded.

## Project Folder Structure

```text
Business_Data_Analysis_Using_SQL/
│
├── database/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   └── 03_insert_data.sql
│
├── queries/
│   ├── 04_basic_queries.sql
│   ├── 05_aggregate_functions.sql
│   └── 06_joins_and_analysis.sql
│
├── Results/
│   └── business_insights.md
│
└── README.md
```

## How to Run the Project

1. Install MySQL.
2. Open the MySQL command-line client or MySQL Workbench.
3. Execute the SQL scripts in the following order:
   - 01_create_database.sql
   - 02_create_tables.sql
   - 03_insert_data.sql
   - 04_basic_queries.sql
   - 05_aggregate_functions.sql
   - 06_joins_and_analysis.sql
4. Review the query results to understand the business analysis.

**Important:** Run the data insertion script only once on a newly created, empty database to avoid duplicate records.

## Conclusion

This project demonstrates how SQL can be used to analyze structured business data and generate meaningful information about revenue, customers, products, and sales performance.

It helped develop practical knowledge of relational databases, SQL queries, joins, aggregate functions, and business data analysis.

**Project Type:** Academic / Internship Learning Project  
**Dataset:** Sample data created for demonstration purposes