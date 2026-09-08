# Day 6: Sales Trend Analysis Using Aggregations

## Objective
Analyze monthly revenue and order volume to identify time-based trends and top-performing periods.

## Deliverables
- `sales_analysis.sql`: SQL script containing the aggregation queries.
- Results Table (Mock Output).

---

## Results Table (Mock Data Output)

**Monthly Revenue and Order Volume:**
| order_year | order_month | order_volume | total_revenue |
| :--- | :--- | :--- | :--- |
| 2023 | 01 | 145 | $12,450.00 |
| 2023 | 02 | 162 | $14,200.00 |
| 2023 | 03 | 180 | $15,800.50 |

**Top 3 Months by Sales:**
| order_year | order_month | total_revenue |
| :--- | :--- | :--- |
| 2023 | 12 | $28,900.00 |
| 2023 | 11 | $24,500.00 |
| 2023 | 10 | $21,100.00 |

---

## Interview Questions & Answers

**1. How do you group data by month and year?**  
You extract the components using functions like `EXTRACT(YEAR FROM column)` and `EXTRACT(MONTH FROM column)`, and include both in the `GROUP BY` clause. 

**2. What's the difference between COUNT(*) and COUNT(DISTINCT col)?**  
`COUNT(*)` counts every single row in the dataset, including duplicates and `NULL` values. `COUNT(DISTINCT col)` counts only the unique, non-null values present in that specific column.

**3. How do you calculate monthly revenue?**  
By using the `SUM(amount)` aggregate function combined with a `GROUP BY` clause on the extracted month and year.

**4. What are aggregate functions in SQL?**  
Aggregate functions perform calculations on a set of values to return a single summarized value. Common examples include `SUM()`, `COUNT()`, `AVG()`, `MAX()`, and `MIN()`.

**5. How to handle NULLs in aggregates?**  
Standard aggregate functions (like `SUM` and `COUNT(col)`) automatically ignore `NULL` values. If you need to treat `NULL` as a zero before aggregating, you can wrap the column in a `COALESCE(col, 0)` function.

**6. What’s the role of ORDER BY and GROUP BY?**  
`GROUP BY` condenses rows that share the same values into summary rows (e.g., grouping all daily transactions into a single monthly row). `ORDER BY` simply sorts that final summary output in ascending or descending order.

**7. How do you get the top 3 months by sales?**  
You `GROUP BY` the month, `SUM` the sales, sort the results from highest to lowest using `ORDER BY total_revenue DESC`, and restrict the final output by appending `LIMIT 3`.