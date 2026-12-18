-- 1. DATABASE SCHEMA & DATA
CREATE TABLE Users (user_id INTEGER PRIMARY KEY, name TEXT, signup_date DATE);
CREATE TABLE Products (product_id INTEGER PRIMARY KEY, product_name TEXT, category TEXT, price DECIMAL(10, 2));
CREATE TABLE Orders (order_id INTEGER PRIMARY KEY, user_id INTEGER, product_id INTEGER, order_date DATE, quantity INTEGER,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Expanded Mock Data
INSERT INTO Users VALUES (1, 'Alice Smith', '2023-01-15'), (2, 'Bob Johnson', '2023-02-20'), (3, 'Charlie Brown', '2023-03-05'), (4, 'Diana Prince', '2023-04-10'), (5, 'Evan Wright', '2023-05-22');
INSERT INTO Products VALUES (101, 'MacBook Pro', 'Electronics', 1500.00), (102, 'iPhone 14', 'Electronics', 999.00), (103, 'Ergo Chair', 'Furniture', 250.00), (104, 'Standing Desk', 'Furniture', 450.00), (105, 'Coffee Maker', 'Appliances', 80.00), (106, 'Airpods', 'Electronics', 200.00);
INSERT INTO Orders VALUES (1001, 1, 101, '2023-06-01', 1), (1002, 1, 106, '2023-06-05', 2), (1003, 2, 103, '2023-06-10', 1), (1004, 3, 101, '2023-06-12', 1), (1005, 4, 104, '2023-06-15', 1), (1006, 2, 105, '2023-06-18', 1), (1007, 1, 102, '2023-06-20', 1), (1008, 5, 103, '2023-06-22', 2), (1009, 3, 106, '2023-06-25', 1), (1010, 4, 102, '2023-06-28', 1);

-- 2. INDEX CREATION (Optimization)
CREATE INDEX idx_user_id ON Orders(user_id);
CREATE INDEX idx_category ON Products(category);

-- 3. VIEW CREATION (Abstraction)
CREATE VIEW Revenue_By_Category AS
SELECT p.category, SUM(p.price * o.quantity) AS total_revenue
FROM Products p
JOIN Orders o ON p.product_id = o.product_id
GROUP BY p.category;

-- 4. EXECUTIVE QUERIES
SELECT '--- Q1: Premium Products (SELECT, WHERE, ORDER BY) ---' AS 'BUSINESS INSIGHTS';
SELECT product_name, category, price FROM Products WHERE price >= 250 ORDER BY price DESC;

SELECT '--- Q2: Customer Lifetime Value (JOIN, SUM, GROUP BY, HAVING) ---' AS 'BUSINESS INSIGHTS';
SELECT u.name, COUNT(o.order_id) as total_orders, SUM(p.price * o.quantity) as total_spent
FROM Users u
LEFT JOIN Orders o ON u.user_id = o.user_id
LEFT JOIN Products p ON o.product_id = p.product_id
GROUP BY u.name
HAVING total_spent > 500
ORDER BY total_spent DESC;

SELECT '--- Q3: Repeat Buyers (Subquery) ---' AS 'BUSINESS INSIGHTS';
SELECT name as loyal_customers FROM Users WHERE user_id IN (SELECT user_id FROM Orders GROUP BY user_id HAVING COUNT(order_id) > 1);

SELECT '--- Q4: Category Performance (View & Nested Subquery) ---' AS 'BUSINESS INSIGHTS';
SELECT category, total_revenue, ROUND((total_revenue / (SELECT SUM(total_revenue) FROM Revenue_By_Category) * 100), 2) as pct_of_total
FROM Revenue_By_Category ORDER BY total_revenue DESC;
