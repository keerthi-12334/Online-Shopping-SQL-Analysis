-- update 
-- update the price of a particular product
update products
set price=27000
where product_id=1;

-- increase IT employee salary by 10%
update employees
set salary=salary*1.10
where department='IT';

-- update a particular order from pending to delivered
update Orders
SET order_status = 'Delivered'
WHERE order_id = 3;

-- delete a customer who has no orders
DELETE FROM customers
WHERE NOT EXISTS (
    SELECT 1
    FROM orders
    WHERE orders.customer_id = customers.customer_id
);

-- reduce stock quantity of a particular product
update products
set stock=stock-1
where product_id=1 and stock>=1;

