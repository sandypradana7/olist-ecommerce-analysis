# Olist E-Commerce Data Analysis

An end-to-end data analysis project using **SQL (SQLite)** and **Python** to explore order activity, payment methods, product categories, customer reviews, sellers, and delivery performance in the Olist e-commerce dataset.

## Project Overview

This project uses SQL to query and summarize the data, then Python to load the exported query results and build visualizations. The dashboard brings key e-commerce indicators together in one view.

### Tools & Technologies

- **SQLite** — querying and aggregating relational data
- **DBeaver** — database exploration and SQL execution
- **Python** — data preparation and visualization
- **Pandas** — loading and manipulating query results
- **Matplotlib** — charts and dashboard design
- **Jupyter Notebook** — analysis workflow

## Dashboard Preview

![Olist E-Commerce Dashboard](Visualizations/olist_analytics_dashboard.png)

The dashboard includes:
- Total orders
- Delivered order rate
- On-time delivery rate
- Average delivery time
- Monthly order trend (January 2017–August 2018)
- Payment method distribution
- Top 5 product categories by sales value
- Customer review score distribution
- Delivery performance
- Top 5 sellers by order-item records
- Top 10 customer states
- Order status distribution

## Key Findings

The following findings are based on the SQL query outputs used in this project:

| Metric | Result |
|---|---:|
| Total orders | 99,441 |
| Delivered orders | 96,478 |
| Delivered order rate | 97.02% |
| On-time deliveries | 89,936 |
| Late deliveries | 6,534 |
| On-time delivery rate* | 93.23% |
| Average delivery time | 12.56 days |
| Average review score | 4.09 |
| Credit card transactions | 76,795 |

\*The on-time delivery rate is calculated only from delivered orders with both actual and estimated delivery dates available (96,470 orders). Delivery and estimated dates are compared by calendar date.

### Additional Observations

- The `beleza_saude` product category had the highest sales value among the categories in the query output: **1,258,681.34**.
- The most common customer review score was **5**, with **57,328** reviews.
- São Paulo (`SP`) had the highest number of customers in the state-level query output: **40,302** unique customers.

### Delivery Delay and Review Score

| Delivery status | Reviews | Average score |
|---|---:|---:|
| On time | 89,944 | 4.29 |
| Late | 6,409 | 2.27 |

Late orders received noticeably lower review scores. This is an association and does not prove that delays alone caused the lower scores.

## Recommendations

- Prioritize reducing late deliveries (6.8%), since late orders average 2.27 stars against 4.29 for on-time orders.
- Break down late deliveries by state and seller to find where delays concentrate.
- Prepare capacity ahead of November; monthly orders peaked at 7,544 in November 2017.

## SQL Analysis

The SQL script contains queries covering:

1. Database table exploration and table structure
2. Total orders and order status distribution
3. Customer and payment analysis
4. Product performance and category sales
5. Monthly order trends
6. Delivery duration and delivery punctuality
7. Repeat customers and customer geographic distribution
8. Seller performance and seller geographic distribution
9. Customer review distribution and average score
10. Basic data quality checks, including missing purchase timestamps and duplicate order IDs
11. Review score comparison between on-time and late deliveries

The Python notebook reads the exported SQL results from CSV files. It does not establish a live connection to the SQLite database.

## Repository Structure

```text
olist-ecommerce-analysis/
│
├── SQL/
│   ├── olist_analysis.sql
│   └── CSV FINAL/
│       ├── hasil_query4.csv
│       ├── hasil_query5.csv
│       ├── hasil_query8.csv
│       ├── hasil_query11.csv
│       ├── hasil_query12.csv
│       ├── hasil_query14.csv
│       ├── hasil_query15.csv
│       ├── hasil_query17.csv
│       ├── hasil_query18.csv
│       └── hasil_query20.csv
│
├── Python/
│   └── olist_analysis.ipynb
│
├── Visualizations/
│   ├── olist_analytics_dashboard.png
│   └── [individual chart images]
│
└── README.md
```

The notebook currently uses these exported query-result files: `hasil_query4.csv`, `hasil_query5.csv`, `hasil_query8.csv`, `hasil_query11.csv`, `hasil_query12.csv`, `hasil_query14.csv`, `hasil_query15.csv`, `hasil_query17.csv`, `hasil_query18.csv`, and `hasil_query20.csv`. Include these files in `SQL/CSV FINAL/` so the notebook can load the data using its relative path.

## How to Run

1. Clone or download this repository.
2. Open the project in Jupyter Notebook.
3. Install the required Python libraries:

   ```bash
   pip install pandas numpy matplotlib
   ```

4. Make sure the exported CSV files are stored in `SQL/CSV FINAL/`.
5. Run the notebook cells in order.

The notebook saves the dashboard and individual chart images to the `Visualizations/` folder.

## Data Notes & Limitations

- The analysis is based on the available Olist dataset and should not be interpreted as a real-time view of current business operations.
- The on-time delivery percentage uses only records with the required actual and estimated delivery dates.
- The seller ranking counts order-item records; it is not a count of distinct customers or necessarily a count of individual product units.
- Product category sales are calculated from item `price` values in the SQL query; they should not be interpreted as profit or net revenue.
- Customer and seller identifiers are anonymized IDs.
- The currency label shown in the dashboard is R$ as represented in the notebook; confirm the dataset's currency convention before comparing these values with other currencies.

## Author

**Sandy Yuliadi Pradana**  
Mathematics Graduate | Aspiring Data Analyst

- GitHub: [sandypradana7](https://github.com/sandypradana7)
- LinkedIn: [Sandy Yuliadi Pradana](https://www.linkedin.com/in/sandy-pradana16/)
