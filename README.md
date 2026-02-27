# 🛒 E-Commerce Sales Analysis
### Tools: MySQL · Microsoft Excel · Power BI
### Dataset: Superstore Sales | 9,994 Orders | 4 Years of Data

---

## 📌 Project Overview

Analyzed 4 years of e-commerce sales data for a US-based retail company to identify
revenue trends, profitability drivers, and loss-making patterns across product categories,
regions, and customer segments.

**Business Problem:** The company was generating high sales volume but thin profit margins.
Leadership needed to understand *why* — and where to focus to improve profitability.

---

## 🔍 Key Business Insights

| # | Insight | Impact |
|---|---------|--------|
| 1 | **Furniture category** has highest discount rate (avg 27%) but **lowest profit margin (2.5%)** | Pricing strategy review needed |
| 2 | **Technology** drives 37% of total revenue with 17% profit margin — highest performing category | Increase marketing investment |
| 3 | **30%+ discount orders** generate negative profit (-₹23K loss) despite high sales volume | Discount policy needs cap at 20% |
| 4 | **West region** leads in revenue but Central region has highest profit margin | Regional strategy misaligned |
| 5 | **Tables sub-category** is the single biggest loss-maker (-$17,725 total loss) | Consider discontinuing or repricing |

---

## 📊 Dashboard Pages (Power BI)

**Page 1 — Executive Summary**
- Total Revenue, Profit, Margin % KPI cards
- Revenue vs Profit trend line (monthly)
- Revenue by Category donut chart

**Page 2 — Product & Category Analysis**
- Sub-category profit margin bar chart
- Top 10 products by revenue
- Bottom 10 loss-making products
- Discount impact on profit scatter

**Page 3 — Regional & Customer Analysis**
- Revenue by State map
- Customer segment comparison
- Shipping mode performance table

---

## 🗂️ Project Structure

```
ecommerce-sales-analysis/
├── README.md
├── sql/
│   └── analysis.sql          ← 12 analysis queries with business insights
├── data/
│   └── superstore.csv        ← Download from Kaggle (link below)
└── powerbi/
    └── dashboard_preview.png ← Dashboard screenshot
```

---

## 🚀 How to Run This Project

**Step 1 — Get the Dataset**
Download from Kaggle:
https://www.kaggle.com/datasets/vivek468/superstore-dataset-final

**Step 2 — Load into MySQL**
```sql
CREATE DATABASE ecommerce_db;
USE ecommerce_db;
-- Then use MySQL Workbench Table Import Wizard to load superstore.csv
```

**Step 3 — Run SQL Analysis**
Open `sql/analysis.sql` in MySQL Workbench and run queries one by one.

**Step 4 — Open Power BI Dashboard**
Connect Power BI to MySQL database → load superstore table → build visuals.

---

## 📈 Excel Analysis Performed

- Pivot Table: Revenue & Profit by Category × Region
- YoY Revenue Growth % using XLOOKUP
- Conditional formatting on profit margin (Red/Yellow/Green)
- Discount tier analysis using nested IF formulas
- Top 10 / Bottom 10 product ranking

---

## 🛠️ Tools & Skills Demonstrated

| Tool | Usage |
|------|-------|
| **MySQL** | 12 analytical queries — aggregations, CASE WHEN, DATE functions, CTEs |
| **Excel** | Pivot Tables, XLOOKUP, conditional formatting, charts |
| **Power BI** | 3-page dashboard, DAX measures, slicers, map visual |

---

## 📂 Dataset Source
- **Name:** Sample Superstore Dataset
- **Source:** Kaggle — https://www.kaggle.com/datasets/vivek468/superstore-dataset-final
- **Size:** 9,994 rows × 21 columns
- **Period:** 2014–2017

---

*Project by Deepak Dwivedi | Data Analyst Portfolio*
*LinkedIn: linkedin.com/in/deepak-dwivedi1k*
*GitHub: github.com/dwivedid410-source*
