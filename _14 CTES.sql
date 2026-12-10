-- CTE's

-- Find employees earning more than the average salar
WITH avg_salary AS (
    SELECT AVG(salary) AS average
    FROM employees
)
SELECT *
FROM employees
WHERE salary > (
    SELECT average
    FROM avg_salary
);

-- Find total orders placed by each customer
WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(order_id) AS total_orders
    FROM orders
    GROUP BY customer_id
)
SELECT *
FROM customer_orders;
