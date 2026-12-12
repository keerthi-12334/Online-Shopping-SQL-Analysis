# Online Shopping Management System – SQL Project

## Project Overview

The Online Shopping Management System is a SQL-based database project developed using MySQL 8.0. It focuses on managing and analysing online shopping data, including customers, products, categories, orders, payments and employees.

This project demonstrates how SQL can be used to store, retrieve, update and analyse data to solve real-world business problems.

## Project Objective

- To design and create a relational database.
- To understand relationships between multiple database tables.
- To perform data insertion, updating and deletion.
- To retrieve and filter information using SQL queries.
- To analyse customer behaviour, product performance and sales.
- To practise different SQL concepts.
- To solve real-world business problems using SQL.

## Database name

OnlineShopping

## Database Structure

The project contains 7 main tables:

1. Customers
2. Categories
3. Products
4. Orders
5. Order_Details
6. Payments
7. Employees

## 1. Customers Table

| Column Name       | Data Type    | Constraint / Description        |
|-------------------|--------------|---------------------------------|
| customer_id       | INT          | Primary Key, Auto Increment     |
| customer_name     | VARCHAR(100) | NOT NULL                        |
| email             | VARCHAR(150) | UNIQUE                          |
| mobile_number     | VARCHAR(25)  | Customer mobile number          |
| city              | VARCHAR(60)  | Customer city                   |
| age               | INT          | CHECK age >= 18                 |
| registration_date | DATE         | Registration date               |
| address           | VARCHAR(255) | Customer address                |


## 2. Categories Table

| Column Name   | Data Type   | Constraint / Description        |
|---------------|-------------|---------------------------------|
| category_id   | INT         | Primary Key, Auto Increment     |
| category_name | VARCHAR(80) | NOT NULL, UNIQUE                |


## 3. Products Table

| Column Name  | Data Type     | Constraint / Description                         |
|--------------|---------------|--------------------------------------------------|
| product_id   | INT           | Primary Key, Auto Increment                      |
| product_name | VARCHAR(200)  | NOT NULL                                         |
| category_id  | INT           | NOT NULL, Foreign Key REFERENCES categories(category_id) |
| price        | DECIMAL(10,2) | NOT NULL, CHECK price > 0                        |
| stock        | INT           | NOT NULL, DEFAULT 0, CHECK stock >= 0            |
| discount     | DECIMAL(5,2)  | DEFAULT 0, CHECK discount >= 0 AND discount <= 100 |


## 4. Orders Table

| Column Name  | Data Type     | Constraint / Description                         |
|--------------|---------------|--------------------------------------------------|
| order_id     | INT           | Primary Key, Auto Increment                      |
| customer_id  | INT           | NOT NULL, Foreign Key REFERENCES customers(customer_id) |
| order_date   | DATE          | NOT NULL                                         |
| order_status | VARCHAR(30)   | NOT NULL, DEFAULT 'pending'                      |
| total_amount | DECIMAL(12,2) | NOT NULL, DEFAULT 0                              |


## 5. Order_Details Table

| Column Name     | Data Type     | Constraint / Description                         |
|-----------------|---------------|--------------------------------------------------|
| order_detail_id | INT           | Primary Key, Auto Increment                      |
| order_id        | INT           | NOT NULL, Foreign Key REFERENCES orders(order_id) |
| product_id      | INT           | NOT NULL, Foreign Key REFERENCES products(product_id) |
| quantity        | INT           | NOT NULL, CHECK quantity > 0                     |
| unit_price      | DECIMAL(10,2) | NOT NULL, CHECK unit_price >= 0                  |


## 6. Payments Table

| Column Name    | Data Type     | Constraint / Description                         |
|----------------|---------------|--------------------------------------------------|
| payment_id     | INT           | Primary Key, Auto Increment                      |
| order_id       | INT           | NOT NULL, Foreign Key REFERENCES orders(order_id) |
| payment_date   | DATE          | Payment date                                     |
| payment_method | VARCHAR(40)   | Payment method                                   |
| payment_status | VARCHAR(30)   | Payment status                                   |
| amount         | DECIMAL(12,2) | NOT NULL, CHECK amount >= 0                      |


## 7. Employees Table

| Column Name   | Data Type     | Constraint / Description                         |
|---------------|---------------|--------------------------------------------------|
| employee_id   | INT           | Primary Key, Auto Increment                      |
| employee_name | VARCHAR(100)  | NOT NULL                                         |
| manager_id    | INT           | NULL, Foreign Key REFERENCES employees(employee_id) |
| salary        | DECIMAL(10,2) | NOT NULL, CHECK salary >= 0                      |
| department    | VARCHAR(60)   | Employee department                              |
| joining_date  | DATE          | Employee joining date                            |


## SQL Concepts Covered

- Database creation (DDL)

- Table creation (CREATE TABLE)

- ALTER, DROP and MODIFY

- Constraints: PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL, CHECK, DEFAULT

- INSERT, UPDATE and DELETE (DML)

- SELECT, DISTINCT and LIMIT (DQL)

- WHERE operators: AND, OR, IN, NOT IN, BETWEEN, LIKE, IS NULL

- SQL functions: ROUND, ABS, CEIL, FLOOR, UPPER, LOWER, CONCAT, LEFT, CHAR_LENGTH, YEAR, MONTHNAME, DATEDIFF, COUNT, AVG, MAX, MIN, SUM

- GROUP BY, HAVING and ORDER BY

- INNER JOIN, LEFT JOIN, RIGHT JOIN and CROSS JOIN

- Subqueries and nested queries

- IF and CASE statements

- Window functions: ROW_NUMBER, RANK, DENSE_RANK, LAG, LEAD

- Running totals and moving averages

- Common Table Expressions (CTEs)

## Business Questions Solved

### Basic SELECT Queries

- Display all customer details.
- Display customer names and cities.
- Find customers from Hyderabad.
- Display unique cities.
- Find products priced above 5,000.
- Display products in ascending price order.
- Find the five most expensive products.
- Find customers aged between 20 and 30.
- Find orders placed after a particular date.
- Find products whose names start with S.
- Find customer emails containing Gmail.
- Find customers whose phone number is NULL.
- Find products where discount is not NULL.
[SELECT Queries (DQL)](https://github.com/keerthi-12334/Online-Shopping-SQL-Analysis/blob/main/_06%20select(dql).sql)

### SQL Operators and Calculations

- Find products priced between 1,000 and 10,000.
- Find products in category IDs 1, 2 and 3.
- Find products priced above 5,000 with stock above 10.
- Find customers from Hyderabad or Bangalore.
- Find products not in category 2.
- Calculate discounted product prices.
- Calculate total price for each order detail.
- Find employees earning between 30,000 and 80,000.
- Find customers whose names end with the letter A.
- Find products whose names contain the word phone.
[SQL Operators](https://github.com/keerthi-12334/Online-Shopping-SQL-Analysis/blob/main/_07%20sql_operators(where%20operators).sql)

### SQL Functions

- Round product prices to the nearest integer.
- Find the absolute difference between two product prices.
- Display ceiling and floor values of product prices.
- Convert customer names into uppercase.
- Convert product names into lowercase.
- Find the length of each customer name.
- Extract the first three characters of product names.
- Combine customer names and cities.
- Display the current date.
- Extract the year and month of each order.
- Calculate days since each customer registered.
- Find customers registered in 2025.
- Find orders placed in September 2025.
- Calculate the total number of customers.
- Find the average, highest and lowest product prices.
- Calculate total revenue and total quantity sold.
[SQL Functions](https://github.com/keerthi-12334/Online-Shopping-SQL-Analysis/blob/main/_08%20sql%20functions.sql)

### GROUP BY,HAVING AND ORDER BY

- Find the number of customers in each city.
- Find the number of products in each category.
- Calculate average product price in each category.
- Find total orders placed by each customer.
- Calculate total sales amount for each month.
- Find customers who placed more than two orders.
- Find cities having more than three customers.
- Display categories in descending order of total product value.
- Find payment methods used more than five times.
[GROUP BY, HAVING and ORDER BY](https://github.com/keerthi-12334/Online-Shopping-SQL-Analysis/blob/main/_09%20group%20by,having,orderby.sql)

### JOIN Queries

- Display customer names with their order IDs.
- Display product names with category names.
- Display order IDs with customer names and order dates.
- Display order details with product names and quantities.
- Display all customers, including those without orders.
- Display all categories, including categories without products.
- Find customers who have not placed any orders.
- Display all products with category names, including unmatched products.
- Display all customers and orders, including unmatched rows.
- Find all combinations of customers and categories.
[JOIN Queries](https://github.com/keerthi-12334/Online-Shopping-SQL-Analysis/blob/main/_10%20joins.sql)

### Subqueries

- Find products priced above the average product price.
- Find the second-highest distinct product price.
- Find customers who have placed at least one order.
- Find customers who have never placed an order.
- Find products costing more than the most expensive product in category 1.
- Find employees earning more than the average salary.
- Find orders whose amount is greater than the average order amount.
- Find the customer who placed the highest-value order.
- Find categories whose average product price exceeds the overall average.
[Subqueries](https://github.com/keerthi-12334/Online-Shopping-SQL-Analysis/blob/main/_11%20subqueries.sql)

### IF and CASE Statements

- Display product availability using IF.
- Classify customers into age groups using CASE.
- Categorize products based on their prices.
- Classify orders based on their total value.
[IF and CASE Statements](https://github.com/keerthi-12334/Online-Shopping-SQL-Analysis/blob/main/_12%20IF%20AND%20CASE.sql)

### Window Functions

- Assign row numbers to products based on price.
- Rank products using RANK().
- Rank products using DENSE_RANK().
- Find the top three most expensive products.
- Assign row numbers to orders for each customer.
- Rank employees by salary within each department.
- Find the highest-paid employee in each department.
- Display the previous order amount using LAG().
- Display the next order amount using LEAD().
- Calculate the running total of orders based on order date.
- Calculate a three-order moving average.
[Window Functions](https://github.com/keerthi-12334/Online-Shopping-SQL-Analysis/blob/main/_13%20window%20functions.sql)

### Common Table Expressions (CTEs)

- Find employees earning more than the average salary using a CTE.
- Find the total number of orders placed by each customer using a CTE.
[Common Table Expressions (CTEs)](https://github.com/keerthi-12334/Online-Shopping-SQL-Analysis/blob/main/_14%20CTES.sql)

### Technologies and Tools Used

- **Database Language:** SQL
- **Database Management System:** MySQL
- **Tool/IDE:** MySQL Workbench

## Learning Outcomes

- Designed a relational database using multiple related tables.

- Practiced database creation and modification.

- Inserted, updated and deleted records.

- Retrieved and filtered data using SQL queries.

- Analyzed customer, product, order and payment information.

- Used joins and subqueries to retrieve related information.

- Applied aggregate and window functions for analytical tasks.

- Used CTEs to simplify complex queries.

## Conclusion

This project demonstrates practical SQL skills through an online shopping database. It covers database design, data manipulation, data retrieval and analytical queries that help derive meaningful business insights from structured data.
