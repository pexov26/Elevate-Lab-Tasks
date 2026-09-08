-- DATA ANALYST INTERNSHIP TASK 6: Sales Trend Analysis Using Aggregations
-- Objective: Analyze monthly revenue and order volume.

-- Query 1: Monthly Revenue and Order Volume
-- Groups data by year and month to track overall growth over time.
SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    COUNT(DISTINCT order_id) AS order_volume,
    SUM(amount) AS total_revenue
FROM 
    orders
GROUP BY 
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY 
    order_year ASC, 
    order_month ASC;


-- Query 2: Top 3 Months by Sales
-- Identifies the highest-performing months in the dataset.
SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(amount) AS total_revenue
FROM 
    orders
GROUP BY 
    EXTRACT(YEAR FROM order_date),
    EXTRACT(MONTH FROM order_date)
ORDER BY 
    total_revenue DESC
LIMIT 3;