-- Supply Chain & Inventory Optimization
-- 03: Demand Analysis

-- 1. Total demand by product
SELECT
    p.product_name,
    SUM(o.order_quantity) AS total_demand
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_demand DESC;

-- 2. Outstanding demand by product
SELECT
    p.product_name,
    SUM(o.order_quantity) AS outstanding_demand
FROM orders o
JOIN products p
    ON o.product_id = p.product_id
WHERE o.order_status IN ('Pending', 'Delayed')
GROUP BY p.product_id, p.product_name
ORDER BY outstanding_demand DESC;

-- 3. Outstanding demand vs available stock
WITH demand AS (
    SELECT
        product_id,
        SUM(order_quantity) AS outstanding_demand
    FROM orders
    WHERE order_status IN ('Pending', 'Delayed')
    GROUP BY product_id
),
stock AS (
    SELECT
        product_id,
        SUM(stock_quantity) AS available_stock
    FROM inventory
    GROUP BY product_id
)
SELECT
    p.product_name,
    COALESCE(d.outstanding_demand, 0) AS outstanding_demand,
    COALESCE(s.available_stock, 0) AS available_stock,
    GREATEST(
        COALESCE(d.outstanding_demand, 0)
        - COALESCE(s.available_stock, 0),
        0
    ) AS shortage_units
FROM products p
LEFT JOIN demand d ON p.product_id = d.product_id
LEFT JOIN stock s ON p.product_id = s.product_id
ORDER BY shortage_units DESC;
