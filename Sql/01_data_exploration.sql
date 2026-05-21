CREATE DATABASE ecommerce_project;

USE ecommerce_project;

SELECT * FROM customers LIMIT 10;

SELECT * FROM orders LIMIT 10;

SELECT * FROM order_items LIMIT 10;

SELECT * FROM payments LIMIT 10;

SELECT * FROM products LIMIT 10;

SELECT * FROM sellers LIMIT 10;

SELECT * FROM reviews LIMIT 10;

DESCRIBE customers;

DESCRIBE orders;

DESCRIBE order_items;

DESCRIBE payments;

DESCRIBE products;

DESCRIBE sellers;

DESCRIBE reviews;

SELECT COUNT(*) FROM customers;

SELECT COUNT(*) FROM orders;

SELECT COUNT(*) FROM order_items;

SELECT COUNT(*) FROM payments;

SELECT COUNT(*) FROM products;

SELECT COUNT(*) FROM sellers;

SELECT COUNT(*) FROM reviews;

SELECT
    o.order_id,
    c.customer_city,
    o.order_status,
    o.order_purchase_timestamp
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
LIMIT 20;


