-- Supply Chain & Inventory Optimization
-- 05: Replenishment Analysis

-- 1. Identify products requiring replenishment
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
    ) AS shortage_units,
    GREATEST(
        COALESCE(d.outstanding_demand, 0)
        - COALESCE(s.available_stock, 0),
        0
    ) * p.unit_cost AS replenishment_cost
FROM products p
LEFT JOIN demand d ON p.product_id = d.product_id
LEFT JOIN stock s ON p.product_id = s.product_id
WHERE COALESCE(d.outstanding_demand, 0)
      > COALESCE(s.available_stock, 0)
ORDER BY replenishment_cost DESC;

-- 2. Total replenishment budget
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
    SUM(
        GREATEST(
            COALESCE(d.outstanding_demand, 0)
            - COALESCE(s.available_stock, 0),
            0
        ) * p.unit_cost
    ) AS total_replenishment_budget
FROM products p
LEFT JOIN demand d ON p.product_id = d.product_id
LEFT JOIN stock s ON p.product_id = s.product_id;
