USE olist_ecommerce;

WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
        COUNT(DISTINCT o.order_id) AS total_orders,
        ROUND(SUM(oi.price + oi.freight_value), 2) AS total_revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
        AND o.order_purchase_timestamp >= '2017-01-01'
        AND o.order_purchase_timestamp < '2018-09-01'
    GROUP BY order_month
),
growth_calc AS (
    SELECT
        order_month,
        total_orders,
        total_revenue,
        ROUND(
            (total_revenue - LAG(total_revenue) OVER (ORDER BY order_month)) /
            LAG(total_revenue) OVER (ORDER BY order_month) * 100,
            2
        ) AS mom_growth_pct
    FROM monthly_sales
)
SELECT
    STR_TO_DATE(CONCAT(order_month, '-01'), '%Y-%m-%d') AS order_month,
    total_orders,
    total_revenue,
    mom_growth_pct
FROM growth_calc
ORDER BY order_month;