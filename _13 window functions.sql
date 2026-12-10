-- window functions

-- assign row numebrs to produts by price
select
product_id,
product_name,
price,
row_number() over(order by price desc) as row_num
from products;

--  Rank products by price using RANK() 
select
product_id,
product_name,
price,
rank() over(order by price desc) as price_rank
from products;

-- Rank products by price using DENSE_RANK() 
SELECT
    product_id,
    product_name,
    price,
    DENSE_RANK() OVER(ORDER BY price DESC) AS product_rank
FROM products;

-- Find the top three most expensive products 
select*
from(
select
product_id,
product_name,
price,
rank() over(order by price desc) as product_rank
from products) as ranked_products
where product_rank<=3;

-- Assign row numbers to orders for each customer 
select
order_id,
customer_id,
order_date,
row_number() over(partition by customer_id order by order_date) as customer_number
from orders;

-- Rank employees by salary within each department 
select
employee_id,
employee_name,
salary,
department,
rank() over(partition by department order by salary desc) as department_salary
from employees;

-- Find the highest-paid employee in each department 
SELECT *
FROM (
    SELECT
        employee_id,
        employee_name,
        department,
        salary,
        ROW_NUMBER() OVER(
            PARTITION BY department
            ORDER BY salary DESC
        ) AS emp_rank
    FROM employees
) AS ranked_employees
WHERE emp_rank = 1;

-- lag and lead()
-- Display each order's total amount and the previous order's total amount using LAG()
select
order_id,
total_amount,
lag(total_amount) over(order by total_amount) as lag_amount
from orders;

-- Display each order's total amount and the next order's total amount using LEAD().
select
order_id,
total_amount,
lead(total_amount) over(order by total_amount) as lag_amount
from orders;

-- running total and moving averages
-- Calculate the running total of all orders based on order date.
SELECT
    order_id,
    order_date,
    total_amount,
    SUM(total_amount) OVER(
        ORDER BY order_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
from orders;

-- Calculate a 3-order moving average.
SELECT
    order_id,
    order_date,
    total_amount,
    AVG(total_amount) OVER(
        ORDER BY order_date
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS moving_average
FROM orders;

