use onlineshopping;

-- creating the 7 tables for the project
CREATE TABLE customers(
         customer_id int primary key auto_increment,
         customer_name varchar(100) not null,
         email varchar(150) unique,
         phone varchar(25),
         city varchar(60),
         age int check(age is null or age>=18),
         registration_date date);
		
CREATE TABLE categories(
		 category_id int primary key auto_increment,
         category_name varchar(80) not null unique
         );

CREATE TABLE products(
         product_id int primary key auto_increment,
         product_name varchar(120) not null,
         category_id int not null,
         price decimal(10,2) not null check(price>0),
         stock int not null default 0 check(stock>=0),
         discount decimal(5,2) default 0 check(discount>=0 and discount<=100),
         foreign key(category_id) references categories(category_id)
		);
CREATE TABLE orders(
         order_id int primary key auto_increment,
         customer_id int not null,
         order_date date not null,
         order_status varchar(30) not null default 'pending',
         total_amount decimal(12,2) not null default 0,
         foreign key(customer_id) references customers(customer_id)
         );
CREATE TABLE order_details(
         order_detail_id int primary key auto_increment,
         order_id int not null,
         product_id int not null,
         quantity int not null check(quantity>0),
         unit_price decimal(10,2) not null check(unit_price>=0),
         foreign key(order_id) references orders(order_id),
         foreign key(product_id) references products(product_id)
);

CREATE TABLE payments(
         payment_id int primary key auto_increment,
         order_id int not null,
         payment_date date,
         payment_method varchar(40),
         payment_status varchar(30),
         amount decimal(12,2) not null check(amount>=0),
         foreign key(order_id) references orders(order_id)
         );
         
CREATE TABLE employees(
         employee_id int primary key auto_increment,
         employee_name varchar(100) not null,
         manager_id int null,
         salary decimal(10,2) not null check(salary>=0),
         department varchar(60),
         joining_date date,
         foreign key(manager_id) references employees(employee_id)
         
	);
    
