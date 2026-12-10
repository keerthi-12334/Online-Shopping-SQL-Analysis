-- groupby,having and orderby
-- use onlineshopping;
-- number of customers in each city
select
city,
count(*)
from customers
group by city;

-- number of products in each category
select
c.category_name,
count(p.product_id) as product_count
from categories c
left join products p 
on p.category_id=c.category_id
GROUP BY c.category_id, c.category_name;

-- average product price in each category
select
c.category_name,
avg(p.price)
from categories c
left join products p
on c.category_id=p.category_id
GROUP BY c.category_id, c.category_name;

-- Total orders placed by each customer
select
c.customer_name,
count(o.order_id)
from customers c
left join orders o
on c.customer_id=o.customer_id
group by c.customer_id,c.customer_name;

-- total sales amount for each month
select
monthname(order_date),
sum(total_amount) as total_sales
from orders
group by monthname(order_date);

-- customers who placed more than 2 orders
select
c.customer_name,
count(o.order_id) as orders_count
from customers c
left join orders o
on c.customer_id=o.customer_id
group by c.customer_id,c.customer_name
having orders_count>2;

-- cities having more than 3 customers
select
city,
count(city) as city_count
from customers
group by city
having city_count>3;

-- categories in descending order of total product_value
select
c.category_name,
sum(p.price*p.stock) as total_product_value
from categories c
left join products p
on c.category_id=p.category_id
group by c.category_id,c.category_name
order by total_product_value desc;

-- payments methods used more than 5 times
select
payment_method,
count(*) as payment_count
from payments
group by payment_method 
having payment_count>5;
