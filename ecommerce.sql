-- create database
create database ecommerce;
use ecommerce;

-- create customers table
create table customers (
    id int auto_increment primary key,
    name varchar(100),
    email varchar(100),
    address text
);

-- create products table
create table products (
    id int auto_increment primary key,
    name varchar(100),
    price decimal(10,2),
    description text
);

-- create orders table
create table orders (
    id int auto_increment primary key,
    customer_id int,
    order_date date,
    total_amount decimal(10,2),
    foreign key (customer_id) references customers(id)
);

-- inserting sample data
insert into customers (name, email, address) values
('Nandini', 'nandini@gmail.com', 'Hyderabad'),
('Rahul', 'rahul@gmail.com', 'Delhi'),
('Ankit', 'ankit@gmail.com', 'Mumbai');

insert into products (name, price, description) values
('Product A', 100.00, 'basic product'),
('Product B', 200.00, 'advanced product'),
('Product C', 300.00, 'premium product');

insert into orders (customer_id, order_date, total_amount) values
(1, curdate() - interval 10 day, 120.00),
(2, curdate() - interval 20 day, 250.00),
(1, curdate() - interval 40 day, 300.00);

-- q1: customers who placed order in last 30 days
select distinct c.*
from customers c
join orders o on c.id = o.customer_id
where o.order_date >= curdate() - interval 30 day;

-- q2: total amount spent by each customer
select c.name, sum(o.total_amount) as total_spent
from customers c
join orders o on c.id = o.customer_id
group by c.name;

-- q3: update price of product c
update products
set price = 45.00
where name = 'Product C';

-- q4: add discount column
alter table products
add discount decimal(5,2);

-- q5: top 3 highest priced products
select *
from products
order by price desc
limit 3;

-- normalization: creating order_items table
-- instead of storing product details directly in orders,
-- we separate them into order_items so one order can have multiple products
create table order_items (
    id int auto_increment primary key,
    order_id int,
    product_id int,
    quantity int,
    foreign key (order_id) references orders(id),
    foreign key (product_id) references products(id)
);

-- inserting sample data into order_items
insert into order_items (order_id, product_id, quantity) values
(1, 1, 2),
(2, 2, 1),
(3, 1, 1),
(2, 3, 2);  -- one order having multiple products

-- q6: customers who ordered product A
select distinct c.name
from customers c
join orders o on c.id = o.customer_id
join order_items oi on o.id = oi.order_id
join products p on oi.product_id = p.id
where p.name = 'Product A';

-- q7: customer name and order date
select c.name, o.order_date
from customers c
join orders o on c.id = o.customer_id;

-- q8: orders with total > 150
select *
from orders
where total_amount > 150;

-- q9: normalization explanation
-- created order_items table to remove redundancy
-- now each order can contain multiple products without repeating data

-- q10: average order value
select avg(total_amount) as avg_order
from orders;
