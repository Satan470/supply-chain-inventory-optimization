-- Supply Chain & Inventory Optimization
-- 02: Inventory Analysis

-- 1. Stock status by product and warehouse
SELECT
    p.product_name,
    w.warehouse_name,
    i.stock_quantity,
    i.recorder_level,
    CASE
        WHEN i.stock_quantity < i.recorder_level
            THEN 'REORDER REQUIRED'
        ELSE 'SUFFICIENT STOCK'
    END AS stock_status
FROM inventory i
JOIN products p
    ON i.product_id = p.product_id
JOIN warehouses w
    ON i.warehouse_id = w.warehouse_id
ORDER BY stock_status, i.stock_quantity ASC;

-- 2. Total inventory valuation
SELECT
    p.product_name,
    SUM(i.stock_quantity) AS total_stock,
    p.unit_cost,
    SUM(i.stock_quantity * p.unit_cost) AS inventory_value
FROM inventory i
JOIN products p
    ON i.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_name,
    p.unit_cost
ORDER BY inventory_value DESC;
