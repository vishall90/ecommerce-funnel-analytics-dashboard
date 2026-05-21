-- =========================================================
-- COHORT ANALYSIS 1: First Purchase Month
-- Objective:
-- Identify the first purchase month of each customer.
-- =========================================================

SELECT
    customer_id,
    
    MIN(
        DATE_FORMAT(order_purchase_timestamp, '%Y-%m')
    ) AS cohort_month

FROM orders

GROUP BY customer_id;


-- =========================================================
-- COHORT ANALYSIS 2: Monthly Customer Activity
-- Objective:
-- Track customer purchases by month.
-- =========================================================

SELECT
    customer_id,

    DATE_FORMAT(
        order_purchase_timestamp,
        '%Y-%m'
    ) AS order_month

FROM orders;



-- =========================================================
-- COHORT ANALYSIS 3: Cohort Retention Table
-- Objective:
-- Analyze monthly customer retention.
-- =========================================================

WITH cohort_table AS (

    SELECT
        customer_id,

        MIN(
            DATE_FORMAT(order_purchase_timestamp, '%Y-%m')
        ) AS cohort_month

    FROM orders

    GROUP BY customer_id
),

customer_activity AS (

    SELECT
        customer_id,

        DATE_FORMAT(
            order_purchase_timestamp,
            '%Y-%m'
        ) AS order_month

    FROM orders
)

SELECT
    c.cohort_month,
    a.order_month,

    COUNT(DISTINCT a.customer_id) AS active_customers

FROM cohort_table c

JOIN customer_activity a
    ON c.customer_id = a.customer_id

GROUP BY
    c.cohort_month,
    a.order_month

ORDER BY
    c.cohort_month,
    a.order_month;
    
    
    
    -- =========================================================
-- COHORT ANALYSIS 4: Retention Month Index
-- Objective:
-- Calculate months since customer acquisition.
-- =========================================================

WITH cohort_table AS (

    SELECT
        customer_id,

        MIN(
            DATE_FORMAT(order_purchase_timestamp, '%Y-%m-01')
        ) AS cohort_month

    FROM orders

    GROUP BY customer_id
),

customer_activity AS (

    SELECT
        customer_id,

        DATE_FORMAT(
            order_purchase_timestamp,
            '%Y-%m-01'
        ) AS order_month

    FROM orders
)

SELECT
    c.customer_id,
    c.cohort_month,
    a.order_month,

    TIMESTAMPDIFF(
        MONTH,
        c.cohort_month,
        a.order_month
    ) AS retention_month

FROM cohort_table c

JOIN customer_activity a
    ON c.customer_id = a.customer_id

ORDER BY c.customer_id;


