-- =====================================================
-- Supply Chain & Inventory Optimization
-- 01: Database Setup and Table Structure
-- Database: supply_chain_db
-- DBMS: PostgreSQL
-- =====================================================

-- Project tables:
-- products
-- inventory
-- orders
-- suppliers
-- warehouses
-- product_suppliers
-- purchase_orders
--
-- Note: This script inspects the existing database structure.
-- It does not create or modify tables.

-- Database was created separately in PostgreSQL.
-- Connect to supply_chain_db before running these queries.

-- View all project tables
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;

-- View products table structure
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'products'
ORDER BY ordinal_position;

-- View inventory table structure
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'inventory'
ORDER BY ordinal_position;

-- View orders table structure
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'orders'
ORDER BY ordinal_position;

-- View suppliers table structure
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'suppliers'
ORDER BY ordinal_position;

-- View warehouses table structure
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'warehouses'
ORDER BY ordinal_position;

-- View product_suppliers table structure
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'product_suppliers'
ORDER BY ordinal_position;

-- View purchase_orders table structure
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'purchase_orders'
ORDER BY ordinal_position;
