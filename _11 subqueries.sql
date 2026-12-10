-- subqueries
use onlineshopping;
--  Products priced above the average product price
select*
from products
where price>
(
select
avg(price) as avg_price
from products);

-- second highest distinct product price
select
max(price) as second_highest
from products
where price<
(
select
max(price) as first_highest
from products);

--  Customers who have placed at least one order 
select*
from customers
where customer_id in 
(
select
customer_id
from orders);

-- Customers who have never placed an order
select*
from customers
where customer_id not in(
select
customer_id
from orders); 

--  Products costing more than the most expensive product in category 1 
select*
from products
where price>(
select
max(price)
from products
where category_id=1);

-- employees earning more than the average salary
select*
from employees
where salary>
(
select
avg(salary) as avg_salary
from employees);

-- Customers whose order amount is greater than average order amount 
select*
from orders
where total_amount>
(
select
avg(total_amount) as avg_amount
from orders);

-- or
select
c.customer_name,
o.*
from customers as c
join orders as o
on c.customer_id=o.customer_id
where o.total_amount>
(
select avg(total_amount)
from orders);

-- Customer who placed the highest-value order 

select
c.customer_name,
o.order_id,
o.total_amount
from customers as c
join orders as o
on c.customer_id=o.customer_id
where o.total_amount=
(
select
max(total_amount)
from orders);

-- Categories whose average product price exceeds overall average 

SELECT
    category_id,
    AVG(price) AS category_avg_price
FROM products
GROUP BY category_id
HAVING AVG(price) > (
    SELECT AVG(price)
    FROM products
);
