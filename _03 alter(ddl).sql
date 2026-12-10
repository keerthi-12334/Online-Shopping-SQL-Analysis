-- using ALTER

-- add not null to customer_name

alter table customers
modify customer_name varchar(100) not null;

-- add unique constraint to customer email
alter table customers
add constraint uq_customers_email unique (email);

-- add check constarint for customer age>=18
alter table customers
add constraint chk_customer_age check (age is null or age>=18);

-- set default order status to pending
alter table orders
alter column order_status
set default 'pending';

-- add check constraint for product price>0
alter table products
add constraint chk_product_price check (price>0);

-- add address column to customers
alter table customers
add column address varchar(255);

-- modify product_name column size
alter table products
modify product_name varchar(200) not null;

-- rename phone to mobile_number
alter table customers
rename column phone to mobile_number;

-- create suppliers table
create table suppliers(
            supplier_id int primary key auto_increment,
            supplier_name varchar(100) not null,
            phone varchar(25),
            city varchar(60)
            );
            
-- drop suppliers table
drop table suppliers;

