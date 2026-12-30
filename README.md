# E-Commerce Sales Analysis Using SQL

## Project Overview
This project analyzes an e-commerce business database using MySQL. The objective is to understand customer behavior, product performance, order trends, sales performance, and payment status through SQL queries.

## Tools Used
- MySQL
- MySQL Workbench
- SQL

## Database Structure
## Database Schema

The project uses a relational database with five interconnected tables.

### Tables and Relationships

- **Customers:** Stores customer information.
- **Products:** Stores product details, categories, prices and stock.
- **Orders:** Stores customer order information and order status.
- **Order_Items:** Stores products and quantities associated with orders.
- **Payments:** Stores payment amounts and payment statuses.

### Database Relationships

- One customer can place multiple orders.
- One order can contain multiple order items.
- One product can appear in multiple order items.
- Each payment is associated with an order.

### SQL Workflow

1. Created the database and relational tables.
2. Inserted sample e-commerce data.
3. Performed data exploration and analysis.
4. Used joins, subqueries, CTEs and window functions.
5. Created views and stored procedures.
6. Analyzed sales, customers, products and payments.
7. Generated business insights using SQL.
The project contains five relational tables:

1. Customers
2. Products
3. Orders
4. Order_Items
5. Payments

## Project Data Summary

| Metric | Count |
|---|---:|
| Total Customers | 20 |
| Total Products | 15 |
| Total Orders | 30 |
| Total Order Items | 30 |
| Total Payments | 30 |

## SQL Concepts Covered
- SELECT, WHERE, ORDER BY, LIMIT
- Aggregate Functions
- GROUP BY and HAVING
- INNER JOIN, LEFT JOIN, RIGHT JOIN, SELF JOIN
- Subqueries and Correlated Subqueries
- CTEs
- Window Functions
- CASE WHEN
- Views
- Stored Procedures
- Indexes and EXPLAIN
- Transactions (COMMIT and ROLLBACK)
- Data Quality Checks

## Key Business Insights

- Delivered order percentage: 63.33%
- Delivered sales value: ₹270,900
- Paid payments: 23
- Failed payments: 4
- Pending payments: 3

## Business Questions Answered
- Which products generate the highest sales?
- Who are the top customers?
- Which cities contribute the most sales?
- What percentage of orders are delivered?
- Which products have never been ordered?
- What is the payment status distribution?
- How do monthly sales change?

## Important Assumptions and Limitations
- This project uses sample practice data.
- Sales value is calculated using product price multiplied by order item quantity.
- Historical product prices are not stored separately in the order_items table.
- Payment amounts and order statuses are analyzed separately.

## Project Objective
To develop practical SQL skills and demonstrate how relational databases can be used to answer real-world business questions.

## Author
B.Tech CSE (Data Science) Graduate  
Aspiring Data Analyst | SQL | Python | Excel | Power BI
