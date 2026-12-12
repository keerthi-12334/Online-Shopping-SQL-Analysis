# Online Shopping Management System – SQL Project

## 1. Project Overview

The Online Shopping Management System is a SQL-based database project developed using MySQL 8.0. It focuses on managing and analysing online shopping data, including customers, products, categories, orders, payments and employees.

This project demonstrates how SQL can be used to store, retrieve, update and analyse data to solve real-world business problems.

## 2. Project Objective

- To design and create a relational database.
- To understand relationships between multiple database tables.
- To perform data insertion, updating and deletion.
- To retrieve and filter information using SQL queries.
- To analyse customer behaviour, product performance and sales.
- To practise different SQL concepts.
- To solve real-world business problems using SQL.

## 3. Database name

OnlineShopping

## 4. Database Structure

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




