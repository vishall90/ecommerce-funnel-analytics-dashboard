-- =========================================================
-- E-COMMERCE FUNNEL & REVENUE ANALYTICS PROJECT
-- FILE: 02_kpi_analysis.sql
-- DESCRIPTION:
-- This file contains KPI and business performance analysis
-- queries using SQL for the e-commerce dataset.
-- =========================================================


-- =========================================================
-- KPI 1: Total Orders
-- Objective:
-- Calculate the total number of orders placed.
-- =========================================================

SELECT COUNT(*) AS total_orders
FROM orders;



-- =========================================================
-- KPI 2: Total Customers
-- Objective:
-- Calculate the total unique customers in the dataset.
-- =========================================================

SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM customers;



-- =========================================================
-- KPI 3: Total Revenue
-- Objective:
-- Calculate total revenue generated from all payments.
-- =========================================================

SELECT 
    ROUND(SUM(payment_value), 2) AS total_revenue
FROM payments;



-- =========================================================
-- KPI 4: Average Order Value (AOV)
-- Objective:
-- Calculate average revenue generated per order.
-- Formula:
-- Total Revenue / Total Orders
-- =========================================================

SELECT 
    ROUND(SUM(payment_value) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM payments;



-- =========================================================
-- KPI 5: Total Products Sold
-- Objective:
-- Calculate total number of products sold.
-- =========================================================

SELECT 
    SUM(order_item_id) AS total_products_sold
FROM order_items;



-- =========================================================
-- KPI 6: Average Payment Value
-- Objective:
-- Calculate average payment amount per transaction.
-- =========================================================

SELECT 
    ROUND(AVG(payment_value), 2) AS avg_payment
FROM payments;



-- =========================================================
-- KPI 7: Order Status Analysis
-- Objective:
-- Analyze distribution of order statuses such as
-- delivered, shipped, cancelled, etc.
-- =========================================================

SELECT 
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;



-- =========================================================
-- KPI 8: Monthly Revenue Trend
-- Objective:
-- Analyze monthly revenue growth trends over time.
-- =========================================================

SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
    ROUND(SUM(p.payment_value), 2) AS revenue
FROM orders o
JOIN payments p
    ON o.order_id = p.order_id
GROUP BY order_month
ORDER BY order_month;



-- =========================================================
-- KPI 9: Top Customer States
-- Objective:
-- Identify states with the highest number of customers.
-- =========================================================

SELECT
    customer_state,
    COUNT(DISTINCT customer_id) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC;



-- =========================================================
-- KPI 10: Payment Type Analysis
-- Objective:
-- Analyze most frequently used payment methods.
-- =========================================================

SELECT
    payment_type,
    COUNT(*) AS total_transactions
FROM payments
GROUP BY payment_type
ORDER BY total_transactions DESC;