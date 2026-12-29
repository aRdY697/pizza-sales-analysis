# Pizza Sales Analysis (2015)

An end-to-end analysis of one year of orders from a pizza restaurant. I cleaned and explored the data in Python, checked every number with SQL Server queries, and built a two-page Tableau dashboard.

**Headline numbers:** $817,860 revenue, 21,350 orders, 49,574 pizzas sold, $38.31 average order value, 2.32 pizzas per order.

## Questions I wanted to answer

1. How big is the business (revenue, orders, pizzas sold, average order value)?
2. Which categories and sizes earn the most?
3. When is the shop busiest by hour, day and week?
4. Which pizzas sell best and worst?

## What I found

- **Categories are close.** Classic leads with 26.9% of sales, then Supreme (25.5%), Chicken (24.0%) and Veggie (23.7%).
- **Size matters more.** Large pizzas bring in 45.9% of revenue and medium 30.5%. XL and XXL together are under 2%.
- **Two rushes.** Lunch (12 to 2 PM) and early evening (5 to 7 PM) carry most of the sales.
- **Friday is the busiest day** (3,538 orders) and Sunday the quietest (2,624).
- **Week 48 (Thanksgiving week) peaks** at 491 orders. Weeks 1 and 53 look low only because they are partial weeks.
- **The Thai Chicken Pizza earns the most** ($43.4K). **The Brie Carre Pizza is last** on revenue, quantity and orders.

## Data

Source file: `pizza_sales.csv` with 48,620 rows and 12 columns, one row per pizza line in an order.

Cleaning done in the notebook:

- Checked for missing values and duplicates (none) and confirmed `quantity * unit_price = total_price` on every row.
- Standardised column names and converted `pizza_id`, `order_id` and `quantity` from float to integer.
- Fixed mixed date separators in `order_date` and parsed with `dayfirst=True`.
- Added `order_hour`, `day_name` and ISO `week`.

The cleaned file is `pizza_sales_clean` (15 columns, same 48,620 rows).

## Project structure

```
pizza-sales-analysis/
|-- data/
|   |-- pizza_sales.csv
|   |-- pizza_sales_clean.csv
|   `-- pizza_sales_clean.xlsx
|-- notebooks/
|   `-- pizza_sales_eda.ipynb
|-- sql/
|   |-- pizza_sales_analysis.sql
|   `-- pizza_sales_sql_report.pdf
|-- dashboard/
|   |-- pizza_sales_dashboard.twbx
|   |-- home_dashboard.jpg
|   `-- best_dashboard.jpg
|-- charts/
|   |-- revenue_by_category.jpg
|   |-- pizzas_sold_by_hour.jpg
|   |-- orders_by_day.jpg
|   `-- orders_by_week.jpg
`-- Pizza_Sales_Project_Report.pdf
```

## Tools

- Python 3 (pandas, matplotlib, openpyxl) in Jupyter
- Microsoft SQL Server 2025 Express with SSMS (T-SQL)
- Tableau

## Dashboard preview

![Dashboard page 1](dashboard/home_dashboard.jpg)

![Dashboard page 2](dashboard/best_dashboard.jpg)

## Challenges

- The mixed date formats had to be fixed before any time-based work. Reading 05-01-2015 the wrong way round would have moved sales into the wrong months.
- One order has several rows, so orders have to be counted with `COUNT(DISTINCT order_id)`. I kept checking until SQL and Python both gave 21,350.
- ISO weeks 1 and 53 are partial weeks, so I labelled them rather than treating them as real drops.

## Limitations

- One restaurant and one year of data, so seasonality cannot be separated from one-off events.
- No cost or customer data, so I can talk about revenue but not profit.
- The dips in week 39 and weeks 41 to 44 show up in the data, but the data does not explain them.

## Next steps

- Monthly revenue view
- Basket analysis (which pizzas are ordered together)
- Margin analysis if cost data is available
- Weekly order forecasting

## Full report

The full write-up is in [`Pizza_Sales_Project_Report.pdf`](Pizza_Sales_Project_Report.pdf).

## Author

GitHub: [aRdY697](https://github.com/aRdY697/)
