USE olist_ecommerce;

WITH category_sales AS (
    SELECT
        COALESCE(NULLIF(TRIM(p.product_category_name), ''), 'uncategorized') AS category_name,
        COUNT(oi.order_item_id) AS items_sold,
        ROUND(SUM(oi.price + oi.freight_value), 2) AS total_revenue
    FROM order_items oi
    JOIN products p ON oi.product_id = p.product_id
    JOIN orders o ON oi.order_id = o.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY category_name
),
ranked_categories AS (
    SELECT
        category_name,
        items_sold,
        total_revenue,
        ROUND(total_revenue * 100.0 / SUM(total_revenue) OVER (), 2) AS revenue_share_pct,
        ROUND(
            SUM(total_revenue) OVER (ORDER BY total_revenue DESC ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
            * 100.0 / SUM(total_revenue) OVER (),
            2
        ) AS cumulative_share_pct
    FROM category_sales
)
SELECT
    category_name,
    items_sold,
    CONCAT('$', FORMAT(ranked_categories.total_revenue, 2)) AS total_revenue,
    CONCAT(revenue_share_pct, '%') AS revenue_share,
    CONCAT(cumulative_share_pct, '%') AS cumulative_share
FROM ranked_categories
ORDER BY ranked_categories.total_revenue DESC;