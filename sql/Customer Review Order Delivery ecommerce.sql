USE olist_ecommerce;

WITH delivery_reviews AS (
    SELECT
        o.order_id,
        DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) AS days_diff,
        r.review_score
    FROM orders o
    JOIN order_reviews r ON o.order_id = r.order_id
    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
      AND o.order_estimated_delivery_date IS NOT NULL
      AND o.order_purchase_timestamp >= '2017-01-01'
      AND o.order_purchase_timestamp < '2018-09-01'
),
bucketed_reviews AS (
    SELECT
        CASE
            WHEN days_diff <= -7 THEN '1. Early (7+ days early)'
            WHEN days_diff < 0 THEN '2. Early (1-6 days early)'
            WHEN days_diff = 0 THEN '3. On Time (Exact date)'
            WHEN days_diff BETWEEN 1 AND 3 THEN '4. Late (1-3 days late)'
            WHEN days_diff BETWEEN 4 AND 7 THEN '5. Late (4-7 days late)'
            ELSE '6. Severely Late (8+ days late)'
        END AS delivery_status,
        review_score
    FROM delivery_reviews
)
SELECT
    delivery_status,
    COUNT(*) AS total_reviews,
    ROUND(AVG(review_score), 2) AS avg_review_score,
    CONCAT(
        ROUND(SUM(CASE WHEN review_score = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2),
        '%'
    ) AS one_star_rate
FROM bucketed_reviews
GROUP BY delivery_status
ORDER BY delivery_status;