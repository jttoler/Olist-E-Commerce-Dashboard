# Olist E-Commerce Operations, Logistics & Customer Retention Analysis

An end-to-end SQL and Tableau project analyzing ~100,000 orders across a 9-table Brazilian e-commerce database (2016–2018) to uncover revenue trends, regional shipping delays, customer repeat-purchase rates, and how delivery times impact customer reviews.

**Live Interactive Dashboard:** [View on Tableau Public](https://public.tableau.com/app/profile/joshua.toler6279/viz/OlistE-CommerceOperationsandRetentions/OlistE-CommerceDashboard)

![Olist E-Commerce Operations & Retention Dashboard](Olist%20E-Commerce%20Dashboard.png)

---

## Executive Summary & Key Findings

* **Revenue Scale & Seasonal Peaks:** Olist generated **$15.37M** in total sales across **93,104** unique customers, peaking in **November 2017** (Black Friday) before settling into a steady ~$1M+ monthly pace in 2018.
* **Low Repeat Customer Rate:** **~97%** of customers only placed a single order, meaning almost all revenue relies on acquiring new shoppers rather than bringing existing customers back.
* **Late Deliveries Drive 1-Star Reviews:** Orders delivered on time or early average above **4.0 / 5.0 stars**, while orders arriving **4–7 days** or **8+ days** past their estimated delivery date drop below **2.2 / 5.0 stars**, with 1-star ratings jumping past **60%–70%**.
* **Top Categories & Regional Delays:** Leading categories like *Health & Beauty (`beleza_saude`)*, *Watches & Gifts (`relogios_presentes`)*, and *Bed, Bath & Table (`cama_mesa_banho`)* drive the largest share of revenue, while northern and northeastern states experience much higher late-delivery rates than southern states.

---

## Tools & Data Structure

* **Database & SQL:** MySQL 8.0, MySQL Workbench (table setup, CSV imports, multi-table joins across 9 tables, CTEs, window functions `LAG()` and `SUM() OVER()`, `CASE` grouping, and `DATEDIFF()` date calculations)
* **Visualization:** Tableau Public (interactive 2x2 dashboard, map visualizations, dual-axis monthly trend chart, and cross-filtering)

### Relational Database (9 Tables)
* `orders` — Order timestamps (purchase, approval, carrier handoff, actual delivery, and estimated delivery)
* `order_items` — Item prices, shipping costs, product IDs, and seller IDs
* `order_payments` — Payment methods, installment counts, and payment totals
* `order_reviews` — Customer review scores (1–5 stars) and timestamps
* `customers` — Unique customer IDs, cities, states, and zip code prefixes
* `sellers` — Seller locations and zip code prefixes
* `products` — Product dimensions, weights, and category names
* `product_category_name_translation` — Portuguese-to-English category translations
* `geolocation` — Brazilian zip code latitude/longitude coordinates

---

## SQL Breakdown

1. **Database Setup (`Database Setup.sql`)**
   * Built the 9-table schema with primary and foreign keys and loaded the raw Olist CSV files into MySQL 8.0.
2. **Data Audit & Cleaning (`Data Audit and Cleaning SQL.sql`)**
   * Checked row counts, verified key relationships, reviewed missing delivery dates on canceled orders, and separated unique customers (`customer_unique_id`) from individual order IDs (`customer_id`).
3. **Monthly Revenue & Growth (`MoM Revenue Growth ecommerce.sql`)**
   * Calculated monthly order counts and revenue totals, using CTEs and `LAG()` to measure month-over-month percentage changes.
4. **Delivery Performance by State (`Delivery Performance by State ecommerce.sql`)**
   * Compared actual delivery dates against estimated delivery dates (`DATEDIFF`) across all 27 Brazilian states to see which regions had the highest late-delivery rates.
5. **Product Category Revenue (`Product Category Revenue ecommerce.sql`)**
   * Ranked product categories by total revenue and units sold, using running totals (`SUM() OVER()`) to see how much revenue comes from the top categories.
6. **Repeat Purchase Behavior (`Customer Repeat Purchase Behavior ecommerce.sql`)**
   * Grouped unique customers into **One-Time Buyers** vs. **Repeat Buyers** to compare customer counts, revenue share, and average spend per customer.
7. **Delivery Speed vs. Customer Reviews (`Customer Review Order Delivery ecommerce.sql`)**
   * Grouped orders into 6 delivery timing buckets (*Early 7+ days* through *Late 8+ days*) and calculated average star ratings and 1-star review percentages for each group.

---

## Practical Recommendations

1. **Improve Carrier Coverage & Delivery Estimates in High-Delay States:** Review shipping partners in northern and northeastern states where late rates are highest, and adjust checkout delivery estimates so customers get more realistic arrival dates.
2. **Send Automatic Updates When Shipments Fall Behind:** Flag orders that fall more than **2 days** behind schedule and send proactive status updates or shipping credits before frustration turns into a 1-star review.
3. **Encourage Second Purchases in Top Categories:** Follow up with one-time buyers in high-volume categories (*Health & Beauty*, *Home Decor*, *Sports & Leisure*) with targeted 30- and 60-day offers to improve the ~3% repeat buyer rate.

---

## Repository Structure

* `/sql` — MySQL 8.0 scripts for database setup, data checks, and metric queries
* `/data_exports` — Aggregated CSV files used to build the Tableau charts
* `Olist E-Commerce Dashboard.png` — Dashboard preview image
