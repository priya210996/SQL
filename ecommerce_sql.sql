create database Ecommerce;
use Ecommerce;
create table customers (
	customer_id int primary key,
	customer_name VARCHAR(50) not null,
	email VARCHAR(50) unique,
	city VARCHAR(50) check(city in("Coimbatore", "Chennai", "Erode")),
	loyalty_points int default 0 check(loyalty_points>=0),
	created_at timestamp default current_timestamp
);


create table categories (
	category_id int primary key,
    category_name varchar(50) not null unique
);

create table products (
	product_id int primary key,
    product_name VARCHAR(100) not null,
    category_id int,
    price decimal(10, 2) check (price > 0),
    stock int default 0,
    foreign key(category_id) references categories(category_id)
);

create table orders (
	order_id int primary key,
    customer_id int,
	order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    store_location varchar(50) default 'Chennai',
    foreign key (customer_id) references customers(customer_id)
);

create table orderdetails (
	order_id int,
    product_id int,
    quantity int check (quantity > 0),
    primary key (order_id, product_id),
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id)
);


INSERT INTO customers (customer_id, customer_name, email, city, loyalty_points)
VALUES
(1, 'Arun Kumar', 'arun@gmail.com', 'Coimbatore', 50),
(2, 'Priya Srinivasan', 'priya@gmail.com', 'Chennai', 120),
(3, 'Rahul Mehta', 'rahul@gmail.com', 'Erode', 0),
(4, 'Kavya R', 'kavya@gmail.com', 'Chennai', 75),
(5, 'Vignesh P', 'vignesh@gmail.com', 'Coimbatore', 10);

INSERT INTO categories (category_id, category_name)
VALUES
(11, 'Kitchenware'),
(12, 'Garden Tools'),
(13, 'Mobile Accessories'),
(14, 'oven'),
(15, 'Mop');

INSERT INTO products (product_id, product_name, category_id, price, stock)
VALUES
(21, 'Samsung Mobile', 1, 18999.00, 20),
(22, 'Bluetooth Headphones', 1, 2499.00, 50),
(23, 'Men T-Shirt', 2, 799.00, 35),
(24, 'Rice 10kg Pack', 3, 549.00, 60),
(25, 'Microwave Oven', 4, 11999.00, 10);

INSERT INTO orders (order_id, customer_id, store_location)
VALUES
(1, 1, 'Chennai'),
(2, 2, 'Coimbatore'),
(3, 3, 'Erode'),
(4, 4, 'Chennai'),
(5, 5, 'Coimbatore');

INSERT INTO orderdetails (order_id, product_id, quantity)
VALUES
(1, 1, 2),   -- Order 1 → Samsung Mobile ×2
(1, 2, 1),   -- Order 1 → Headphones ×1
(2, 3, 3),   -- Order 2 → T-Shirt ×3
(3, 4, 1),   -- Order 3 → Rice Pack ×1
(4, 5, 1);   -- Order 4 → Microwave ×1

select * from orders;

select customer_name, city, loyalty_points
from customers
where city = 'Chennai';

select customer_name, city, loyalty_points
from customers
where city in ('Chennai', 'Coimbatore');

select city, count(city) as total_customers
from customers
group by city;

select city, avg(loyalty_points) as avg_loyaltypoints
from customers
group by city;

select city, avg(loyalty_points) as avg_loyaltypoints
from customers
group by city
order by avg_loyaltypoints asc;

select city, avg(loyalty_points) as avg_loyaltypoints
from customers
group by city
having avg(loyalty_points)>100
order by avg_loyaltypoints;

select * from orderdetails;

select product_id, SUM(quantity) as total_quantity
from orderdetails
group by product_id
having SUM(quantity) > 2
order by total_quantity desc;

select product_id, SUM(quantity) as total_quantity
from orderdetails
where product_id in(3,4,5)
group by product_id
order by total_quantity desc;

select * from products;

select product_name, price, stock, price*0.1 as discount_price
from products 
where stock>30 and price<1000;

select product_name, price, stock, price*0.1 as discount_value, price-price*0.1 as final_price
from products 
where stock>30 and price<1000;

