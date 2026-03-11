CREATE DATABASE ecommerce_db;
USE ecommerce_db;
SET GLOBAL local_infile = 1;
CREATE TABLE orders(
order_id VARCHAR(50),
customer_id VARCHAR(50),
order_status VARCHAR(20),
order_purchase_timestamp DATETIME,
order_delivered_customer_date DATETIME
);

CREATE TABLE items (
order_id VARCHAR(50),
product_id VARCHAR(50),
price DECIMAL(10,2)
);

CREATE TABLE products (
product_id VARCHAR(50),
product_category_name VARCHAR(100)
);

CREATE TABLE customers (
customer_id VARCHAR(50),
customer_state VARCHAR(5)
);
SET GLOBAL local_infile = 1;



