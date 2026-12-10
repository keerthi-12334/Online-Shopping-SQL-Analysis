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

## 3. Database Structure

The project contains 7 main tables:

1. Customers
2. Categories
3. Products
4. Orders
5. Order_Details
6. Payments
7. Employees

## Customers Table

| Column Name      | Data Type    | Constraint / Description        |
|------------------|--------------|---------------------------------|
| customer_id      | INT          | Primary Key, Auto Increment     |
| customer_name    | VARCHAR(100) | NOT NULL                        |
| email            | VARCHAR(150) | UNIQUE                          |
| mobile_number    | VARCHAR(25)  | Customer phone number           |
| city             | VARCHAR(60)  | Customer city                   |
| age              | INT          | CHECK age >= 18                 |
| registration_date| DATE         | Registration date               |
| address          | VARCHAR(255) | Customer address                |

## Categories Table




