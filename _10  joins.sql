-- Joins

--  Customer names with order IDs 
select
c.customer_id,
c.customer_name,
o.order_id
from customers as c
inner join orders as o
on c.customer_id=o.customer_id;

-- product names with category names
select
p.product_name,
c.category_name
from products as p
inner join categories as c
on p.category_id=c.category_id;

-- Order IDs with customer names and order dates 

select
o.order_id,
c.customer_name,
o.order_date
from orders as o
inner join customers as c
on o.customer_id=c.customer_id;

--  Order details with product names and quantities

select
o.order_id,
p.product_name,
o.quantity,
o.unit_price
from order_details as o
inner join products as p
on o.product_id=p.product_id;

-- All customers, including those without orders 
select
c.*,
o.order_id
from customers as c
left join orders as o
on c.customer_id=o.customer_id;

-- All categories, including categories without products
select
c.category_id,
c.category_name,
p.product_id,
p.product_name
from categories as c
left join products as p
on c.category_id=p.category_id;

--  Customers who have not placed orders 
select
c.customer_name,
o.order_id
from customers as c
left join orders as o
on c.customer_id=o.customer_id
where o.order_id is null;

-- . All products with category names, including unmatched products 
select
p.product_id,
p.product_name,
c.category_name
from categories as c
right join products as p
on c.category_id=p.category_id;

-- . All customers and orders, including unmatched rows 
select 
c.customer_id,
c.customer_name,
o.order_id,
o.customer_id 
from customers c
left join orders as o
on c.customer_id=o.customer_id;

-- All combinations of customers and categories 
SELECT c.customer_name, cat.category_name
FROM Customers c 
CROSS JOIN Categories cat;

