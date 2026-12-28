-- Supply Chain & Inventory Optimization
-- 04: Supplier Analysis

-- 1. Total procurement spend by supplier
SELECT
    s.supplier_name,
    COUNT(po.po_id) AS total_purchase_orders,
    SUM(po.quantity) AS total_units_purchased,
    SUM(po.quantity * po.unit_cost) AS total_spend
FROM purchase_orders po
JOIN suppliers s
    ON po.supplier_id = s.supplier_id
GROUP BY s.supplier_id, s.supplier_name
ORDER BY total_spend DESC;

-- 2. Supplier delivery performance
SELECT
    s.supplier_name,
    COUNT(*) AS delivered_orders,
    COUNT(*) FILTER (
        WHERE po.actual_delivery_date <= po.expected_delivery_date
    ) AS on_time_orders,
    COUNT(*) FILTER (
        WHERE po.actual_delivery_date > po.expected_delivery_date
    ) AS late_orders,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE po.actual_delivery_date <= po.expected_delivery_date
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS on_time_delivery_percentage
FROM purchase_orders po
JOIN suppliers s
    ON po.supplier_id = s.supplier_id
WHERE po.po_status = 'Delivered'
GROUP BY s.supplier_id, s.supplier_name
ORDER BY on_time_delivery_percentage DESC;

-- 3. Supplier rating and lead time comparison
SELECT
    supplier_name,
    rating,
    lead_time_days
FROM suppliers
ORDER BY rating DESC, lead_time_days ASC;
