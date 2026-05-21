-- =========================================================
-- FUNNEL ANALYSIS 1: Order Status Funnel
-- Objective:
-- Analyze how orders move through different stages.
-- =========================================================

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- =========================================================
-- FUNNEL ANALYSIS 2: Delivery Success Rate
-- Objective:
-- Calculate percentage of successfully delivered orders.
-- =========================================================

SELECT
    ROUND(
        SUM(CASE 
                WHEN order_status = 'delivered' THEN 1
                ELSE 0
            END) * 100.0 / COUNT(*),
        2
    ) AS delivery_success_rate
FROM orders;


-- =========================================================
-- FUNNEL ANALYSIS 3: Cancellation Rate
-- Objective:
-- Calculate percentage of cancelled orders.
-- =========================================================

SELECT
    ROUND(
        SUM(CASE 
                WHEN order_status = 'canceled' THEN 1
                ELSE 0
            END) * 100.0 / COUNT(*),
        2
    ) AS cancellation_rate
FROM orders;


-- =========================================================
-- FUNNEL ANALYSIS 4: Payment Approval Funnel
-- Objective:
-- Analyze approved vs pending payments.
-- =========================================================

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
WHERE order_status IN ('approved', 'processing', 'shipped', 'delivered')
GROUP BY order_status
ORDER BY total_orders DESC;


-- =========================================================
-- FUNNEL ANALYSIS 5: Average Delivery Time
-- Objective:
-- Calculate average delivery duration in days.
-- =========================================================

SELECT
    ROUND(
        AVG(
            DATEDIFF(
                order_delivered_customer_date,
                order_purchase_timestamp
            )
        ),
        2
    ) AS avg_delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;


-- =========================================================
-- FUNNEL ANALYSIS 6: Late Deliveries
-- Objective:
-- Count orders delivered after estimated date.
-- =========================================================

SELECT
    COUNT(*) AS late_deliveries
FROM orders
WHERE order_delivered_customer_date >
      order_estimated_delivery_date;
      
      
      -- =========================================================
-- FUNNEL ANALYSIS 7: On-Time Delivery Rate
-- Objective:
-- Calculate percentage of on-time deliveries.
-- =========================================================

SELECT
    ROUND(
        SUM(
            CASE
                WHEN order_delivered_customer_date <= order_estimated_delivery_date
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS on_time_delivery_rate
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;