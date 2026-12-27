
# E-Commerce Sales Analysis using SQL

## Project Overview
This project analyzes an E-Commerce sales database using MySQL to extract meaningful business insights. It focuses on customer behavior, product performance, revenue generation, and monthly sales trends.

## Objectives
- Identify top revenue-generating products.
- Analyze sales performance across different cities.
- Identify high-value customers.
- Compare revenue across product categories.
- Analyze monthly revenue trends.
- Understand customer purchasing behavior.

## Tools & Technologies
- MySQL
- MySQL Workbench
- SQL

## Database Schema

The project contains four relational tables:

**1. Customers**
- customer_id (Primary Key)
- name
- city
- email

**2. Products**
- product_id (Primary Key)
- product_name
- category
- price

**3. Orders**
- order_id (Primary Key)
- customer_id (Foreign Key)
- order_date

**4. Order Items**
- item_id (Primary Key)
- order_id (Foreign Key)
- product_id (Foreign Key)
- quantity

## SQL Concepts Covered
- Database and Table Creation
- INSERT, UPDATE and DELETE
- SELECT, WHERE, DISTINCT
- Filtering and Sorting
- Aggregate Functions (SUM, COUNT, AVG, MIN, MAX)
- GROUP BY and HAVING
- Joins
- Subqueries and Correlated Subqueries
- Common Table Expressions (CTEs)
- Window Functions (ROW_NUMBER, RANK, DENSE_RANK, LAG, LEAD)
- CASE WHEN
- Date Functions

## Project Structure

```text
E-Commerce-Sales-Analysis-SQL/
│
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_insert_data.sql
│   ├── 03_basic_queries.sql
│   ├── 04_aggregate_analysis.sql
│   ├── 05_subqueries.sql
│   ├── 06_ctes.sql
│   ├── 07_window_functions.sql
│   └── 08_case_when.sql
│
└── README.md
```

## Key Insights
- Total Revenue: ₹4,99,200
- Total Orders: 20
- Total Units Sold: 55
- Highest Revenue Category: Electronics
- Top Revenue-Generating Customer: Riya Patel
- Highest Revenue Month: January 2026

## How to Run the Project
1. Install MySQL and MySQL Workbench.
2. Clone or download this repository.
3. Open MySQL Workbench.
4. Execute `01_create_tables.sql`.
5. Execute `02_insert_data.sql`.
6. Run the remaining SQL files in numerical order.

## Author
**Dishant Dobariya**

GitHub: https://github.com/dishantdobariya10-eng
