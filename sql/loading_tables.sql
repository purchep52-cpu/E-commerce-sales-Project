SET GLOBAL local_infile = 1;
SHOW GLOBAL VARIABLES LIKE 'local_infile';
USE ecommerce_db;
-- load products first
LOAD DATA LOCAL INFILE "C:\Users\purit\Desktop\projects\E-commerce-sales\E-commerce-sales-Project\data\olist_products_dataset.csv"
INTO TABLE products
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(product_id, product_category_name);

-- loading customers files
LOAD DATA LOCAL INFILE "C:\Users\purit\Desktop\projects\E-commerce-sales\E-commerce-sales-Project\data\olist_customers_dataset.csv"
INTO TABLE customers
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(customer_id,@x,@x,@x, customer_state);

-- loading orders
LOAD DATA LOCAL INFILE "C:\Users\purit\Desktop\projects\E-commerce-sales\E-commerce-sales-Project\data\olist_orders_dataset.csv"
INTO TABLE orders
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, customer_id, order_status,order_purchase_timestamp,@x,@x,order_delivered_customer_date,@x);

-- loading items
LOAD DATA LOCAL INFILE "C:\Users\purit\Desktop\projects\E-commerce-sales\E-commerce-sales-Project\data\olist_order_items_dataset.csv"
INTO TABLE items
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(order_id, @x,product_id, @x,@x,price,@x);

-- verifying that data loaded correctly
USE ecommercee_db;
SELECT 'orders' AS tble, COUNT(*) AS rows FROM orders UNION ALL
SELECT 'items' AS tble, COUNT (*) AS rows FROM items UNION ALL
SELECT 'products' AS tble, COUNT(*) AS rows FROM products UNION ALL
SELECT 'customers' AS tble, COUNT(*) AS rows FROM customers;


