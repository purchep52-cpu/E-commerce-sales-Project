# E-commerce-sales-Project

# 🛒 E-Commerce Sales Analysis
### Brazilian Olist Dataset · MySQL 8.0 + Excel · 100,000+ Orders

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=flat&logo=mysql&logoColor=white)
![Excel](https://img.shields.io/badge/Excel-Data%20Analysis-217346?style=flat&logo=microsoftexcel&logoColor=white)
![Status](https://img.shields.io/badge/Status-Complete-22c55e?style=flat)
![Dataset](https://img.shields.io/badge/Dataset-Kaggle%20Olist-20BEFF?style=flat&logo=kaggle&logoColor=white)

---

## 📌 Project Overview

This project analyzes **96,478 real Brazilian e-commerce orders** totalling **R$13,221,498** from the Olist marketplace (Sep 2016–Aug 2018). Using MySQL for data extraction and Excel for visualization, I uncovered actionable insights on revenue trends, delivery performance, and product category performance.

**Business Question:** *What drove Olist's revenue growth between 2016 and 2018, and where are the biggest opportunities to improve customer experience?*

---

## 🔍 Key Findings

| # | Finding | Impact |
|---|---------|--------|
| 📈 | Revenue grew from **R$135 (Sep 2016)** to a peak of **R$987,765 (Nov 2017)** | Massive growth over 2 years — Q4 2017 was the strongest month |
| 🏆 | **Beleza & Saúde (Health & Beauty)** is the #1 category at R$1,258,681 across 8,836 orders | Closely followed by Relógios & Presentes at R$1,205,006 |
| ✅ | **97.0%** of all orders successfully delivered — only **0.6%** cancelled | 96,478 total delivered orders — very healthy fulfilment rate |
| 🗺 | **Roraima** waits **29.3 days** vs **São Paulo** only **8.7 days** | 3.4× delivery gap — remote states severely underserved |
| 💰 | Total revenue across all periods: **R$13,221,498** from **96,478 orders** | Avg order value of R$113.12 per order |

---

## 💡 Recommendations

1. **Capitalise on Q4 peak** — November 2017 was the best month at R$987,765. Double marketing spend in October–November each year to maximise the seasonal spike.

2. **Fix the remote delivery gap** — Roraima and Amapá wait 3.4× longer than São Paulo. Partnering with local last-mile carriers in northern states could significantly improve customer satisfaction.

3. **Invest in top 3 categories** — Health & Beauty, Watches & Gifts, and Bed & Bath drive **41.3%** of total revenue. Prioritising inventory and promotions here offers the highest ROI.

---

## 🗂 Dataset

| Table | Rows | Description |
|-------|------|-------------|
| `olist_orders_dataset.csv` | 99,441 | Order status, timestamps, customer IDs |
| `olist_order_items_dataset.csv` | 112,650 | Items, prices, product IDs per order |
| `olist_products_dataset.csv` | 32,951 | Product categories |
| `olist_customers_dataset.csv` | 99,441 | Customer location by state |

**Source:** [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) — Kaggle

---

## 🛠 Tools Used

| Tool | Purpose |
|------|---------|
| MySQL 8.0 | Data storage, querying, window functions, CTEs |
| MySQL Workbench | Query editor and CSV export |
| Microsoft Excel | Charts, pivot tables, KPI dashboard |
| GitHub | Version control and portfolio publishing |

---

## 📊 Sample Query — Rolling 3-Month Average *(CTE + Window Function)*

The most advanced query in this project — uses a CTE to build a monthly summary, then applies a rolling average window function to smooth the revenue trend.

```sql
WITH monthly AS (
SELECT 
  DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
  ROUND(SUM(i.price),2) AS total_revenue
FROM orders AS o
JOIN items AS I ON o.order_id = i.order_id
WHERE o.order_status= 'delivered'
GROUP BY month
 )

SELECT
 month,
 total_revenue,
 ROUND(
 AVG(total_revenue) OVER(
 ORDER BY month 
 ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)
 ,2) AS rolling_3mon_avg
FROM monthly
ORDER BY month;
```

👉 👉 [View all 5 queries in data_analysis.sql](./sql/data_analysis.sql)

---

## 📁 Repository Structure

```
ecommerce-sql-analysis/
│
├── 📁 charts/
    ├──3-mnt_rolling_avg.png     # Marked line chart- monthly vs 3 mnonth rolling avg
│   ├── Monthly_revenue_trend.png # Line chart — revenue trend
│   ├── summary.png                #KPI findings and recommendations
│   ├── order_status.png          # Pie chart — status breakdown
│   └── top_categories.png        # Bar chart — top 10 categories
├── 📁 data/
├── 📁 excel/
   ├── Ecommerce-analysis.xlsx    # Excel workbook with 6 sheets + charts
├── 📁 sql/
   ├── creating_tables.sql
│  ├──data_analysis.sql          # All 5 SQL queries with comments
│  └──loading_tables.sql
└── 📄 README.md                 # This file
```

---

## 📈 Excel Dashboard

The Excel workbook contains **6 sheets:**

| Sheet | Contents |
|-------|---------|
| 📋 Summary | KPI cards, Key Findings, Recommendations |
| 📈 Monthly Revenue | Revenue by month + line chart |
| 📊 Top Categories | Top 10 categories + bar chart |
| 🍩 Order Status | Status breakdown + donut chart |
| 🗺 Delivery by State | Avg delivery days + colour-coded bar chart |
| 📉 Rolling Avg | Monthly revenue vs 3-month rolling average |

---


---

*Analysis completed using MySQL 8.0 and Microsoft Excel · Dataset: Kaggle Olist Brazilian E-Commerce · 2016–2018*
