-- dql:select queries

-- display all customer details
select*from customers;

--  display customer names and cities
select
customer_name,
city
from customers;

-- find customers from hyderbad
select*
from customers
where city="Hyderabad";

-- display unique cities
select distinct
city
from customers;

-- find the product priced above 5000
select*
from products 
where price>5000;

-- Display products in ascending price order 
select*
from products
order by price asc;

-- Display the five most expensive products 
select*
from products
order by price desc
limit 5;

-- Find customers aged between 20 and 30 
select*
from customers
where age between 20 and 30;

-- find orders placed after a particular date 
select*
from orders
where order_date>"2025-06-30";

--  Find products whose names start with S 
select*
from products
where product_name like "s%";

-- find customer emails containing gmail 
select*
from customers
where email like "%gmail%";

-- Find customers whose phone is NULL
select*
from customers
where mobile_number is null;

-- Find products where discount is not NULL 
select*
from products
where discount is not null;