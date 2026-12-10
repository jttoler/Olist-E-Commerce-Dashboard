USE olist_ecommerce;

WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS order_count,
        ROUND(SUM(oi.price + oi.freight_value), 2) AS total_spent
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
      AND o.order_purchase_timestamp >= '2017-01-01'
      AND o.order_purchase_timestamp < '2018-09-01'
    GROUP BY c.customer_unique_id
),
segmented_customers AS (
    SELECT
        CASE
            WHEN order_count = 1 THEN '1. One-Time Buyer (1 order)'
            WHEN order_count = 2 THEN '2. Repeat Buyer (2 orders)'
            ELSE '3. Loyal Buyer (3+ orders)'
        END AS buyer_segment,
        customer_unique_id,
        order_count,
        total_spent
    FROM customer_orders
)
SELECT
    buyer_segment,
    COUNT(customer_unique_id) AS customer_count,
    CONCAT(
        ROUND(COUNT(customer_unique_id) * 100.0 / SUM(COUNT(customer_unique_id)) OVER (), 2),
        '%'
    ) AS customer_share,
    CONCAT('$', FORMAT(SUM(total_spent), 2)) AS total_revenue,
    CONCAT(
        ROUND(SUM(total_spent) * 100.0 / SUM(SUM(total_spent)) OVER (), 2),
        '%'
    ) AS revenue_share,
    CONCAT('$', FORMAT(AVG(total_spent), 2)) AS avg_ltv
FROM segmented_customers
GROUP BY buyer_segment
ORDER BY buyer_segment;