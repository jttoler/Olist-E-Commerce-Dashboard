USE olist_ecommerce;

SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL SELECT 'order_reviews', COUNT(*) FROM order_reviews
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL SELECT 'geolocation', COUNT(*) FROM geolocation
UNION ALL SELECT 'product_category_name_translation', COUNT(*) FROM product_category_name_translation;

-- Delivered orders missing an actual customer delivery date
SELECT COUNT(*) AS missing_delivery_dates
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NULL;

-- Zero or negative item prices or freight values
SELECT COUNT(*) AS invalid_item_amounts
FROM order_items
WHERE price <= 0 OR freight_value < 0;

-- Products with null category names
SELECT COUNT(*) AS null_category_products
FROM products
WHERE product_category_name IS NULL;

SELECT COUNT(*) AS blank_category_products
FROM products
WHERE TRIM(COALESCE(product_category_name, '')) = '';

SELECT 
    COALESCE(NULLIF(TRIM(p.product_category_name), ''), 'uncategorized') AS category_name,
    COUNT(oi.order_item_id) AS items_sold,
    ROUND(SUM(oi.price), 2) AS total_item_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY category_name
ORDER BY total_item_revenue DESC
LIMIT 10;