# Supply Chain & Inventory Optimization

**An end-to-end Data Analytics project using PostgreSQL, SQL, and Power BI.**

## Project Overview

This project analyzes supply chain operations to identify inventory shortages, evaluate supplier performance, monitor procurement costs, and improve warehouse inventory management.

The goal is to turn operational data into actionable business insights using SQL analysis and interactive Power BI dashboards.

## Tools & Technologies

- **Database:** PostgreSQL
- **Query Language:** SQL
- **Visualization:** Microsoft Power BI
- **Data Modeling & Calculations:** DAX
- **Data Format:** CSV

## Business Problems Addressed

1. Which products have insufficient inventory?
2. How much customer demand is currently outstanding?
3. Which products require urgent replenishment?
4. Which suppliers have the best delivery performance?
5. How much is being spent on procurement?
6. Which warehouses have inventory below reorder levels?
7. Can warehouse stock transfers reduce purchasing costs?

## Key Business Insights

| KPI | Result |
|---|---:|
| Total Stock Units | 589 |
| Inventory Valuation | ₹4,014,750 |
| Procurement Spending | ₹4,734,700 |
| Outstanding Customer Demand | 146 units |
| Customer Demand Shortage | 28 units |
| Estimated Demand Replenishment Cost | ₹101,200 |
| On-Time Supplier Delivery | 63.64% |
| Average Delay of Late Supplier Deliveries | 2.75 days |

### Important Findings

- Webcams have an outstanding demand shortage of 18 units.
- Routers have a shortage of 8 units.
- Graphics cards have a shortage of 2 units.
- Three products require urgent replenishment.
- Eight warehouse-product combinations are below their reorder levels.
- Potential warehouse transfers can reduce additional purchasing requirements.

## Power BI Dashboard

The dashboard contains four analytical pages.

### 1. Executive Overview

![Executive Overview](screenshots/executive_overview.png)

Provides a high-level view of inventory, procurement, outstanding demand, and inventory shortages.

### 2. Supplier Performance

![Supplier Performance](screenshots/supplier_performance.png)

Analyzes supplier spending, delivery performance, ratings, and late deliveries.

### 3. Inventory & Replenishment

![Inventory & Replenishment](screenshots/inventory_replenishment.png)

Identifies stock shortages, product-level risks, and replenishment priorities.

### 4. Order & Delivery Analysis

![Order & Delivery Analysis](screenshots/order_delivery_analysis.png)

Analyzes customer order status, demand patterns, and delivery performance.

## Repository Structure

```text
supply-chain-inventory-optimization/
│
├── data/
│   ├── products.csv
│   ├── inventory_export.csv
│   ├── orders.csv
│   ├── suppliers.csv
│   ├── warehouses.csv
│   ├── product_suppliers_export.csv
│   └── purchase_orders.csv
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_inventory_analysis.sql
│   ├── 03_demand_analysis.sql
│   ├── 04_supplier_analysis.sql
│   ├── 05_replenishment_analysis.sql
│   └── 06_warehouse_analysis.sql
│
├── powerbi/
│   └── supply_chain_dashboard.pbix
│
├── screenshots/
│   ├── executive_overview.png
│   ├── supplier_performance.png
│   ├── inventory_replenishment.png
│   └── order_delivery_analysis.png
│
└── documentation/
    └── project_insights.md
```

## Business Recommendations

- Prioritize replenishment of critical products.
- Improve supplier delivery reliability.
- Use warehouse stock transfers before placing new purchase orders.
- Monitor inventory levels and reorder points.
- Use demand trends to improve procurement planning.

## Project Outcome

This project demonstrates practical skills in SQL querying, data analysis, inventory management, supplier performance evaluation, DAX calculations, and business intelligence reporting.

**Project Type:** Data Analytics Portfolio Project

**Data:** Sample dataset created for analytical and portfolio demonstration purposes.
