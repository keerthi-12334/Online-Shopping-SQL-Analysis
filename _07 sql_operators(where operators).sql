 -- sql operators/where operators
 
 -- find the products priced between 1,000 and 10,000
 
 select*
 from products
 where price between 1000 and 10000
 order by price asc;
 
 -- Find products in category IDs 1, 2 and 3 
 select*
 from products
 where category_id in (1,2,3);
 
 -- Products priced above 5,000 with stock above 10 
 select*
 from products
 where price>5000 and stock>10;
 
 --  Customers from Hyderabad or Bangalore 
 select*
 from customers
 where city in("hyderabad","Bangalore");
 
-- Products not in category 2 
select*
from products
where category_id not in (2);

-- calculate discounted price
select
product_name,
price,
discount,
price-(price*discount/100) as discounted_price
from products;

-- Calculate total for each order detail 
select
order_id,
product_id,
quantity,
unit_price,
quantity*unit_price as total_price 
from order_details;

-- employees earning between 30,000 and 80,000
select*
from employees
where salary between 30000 and 80000;

-- customers whose name end with a
select*
from customers
where customer_name like "%a";

-- products whose name contain phone
select*
from products
where product_name like "%phone%";
