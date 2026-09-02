# Day 3: SQL for Data Analysis

## Objective
Use SQL queries to extract, manipulate, and analyze structured data from a relational database.

## Tools Used
- **SQLite (via VS Code Terminal):** Chosen for its lightweight, serverless architecture which allows for rapid testing and clean CLI output formatting.

## Project Execution
I created a mock E-commerce database simulating Users, Products, and Orders. The analysis script (`ecommerce_analysis.sql`) covers:
- **Schema Creation & Data Insertion:** Built normalized tables with Foreign Key relationships.
- **Query Optimization:** Created indexes on frequently queried columns (`user_id`, `category`).
- **Abstraction:** Built a `Revenue_By_Category` view to simplify downstream reporting.
- **Advanced Querying:** Utilized `JOIN`s, nested subqueries, aggregations (`SUM`, `AVG`), and `HAVING` clauses to extract business insights like Customer Lifetime Value (CLV) and category market share.

---

## Interview Questions

**1. What is the difference between WHERE and HAVING?**
`WHERE` filters individual rows *before* any grouping or aggregations take place. `HAVING` is used to filter aggregated data *after* the `GROUP BY` clause has been applied (e.g., finding users whose `SUM(purchases) > 500`).

**2. What are the different types of joins?**
- **INNER JOIN:** Returns only records that have matching values in both tables.
- **LEFT JOIN:** Returns all records from the left table, and the matched records from the right table (unmatched right side becomes NULL).
- **RIGHT JOIN:** Returns all records from the right table, and the matched records from the left table.
- **FULL OUTER JOIN:** Returns all records when there is a match in either left or right table.

**3. How do you calculate average revenue per user in SQL?**
You can calculate this by taking the total revenue and dividing it by the distinct number of users:
`SELECT SUM(price * quantity) / COUNT(DISTINCT user_id) AS arpu FROM Orders JOIN Products ON Orders.product_id = Products.product_id;`

**4. What are subqueries?**
A subquery is a nested query embedded within another SQL query (usually in the `SELECT`, `FROM`, or `WHERE` clause). They are used to perform operations in sequential steps, such as filtering a main query based on the aggregated results of a secondary query.

**5. How do you optimize a SQL query?**
- Create **Indexes** on columns frequently used in `WHERE`, `JOIN`, or `ORDER BY` clauses.
- Avoid using `SELECT *`; explicitly select only the necessary columns.
- Minimize the use of complex subqueries by replacing them with `JOIN`s where appropriate.
- Filter data as early as possible using `WHERE` before applying `JOIN`s or `GROUP BY`.

**6. What is a view in SQL?**
A view is a virtual table based on the result-set of a pre-written SQL query. It does not store data itself but simplifies complex queries, improves readability, and restricts access to specific underlying data.

**7. How would you handle null values in SQL?**
I filter them out using `IS NULL` or `IS NOT NULL`. When performing calculations, I use functions like `COALESCE(column_name, 0)` or `IFNULL()` to replace the NULLs with a default value so they don't break aggregations.