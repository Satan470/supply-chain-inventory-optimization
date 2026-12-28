-- Supply Chain & Inventory Optimization
-- 06: Warehouse Analysis

-- 1. Inventory stock by warehouse
SELECT
    w.warehouse_name,
    w.location,
    SUM(i.stock_quantity) AS total_stock_units,
    SUM(i.stock_quantity * p.unit_cost) AS inventory_value
FROM warehouses w
JOIN inventory i
    ON w.warehouse_id = i.warehouse_id
JOIN products p
    ON i.product_id = p.product_id
GROUP BY
    w.warehouse_id,
    w.warehouse_name,
    w.location
ORDER BY inventory_value DESC;

-- 2. Products below warehouse reorder levels
SELECT
    w.warehouse_name,
    p.product_name,
    i.stock_quantity,
    i.reorder_level,
    i.reorder_level - i.stock_quantity AS shortage_units,
    (i.reorder_level - i.stock_quantity) * p.unit_cost
        AS estimated_replenishment_cost
FROM inventory i
JOIN products p
    ON i.product_id = p.product_id
JOIN warehouses w
    ON i.warehouse_id = w.warehouse_id
WHERE i.stock_quantity < i.reorder_level
ORDER BY estimated_replenishment_cost DESC;

-- 3. Warehouse-level inventory summary
SELECT
    w.warehouse_name,
    COUNT(DISTINCT i.product_id) AS products_stored,
    SUM(i.stock_quantity) AS total_stock_units,
    COUNT(*) FILTER (
        WHERE i.stock_quantity < i.reorder_level
    ) AS products_below_reorder_level
FROM warehouses w
JOIN inventory i
    ON w.warehouse_id = i.warehouse_id
GROUP BY
    w.warehouse_id,
    w.warehouse_name
ORDER BY total_stock_units DESC;
