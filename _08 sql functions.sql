-- sql functions

-- Round product prices to nearest integer 
select
product_name,
price,
round(price) as rounded_price
from products;

--  Absolute difference between two product prices 
SELECT
    ABS(
        (SELECT price
         FROM products
         WHERE product_id = 1)
        -
        (SELECT price
         FROM products
         WHERE product_id = 2)
    ) AS price_diff;

--  Display ceiling and floor of product prices 
select
product_name,
price,
ceil(price) as ceiling_price,
floor(price) as floor_price
from products;

-- Customer names in uppercase 
select
customer_name,
upper(customer_name)
from customers;

-- product names in lowercase
select
product_name,
lower(product_name)
from products;

-- length of each customer name
select
customer_name,
char_length(customer_name) as name_length
from customers;

-- First three characters of each product name 
select
product_name,
left(product_name,3)
from products;

-- combine customer name and city
select
customer_name,
city,
concat(customer_name,'-',city) as combine_name_city
from customers;

-- display current date
select
current_date() as date;

-- display year and month of each order
select
order_date,
year(order_date) as year,
monthname(order_date) as month
from orders;

-- Days since each customer registered 
select
customer_name,
registration_date,
datediff(current_date(),registration_date) as day_since_registration
from customers;

-- customers who registered in 2025
select*
from customers
where registration_date>='2025-01-01' and registration_date<'2026-01-01';

-- Orders placed in a particular month (example: September 2025)
select*
from orders
where order_date >= '2025-09-01' AND order_date < '2025-10-01';

-- total no of customers
select
count(*) as total_count
from customers;

-- average product price
select
avg(price)
from products;

-- highest product price
select
max(price)
from products;

-- lowest product price
SELECT MIN(price) AS lowest_product_price FROM Products; 

-- total revenue
select
sum(total_amount)
from orders;

-- total quantity sold
select
sum(quantity) as total_quantity
from order_details;