-- Run these queries after 01_schema.sql and 02_sample_data.sql.
-- Revenue is calculated from order_items and excludes cancelled orders.

-- 1. Total revenue and number of valid orders
SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.order_status <> 'Cancelled';

-- 2. Revenue by month
SELECT
    DATE_TRUNC('month', o.order_date)::DATE AS sales_month,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS monthly_revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.order_status <> 'Cancelled'
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY sales_month;

-- 3. Best-selling products by quantity
SELECT
    p.product_name,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM products p
JOIN order_items oi ON oi.product_id = p.product_id
JOIN orders o ON o.order_id = oi.order_id
WHERE o.order_status <> 'Cancelled'
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC, revenue DESC;

-- 4. Revenue by product category
SELECT
    c.category_name,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS category_revenue
FROM categories c
JOIN products p ON p.category_id = c.category_id
JOIN order_items oi ON oi.product_id = p.product_id
JOIN orders o ON o.order_id = oi.order_id
WHERE o.order_status <> 'Cancelled'
GROUP BY c.category_id, c.category_name
ORDER BY category_revenue DESC;

-- 5. Customers with more than one non-cancelled order (HAVING)
SELECT
    c.customer_id,
    c.full_name,
    COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_status <> 'Cancelled'
GROUP BY c.customer_id, c.full_name
HAVING COUNT(o.order_id) > 1
ORDER BY order_count DESC;

-- 6. Customer lifetime value (CTE)
WITH customer_spend AS (
    SELECT
        o.customer_id,
        SUM(oi.quantity * oi.unit_price) AS lifetime_value
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.order_status <> 'Cancelled'
    GROUP BY o.customer_id
)
SELECT
    c.full_name,
    ROUND(cs.lifetime_value, 2) AS lifetime_value
FROM customer_spend cs
JOIN customers c ON c.customer_id = cs.customer_id
ORDER BY lifetime_value DESC;

-- 7. Rank products by revenue within each category (window function)
WITH product_revenue AS (
    SELECT
        c.category_name,
        p.product_name,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM categories c
    JOIN products p ON p.category_id = c.category_id
    JOIN order_items oi ON oi.product_id = p.product_id
    JOIN orders o ON o.order_id = oi.order_id
    WHERE o.order_status <> 'Cancelled'
    GROUP BY c.category_name, p.product_id, p.product_name
)
SELECT
    category_name,
    product_name,
    ROUND(revenue, 2) AS revenue,
    RANK() OVER (PARTITION BY category_name ORDER BY revenue DESC) AS category_rank
FROM product_revenue
ORDER BY category_name, category_rank;

-- 8. Running monthly revenue total (window function)
WITH monthly AS (
    SELECT
        DATE_TRUNC('month', o.order_date)::DATE AS sales_month,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.order_status <> 'Cancelled'
    GROUP BY DATE_TRUNC('month', o.order_date)
)
SELECT
    sales_month,
    ROUND(revenue, 2) AS monthly_revenue,
    ROUND(SUM(revenue) OVER (ORDER BY sales_month), 2) AS running_revenue
FROM monthly
ORDER BY sales_month;

-- 9. Products that need restocking
SELECT product_name, stock_quantity
FROM products
WHERE stock_quantity < 10
ORDER BY stock_quantity;

-- 10. Reusable monthly sales view
CREATE OR REPLACE VIEW monthly_sales_summary AS
SELECT
    DATE_TRUNC('month', o.order_date)::DATE AS sales_month,
    COUNT(DISTINCT o.order_id) AS order_count,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.order_status <> 'Cancelled'
GROUP BY DATE_TRUNC('month', o.order_date);

-- Query the view:
-- SELECT * FROM monthly_sales_summary ORDER BY sales_month;

-- 11. Indexes to support common joins and date filtering
CREATE INDEX IF NOT EXISTS idx_orders_customer_id ON orders(customer_id);
CREATE INDEX IF NOT EXISTS idx_orders_order_date ON orders(order_date);
CREATE INDEX IF NOT EXISTS idx_order_items_product_id ON order_items(product_id);
