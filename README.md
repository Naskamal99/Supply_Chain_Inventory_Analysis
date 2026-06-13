# Supply Chain Inventory & Stockout Risk Analysis

## Project Overview
This project focuses on warehouse operations, inventory control, and supply chain performance using an operational retail dataset. The objective was to clean raw data, calculate financial capital exposure, isolate immediate warehouse stockout risks, and evaluate international supplier delivery performance.

## Tech Stack Used
* **Advanced Excel:** Data validation, formatting standardisation, conditional text generation, and KPI summary tables.
* **SQL (SQLite Studio):** Database table creation, relational schema matching (`JOIN`), conditional risk segmentation (`CASE WHEN`), and conditional group aggregations (`GROUP BY` / `HAVING`).
* **Tableau Desktop:** Executive-facing dashboard deployment, operational heatmaps, capital concentration grids, and supplier delay tracking.

## Core SQL Queries & Data Engineering
The production-ready scripts created for this analysis include:
1. **Financial Asset Exposure:** Aggregate calculation of total tied-up inventory value grouped by vendor.
2. **Stockout Risk Mapping:** A conditional evaluation engine flagging items falling below minimum safe reorder thresholds.
3. **Relational Schema Integration:** Executing multi-table joins to map products to international supplier headquarter origins.
4. **Volume Bottleneck Isolation:** Filtering global supply channels handling high-volume distributions (>500 units) to monitor risk.

*All structural queries can be viewed directly in the `inventory_queries.sql` file in this repository.*

## Key Insights & Business Recommendations
* **Delivery Bottleneck Identified:** Operational analysis highlights **WarePlus (Canada)** as the highest bottleneck risk. They hold the highest total number of urgent "Needs Reorder" items, yet they maintain the slowest average shipping turnaround time (over 13 days). *Action Plan: Renegotiate shipping SLAs or shift high-velocity items to local lines.*
* **Capital Concentration Exposure:** Financial profiling shows that the vast majority of warehouse capital investment is concentrated within just two vendors: **SupplyCo** and **DirectGoods**. *Action Plan: Establish secondary backup supplier channels to protect business continuity against unexpected vendor operational shutdowns.*
## Live Interactive Dashboard
View and interact with the full dashboard online here:  
https://public.tableau.com/views/EnterpriseInventoryOverview/InventorySupplierperformanceDashboard?:language=en-GB&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link 
