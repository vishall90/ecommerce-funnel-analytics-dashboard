-- =========================================================
-- ANALYSIS 1: Top Selling Products
-- Objective:
-- Identify products with highest sales volume.
-- =========================================================

SELECT
    product_id,
    COUNT(*) AS total_sales
FROM order_items
GROUP BY product_id
ORDER BY total_sales DESC
LIMIT 10;


-- =========================================================
-- ANALYSIS 2: Top Revenue Generating Products
-- Objective:
-- Identify products contributing highest revenue.
-- =========================================================

SELECT
    oi.product_id,
    ROUND(SUM(p.payment_value), 2) AS revenue
FROM order_items oi
JOIN payments p
    ON oi.order_id = p.order_id
GROUP BY oi.product_id
ORDER BY revenue DESC
LIMIT 10;


-- =========================================================
-- ANALYSIS 3: Top Customer States by Revenue
-- Objective:
-- Identify states generating highest revenue.
-- =========================================================

SELECT
    c.customer_state,
    ROUND(SUM(p.payment_value), 2) AS revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN payments p
    ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY revenue DESC;


-- =========================================================
-- ANALYSIS 4: Customer Purchase Frequency
-- Objective:
-- Identify repeat purchase behavior of customers.
-- =========================================================

SELECT
    customer_id,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
ORDER BY total_orders DESC
LIMIT 20;


-- =========================================================
-- ANALYSIS 5: Monthly Order Trend
-- Objective:
-- Analyze monthly order growth trend.
-- =========================================================

SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS order_month,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY order_month
ORDER BY order_month;


-- =========================================================
-- ANALYSIS 6: Revenue Ranking by State
-- Objective:
-- Rank states based on generated revenue.
-- =========================================================

SELECT
    c.customer_state,
    ROUND(SUM(p.payment_value), 2) AS revenue,
    
    RANK() OVER(
        ORDER BY SUM(p.payment_value) DESC
    ) AS revenue_rank

FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN payments p
    ON o.order_id = p.order_id

GROUP BY c.customer_state;



-- =========================================================
-- ANALYSIS 7: Top Customers Using CTE
-- Objective:
-- Identify highest spending customers.
-- =========================================================

WITH customer_revenue AS (

    SELECT
        o.customer_id,
        ROUND(SUM(p.payment_value), 2) AS revenue

    FROM orders o
    JOIN payments p
        ON o.order_id = p.order_id

    GROUP BY o.customer_id
)

SELECT *
FROM customer_revenue
ORDER BY revenue DESC
LIMIT 10;