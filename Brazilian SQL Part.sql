--SQL- CUSTOMER BEHAVIOUR AND DELIVERY PERFORMANCE

--Importing the important tables first

CREATE TABLE customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix INTEGER,
    customer_city VARCHAR(100),
    customer_state CHAR(2)
);

CREATE TABLE orders (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    order_status VARCHAR(30),
    order_purchase_timestamp TIMESTAMP,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_id VARCHAR(50),
    order_item_id INTEGER,
    product_id VARCHAR(50),
    seller_id VARCHAR(50),
    shipping_limit_date TIMESTAMP,
    price NUMERIC(10,2),
    freight_value NUMERIC(10,2),

    PRIMARY KEY (order_id, order_item_id),

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

CREATE TABLE payments (
    order_id VARCHAR(50),
    payment_sequential INTEGER,
    payment_type VARCHAR(30),
    payment_installments INTEGER,
    payment_value NUMERIC(10,2),

    PRIMARY KEY (order_id, payment_sequential),

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

CREATE TABLE products (
    product_id VARCHAR(50) PRIMARY KEY,
    product_category_name VARCHAR(100),
    product_name_lenght INTEGER,
    product_description_lenght INTEGER,
    product_photos_qty INTEGER,
    product_weight_g NUMERIC(10,2),
    product_length_cm NUMERIC(10,2),
    product_height_cm NUMERIC(10,2),
    product_width_cm NUMERIC(10,2)
);

--VERIFYING THE IMPORTATION

select * FROM products
LIMIT 10;

select * FROM customers
LIMIT 10;

--IMPORTING OTHER TABLES

CREATE TABLE reviews (
    review_id VARCHAR(50),
    order_id VARCHAR(50),
    review_score INTEGER,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date TIMESTAMP,
    review_answer_timestamp TIMESTAMP,

    PRIMARY KEY (review_id, order_id),

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

CREATE TABLE sellers (
    seller_id VARCHAR(50) PRIMARY KEY,
    seller_zip_code_prefix INTEGER,
    seller_city VARCHAR(100),
    seller_state CHAR(2)
);

CREATE TABLE geolocation (
    geolocation_zip_code_prefix INTEGER,
    geolocation_lat NUMERIC(10,7),
    geolocation_lng NUMERIC(10,7),
    geolocation_city VARCHAR(100),
    geolocation_state CHAR(2)
);

CREATE TABLE category_translation (
    product_category_name VARCHAR(100) PRIMARY KEY,
    product_category_name_english VARCHAR(100)
);

--ANSWERING THE BUSINESS QUESTIONS

--1. How many customers are there?

SELECT COUNT(DISTINCT customer_unique_id) AS total_customers
FROM customers;

--2. How many orders are there?

SELECT COUNT(DISTINCT order_id) Total_Orders
FROM orders;

--3. Who are the repeat customers?

--Firstly we need to connect customers and orders table

SELECT 
    c.customer_unique_id,
    COUNT(o.order_id) AS number_of_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
HAVING COUNT(o.order_id) > 1;

--4. How many repeat customers are there?

SELECT COUNT(*) AS repeat_customers 
FROM 
(
SELECT 
    c.customer_unique_id,
    COUNT(o.order_id) AS number_of_orders
FROM customers c	
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
HAVING COUNT(o.order_id) > 1)
	AS list_of_repeated_customers;

--5. What percentage of customers are repeat customers?

SELECT ROUND((2997.0 / 96096) * 100, 2) AS repeat_customer_percentage;

--6. Which cities have the most customers?

SELECT
    customer_city,
    COUNT(DISTINCT customer_unique_id) AS customers
FROM customers
GROUP BY customer_city
ORDER BY customers DESC
	LIMIT 10;

--7. Which cities have the most orders?

SELECT c.customer_city, COUNT(o.order_id) AS no_of_orders
FROM customers c
 JOIN orders o
 ON c.customer_id = o.customer_id
GROUP BY c.customer_city
ORDER BY no_of_orders DESC
	LIMIT 10;

--8. What is the average delivery time?

SELECT
    ROUND(
	AVG(
        EXTRACT(
            EPOCH FROM (
                order_delivered_customer_date 
                - order_purchase_timestamp
            )
        ) / 86400
    ), 1) AS average_delivery_days
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;

--9.Which states have the longest delivery times?

SELECT
    c.customer_state,
   ROUND(
	AVG(
        EXTRACT(
            EPOCH FROM (
                o.order_delivered_customer_date
                - o.order_purchase_timestamp
            )
        ) / 86400
    ), 1)AS avg_delivery_days
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY avg_delivery_days DESC
	LIMIT 10;