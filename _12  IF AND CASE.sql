-- if and case

-- Display product availability using IF 

select
product_name,
stock,
if(stock>0,"available","out of stock") as availability
from products;

-- Display customer age groups using CASE 
select
customer_name,
age,
case 
    when age<25 then "young"
    when age<=40 then "adult"
    else "senior"
end as age_group
from customers;

-- Display product price categories 
select
product_name,
price,
case 
    when price<1000 then "budget"
    when price<=10000 then "medium"
    else "premium"
end as price_category
from products;

-- Display order value category 
select
order_id,
total_amount,
case
    when total_amount>10000 then "high value"
    else "normal"
end as order_value
from orders;