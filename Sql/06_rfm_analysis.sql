-- =========================================================
-- RFM ANALYSIS 1: Calculate RFM Metrics
-- Objective:
-- Calculate recency, frequency, and monetary value
-- for each customer.
-- =========================================================

SELECT

    o.customer_id,

    DATEDIFF(
        MAX(order_purchase_timestamp),
        MIN(order_purchase_timestamp)
    ) AS recency,

    COUNT(DISTINCT o.order_id) AS frequency,

    ROUND(SUM(p.payment_value), 2) AS monetary

FROM orders o

JOIN payments p
    ON o.order_id = p.order_id

GROUP BY o.customer_id;


-- =========================================================
-- RFM ANALYSIS 2: RFM Scoring
-- Objective:
-- Assign RFM scores to customers.
-- =========================================================

WITH rfm_base AS (

    SELECT

        o.customer_id,

        DATEDIFF(
            MAX(order_purchase_timestamp),
            MIN(order_purchase_timestamp)
        ) AS recency,

        COUNT(DISTINCT o.order_id) AS frequency,

        ROUND(SUM(p.payment_value), 2) AS monetary

    FROM orders o

    JOIN payments p
        ON o.order_id = p.order_id

    GROUP BY o.customer_id
)

SELECT

    customer_id,
    recency,
    frequency,
    monetary,

    NTILE(5) OVER (ORDER BY recency DESC) AS r_score,

    NTILE(5) OVER (ORDER BY frequency) AS f_score,

    NTILE(5) OVER (ORDER BY monetary) AS m_score

FROM rfm_base;


-- =========================================================
-- RFM ANALYSIS 3: Customer Segmentation
-- Objective:
-- Categorize customers into business segments.
-- =========================================================

WITH rfm_base AS (

    SELECT

        o.customer_id,

        DATEDIFF(
            MAX(order_purchase_timestamp),
            MIN(order_purchase_timestamp)
        ) AS recency,

        COUNT(DISTINCT o.order_id) AS frequency,

        ROUND(SUM(p.payment_value), 2) AS monetary

    FROM orders o

    JOIN payments p
        ON o.order_id = p.order_id

    GROUP BY o.customer_id
),

rfm_scores AS (

    SELECT

        customer_id,
        recency,
        frequency,
        monetary,

        NTILE(5) OVER (ORDER BY recency DESC) AS r_score,

        NTILE(5) OVER (ORDER BY frequency) AS f_score,

        NTILE(5) OVER (ORDER BY monetary) AS m_score

    FROM rfm_base
)

SELECT

    customer_id,
    recency,
    frequency,
    monetary,

    r_score,
    f_score,
    m_score,

    CASE

        WHEN r_score >= 4
         AND f_score >= 4
         AND m_score >= 4

        THEN 'Champions'

        WHEN f_score >= 4
         AND m_score >= 3

        THEN 'Loyal Customers'

        WHEN r_score <= 2
         AND f_score <= 2

        THEN 'At Risk'

        ELSE 'Potential Customers'

    END AS customer_segment

FROM rfm_scores;