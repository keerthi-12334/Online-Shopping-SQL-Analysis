-- inserting the data

-- insert at least 15 customers 

INSERT INTO Customers (customer_name, email, mobile_number, city, age, registration_date) VALUES 
('Rahul Sharma','rahul@example.com','9000000001','Hyderabad',25,'2025-01-10'), 
('Priya Rao','priya@example.com','9000000002','Bangalore',29,'2025-02-12'), ('Anu 
Kumar','anu@example.com','9000000003','Hyderabad',22,'2025-03-15'), ('Ravi  
Das','ravi@example.com','9000000004','Chennai',35,'2025-04-01'), ('Kiran 
Reddy','kiran@example.com','9000000005','Hyderabad',31,'2025-04-10'), ('Meena 
Shah','meena@example.com','9000000006','Mumbai',27,'2025-05-05'), ('Arjun 
Rao','arjun@example.com','9000000007','Bangalore',24,'2025-05-20'), ('Divya 
Nair','divya@example.com','9000000008','Chennai',28,'2025-06-11'), ('Manoj 
Singh','manoj@example.com','9000000009','Hyderabad',42,'2025-07-01'), ('Sita  
Patel','sita@example.com','9000000010','Pune',33,'2025-07-18'), ('Vikram 
Jain','vikram@example.com','9000000011','Mumbai',38,'2025-08-02'), ('Neha 
Raju','neha@example.com','9000000012','Bangalore',26,'2025-08-15'), ('Suresh 
Babu','suresh@example.com','9000000013','Hyderabad',45,'2025-09-01'), ('Pooja 
Sen','pooja@example.com','9000000014','Pune',23,'2025-09-20'), 
('Ajay Paul','ajay@example.com','9000000015','Chennai',30,'2025-10-05'); 
 
INSERT INTO customers
(customer_id, customer_name, email, mobile_number, city, age, registration_date)
VALUES
(15, 'Ajay Paul', 'ajay@example.com', '9000000015',
 'Chennai', 30, '2025-10-05');
 
-- Insert at least five categories 
INSERT INTO Categories (category_name) VALUES 
('Electronics'), ('Fashion'), ('Home Appliances'), ('Books'), ('Accessories');

--  Insert at least 20 products 
INSERT INTO Products (product_name, category_id, price, stock, discount) VALUES ('Smartphone 
S1',1,25000,20,10), 
('Smartphone S2',1,42000,12,5), 
('Laptop Pro',1,75000,8,8), 
('Bluetooth Speaker',1,3500,30,5), 
('Headphones',1,5000,25,10), 
('T-Shirt',2,800,50,0), 
('Jeans',2,2200,35,5), 
('Jacket',2,4500,15,10), 
('Running Shoes',2,6000,18,12), 
('Washing Machine',3,28000,7,8), 
('Refrigerator',3,42000,6,5), 
('Mixer Grinder',3,3500,20,0), ('Air 
Conditioner',3,38000,5,10), ('SQL 
Basics Book',4,650,40,0), 
('Python Guide',4,900,30,5), ('Novel 
Collection',4,1200,22,0), ('Smart 
Watch',5,8500,14,10), 
('USB Cable',5,350,100,0), 
('Power Bank',5,1800,45,5), 
('Wireless Mouse',1,1500,60,10); 

-- Insert at least 15 orders 
INSERT INTO Orders (customer_id, order_date, order_status, total_amount) VALUES 
(1,'2025-01-15','Delivered',28500), 
(2,'2025-02-20','Delivered',42000), 
(3,'2025-03-18','Pending',3500), 
(4,'2025-04-03','Delivered',75000), 
(5,'2025-04-12','Cancelled',2200), 
(6,'2025-05-07','Delivered',46000), 
(7,'2025-05-25','Pending',6000), 
(8,'2025-06-15','Delivered',28000), 
(9,'2025-07-04','Delivered',8500), 
(10,'2025-07-20','Pending',1800), 
(11,'2025-08-05','Delivered',42000), 
(12,'2025-08-18','Delivered',5000), 
(13,'2025-09-03','Pending',38000), 
(14,'2025-09-22','Delivered',1200), 
(1,'2025-10-08','Delivered',75000);

-- Insert order details for orders 
INSERT INTO Order_Details (order_id, product_id, quantity, unit_price) VALUES 
(1,1,1,25000),(1,4,1,3500), 
(2,2,1,42000), 
(3,4,1,3500), 
(4,3,1,75000), 
(5,7,1,2200), 
(6,11,1,42000),(6,12,1,3500), 
(7,9,1,6000), 
(8,10,1,28000), 
(9,17,1,8500), 
(10,19,1,1800), 
(11,11,1,42000), 
(12,5,1,5000), 
(13,13,1,38000), 
(14,16,1,1200), 
(15,3,1,75000); 

-- Insert payment information 
INSERT INTO Payments (order_id, payment_date, payment_method, payment_status, amount) VALUES 
(1,'2025-01-15','UPI','Completed',28500), 
(2,'2025-02-20','Card','Completed',42000), 
(3,NULL,'UPI','Pending',3500), 
(4,'2025-04-03','Net Banking','Completed',75000), 
(5,NULL,'Card','Failed',2200), 
(6,'2025-05-07','UPI','Completed',46000), 
(7,NULL,'UPI','Pending',6000), 
(8,'2025-06-15','Card','Completed',28000), 
(9,'2025-07-04','UPI','Completed',8500), 
(10,NULL,'Wallet','Pending',1800), 
(11,'2025-08-05','Net Banking','Completed',42000), 
(12,'2025-08-18','Card','Completed',5000), 
(13,NULL,'UPI','Pending',38000), 
(14,'2025-09-22','Wallet','Completed',1200), 
(15,'2025-10-08','Card','Completed',75000); 

-- Insert employee data for employee questions 
INSERT INTO Employees (employee_name, manager_id, salary, department, joining_date) VALUES 
('Suresh',NULL,90000,'IT','2020-01-10'), 
('Meena',NULL,85000,'HR','2020-03-15'), 
('Ravi',NULL,80000,'Sales','2019-06-01'); 
INSERT INTO Employees (employee_name, manager_id, salary, department, joining_date) VALUES 
('Rahul',1,60000,'IT','2021-02-01'), 
('Priya',1,70000,'IT','2022-04-12'), 
('Anu',2,45000,'HR','2022-07-20'), 
('Kiran',2,55000,'HR','2023-01-05'), 
('Divya',3,50000,'Sales','2021-09-10'); 