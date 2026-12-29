# pizza-sales-analysis
End-to-end 2015 Pizza Sales Analysis using Python, SQL Server, Excel, and Tableau
# Pizza Sales Analysis (2015)

End-to-end analysis of a full year of pizzeria point-of-sale data (48,620 line items across 21,350 orders in 2015) to evaluate demand patterns, category and size performance, and menu winners vs. underperformers.

## Tools Used
- **Python (Pandas, Matplotlib):** Data audit, cleaning, date/type standardization, and exploratory charts
- **MS SQL Server 2025 Express (SSMS):** KPI reconciliation across 18 T-SQL queries
- **Microsoft Excel:** Native-date workbook preparation for Tableau connectivity
- **Tableau Public:** Interactive two-view executive dashboard

## Key Metrics (2015)
| Metric | Value |
| :--- | ---: |
| Total Revenue | $817,860.05 |
| Total Orders | 21,350 |
| Total Pizzas Sold | 49,574 |
| Average Order Value (AOV) | $38.31 |
| Average Pizzas per Order | 2.32 |

## Key Findings
- **Peak Hours & Days:** Lunch (12–1 PM: 13,189 pizzas) and dinner (5–6 PM: 10,628 pizzas) account for 48.0% of total volume. Friday is the busiest day (3,538 orders) and Sunday is the slowest (2,624 orders).
- **Weekly Trend:** Full-week volume averages ~420 orders and peaks in ISO Week 48 (491 orders, Thanksgiving week). Weeks 1 and 53 are partial 4-day calendar weeks.
- **Category & Size Mix:** Classic leads revenue ($220,053.10; 26.91%), followed by Supreme (25.46%), Chicken (23.96%), and Veggie (23.68%). Large (L) generates 45.89% of revenue, while XL (1.72%) and XXL (0.12%, 28 units) contribute minimal sales.
- **Menu Performance:** The Thai Chicken Pizza leads revenue ($43,434.25), while The Classic Deluxe Pizza leads quantity (2,453) and distinct orders (2,329). The Brie Carre Pizza ranks last across all three metrics ($11,588.50; 490 pizzas; 480 orders).

## Dashboard Preview
### Sales Overview (Home)
![Home Dashboard](dashboard/home_dashboard.jpg)

### Best & Worst Sellers
![Best and Worst Sellers Dashboard](dashboard/best_dashboard.jpg)

> **Interactive Tableau Dashboard:** [Add your Tableau Public link here]

## Project Structure
- `data/` — Raw POS export (`pizza_sales.csv`) and cleaned outputs (`pizza_sales_clean.csv`, `pizza_sales_clean.xlsx`)
- `notebooks/` — Python cleaning and EDA notebook (`pizza_sales_eda.ipynb`)
- `sql/` — 18 T-SQL verification queries (`pizza_sales_analysis.sql`)
- `dashboard/` — Tableau Public dashboard screenshots
- `reports/` — Full project report (`pizza_sales_project_report_final.pdf`) and SQL query output report (`pizza_sales_sql_report.pdf`)
