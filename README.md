# Olist E-Commerce Operations, Logistics & Customer Retention Analysis

An end-to-end SQL and Tableau business intelligence case study analyzing ~100,000 orders across a 9-table Brazilian e-commerce relational database (2016–2018) to uncover revenue drivers, regional delivery bottlenecks, customer retention gaps, and review score sensitivity.

**Live Interactive Dashboard:** [View on Tableau Public](https://public.tableau.com/app/profile/joshua.toler6279/viz/OlistE-CommerceOperationsandRetentions/OlistE-CommerceDashboard)

![Olist E-Commerce Operations & Retention Dashboard](Olist%20E-Commerce%20Dashboard.png)

---

## Executive Summary & Key Findings

* **Revenue Concentration & Scale:** Olist generated **$15.37M** in total gross revenue across **93,104** unique customers, peaking in **November 2017** (Black Friday surge) before stabilizing at a ~$1M+ monthly run rate in 2018.
* **Severe Customer Retention Deficit:** **~97%** of customers are one-time buyers, leaving substantial repeat revenue unrealized due to limited post-purchase engagement and shipping friction.
* **Logistics Delays Drive 1-Star Reviews:** On-time and early deliveries maintain an average review score above **4.0 / 5.0**, whereas orders delayed **4–7 days** or **8+ days** drop sharply below **2.2 / 5.0**, with 1-star review rates surging past **60%–70%**.
* **Regional Bottlenecks & Top Categories:** Top categories led by *Health & Beauty (`beleza_saude`)*, *Watches & Gifts (`relogios_presentes`)*, and *Bed, Bath & Table (`cama_mesa_banho`)* account for the majority of total revenue, while northern and northeastern Brazilian states experience disproportionately higher late-delivery rates than southern hubs.

---

## Tech Stack & Architecture

* **Database & SQL:** MySQL 8.0, MySQL Workbench (relational schema design, CSV bulk loading, multi-table joins across 9 normalized tables, CTEs, window functions `LAG()` and `SUM() OVER()`, `CASE` bucketing, date arithmetic with `DATEDIFF()`)
* **BI & Visualization:** Tableau Public (interactive 2x2 executive dashboard, custom geographic country disambiguation, dual-axis combo chart, cross-filtering choropleth map)

### Relational Data Model (9 Tables)
* `orders` — Order lifecycle timestamps (purchase, approval, carrier handoff, customer delivery, estimated delivery)
* `order_items` — Line-item pricing, freight value, product IDs, and seller IDs
* `order_payments` — Payment methods, installment counts, and transaction values
* `order_reviews` — Customer satisfaction scores (1–5 stars) and review timestamps
* `customers` — Customer unique IDs, city, state, and zip code prefixes
* `sellers` — Seller locations and zip code prefixes
* `products` — Product dimensions, weight, and Portuguese category keys
* `product_category_name_translation` — Portuguese-to-English category mappings
* `geolocation` — Brazilian zip code latitude/longitude coordinates

---

## SQL Methodology & Analytical Modules

1. **Database Schema & CSV Ingestion (`Database Setup.sql`)**
   * Created the relational schema, primary/foreign key constraints, and bulk-loaded all 9 raw Olist CSV tables into MySQL 8.0.
2. **Data Audit & Schema Validation (`Data Audit and Cleaning SQL.sql`)**
   * Verified row counts, key integrity, null timestamp patterns on canceled/undelivered orders, and deduplicated `customer_unique_id` vs. per-order `customer_id`.
3. **Monthly Revenue & MoM Growth (`MoM Revenue Growth ecommerce.sql`)**
   * Aggregated monthly delivered order volume and gross revenue using CTEs and `LAG()` window functions to quantify month-over-month growth rates and seasonal spikes.
4. **Regional Delivery Performance (`Delivery Performance by State ecommerce.sql`)**
   * Computed actual vs. estimated delivery lead times (`DATEDIFF`) and late-delivery percentages across all 27 Brazilian states to isolate geographic fulfillment risk.
5. **Product Category Revenue & Cumulative Share (`Product Category Revenue ecommerce.sql`)**
   * Ranked product categories by total revenue and units sold, applying cumulative window sums (`SUM() OVER()`) to identify the top revenue-generating categories.
6. **Customer Repeat Purchase Behavior (`Customer Repeat Purchase Behavior ecommerce.sql`)**
   * Segmented `customer_unique_id` into **One-Time Buyers** vs. **Repeat Buyers** to measure customer share, revenue share, and average spend per customer.
7. **Delivery Speed vs. Customer Satisfaction (`Customer Review Order Delivery ecommerce.sql`)**
   * Bucketed orders into 6 delivery timing tiers (*Early 7+ days* through *Severely Late 8+ days*) and calculated average review scores alongside 1-star review incidence.

---

## Business Recommendations

1. **Prioritize Carrier Diversification in High-Delay States:** Reallocate shipping volume away from underperforming regional carriers in northern/northeastern states and build realistic buffer days into checkout delivery estimates to prevent expectation gaps.
2. **Trigger Proactive Delay Recovery Workflows:** Automatically issue shipping fee credits or discount vouchers when an order falls more than **2 days** behind its delivery schedule, intercepting dissatisfaction before it converts into a 1-star review.
3. **Launch Post-Purchase Repeat Buyer Campaigns:** Target high-spend one-time buyers in top categories (*Health & Beauty*, *Home Decor*, *Sports & Leisure*) with 30- and 60-day replenishment or cross-sell incentives to lift the repeat purchase rate from ~3%.

---

## Repository Structure

* `/sql` — Modular MySQL 8.0 scripts for schema setup, data validation, KPI aggregation, and window-function analysis
* `/data_exports` — Clean, aggregated CSV outputs powering each Tableau worksheet
* `Olist E-Commerce Dashboard.png` — High-resolution dashboard preview imageatabase setup, data checks, and metric queries
* `/data_exports` — Aggregated CSV files used to build the Tableau charts
* `Olist E-Commerce Dashboard.png` — Dashboard preview image
