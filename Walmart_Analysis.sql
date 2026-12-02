-- Creating the database

CREATE DATABASE WalmartDB;

USE WalmartDB;

---- Initial data exploration

SELECT * FROM dbo.walmart_sales;

-- Count total records
SELECT COUNT(*) AS total_records
FROM dbo.walmart_sales;

--Add column date with correct data type

ALTER TABLE dbo.walmart_sales
ADD sales_date DATE;

UPDATE dbo.walmart_sales
SET sales_date = TRY_CONVERT(DATE, [date], 3);

-- Count payment methods and transactions
SELECT
    payment_method,
    COUNT(*) AS no_payments
FROM dbo.walmart_sales
GROUP BY payment_method;

-- Count distinct branches
SELECT COUNT(DISTINCT Branch) AS total_branches
FROM dbo.walmart_sales;

-- Find minimum quantity sold
SELECT MIN(quantity) AS minimum_quantity
FROM dbo.walmart_sales;

--Find distinct cities

SELECT DISTINCT City
FROM dbo.walmart_sales
ORDER BY City;

--Find distinct product categories

SELECT DISTINCT category
FROM dbo.walmart_sales
ORDER BY category;

--Unit price statistics

SELECT
    MIN(unit_price) AS minimum_price,
    MAX(unit_price) AS maximum_price,
    AVG(unit_price) AS average_price
FROM dbo.walmart_sales;

--Quantity statistics

SELECT
    MIN(quantity) AS minimum_quantity,
    MAX(quantity) AS maximum_quantity,
    AVG(quantity) AS average_quantity,
    SUM(quantity) AS total_quantity
FROM dbo.walmart_sales;

--Sales revenue statistics

SELECT
    MIN(Total) AS minimum_sales,
    MAX(Total) AS maximum_sales,
    AVG(Total) AS average_sales,
    SUM(Total) AS total_revenue
FROM dbo.walmart_sales;

--Customer rating statistics

SELECT
    MIN(rating) AS minimum_rating,
    MAX(rating) AS maximum_rating,
    AVG(rating) AS average_rating
FROM dbo.walmart_sales;

--Number of transactions by branch top 5

SELECT TOP 5
    Branch,
    COUNT(DISTINCT invoice_id) AS total_transactions
FROM dbo.walmart_sales
GROUP BY Branch
ORDER BY total_transactions DESC;

--Revenue by branch

SELECT TOP 5
    Branch,
    SUM(Total) AS total_revenue
FROM dbo.walmart_sales
GROUP BY Branch
ORDER BY total_revenue DESC;

--Revenue by product category

SELECT
    category,
    SUM(Total) AS total_revenue
FROM dbo.walmart_sales
GROUP BY category
ORDER BY total_revenue DESC;

--Quantity sold by product category

SELECT
    category,
    SUM(quantity) AS total_quantity
FROM dbo.walmart_sales
GROUP BY category
ORDER BY total_quantity DESC;

--Revenue by payment method

SELECT
    payment_method,
    SUM(Total) AS total_revenue
FROM dbo.walmart_sales
GROUP BY payment_method
ORDER BY total_revenue DESC;

--Revenue by city

SELECT TOP 5
    City,
    SUM(Total) AS total_revenue
FROM dbo.walmart_sales
GROUP BY City
ORDER BY total_revenue DESC;

--Average rating by product category

SELECT
    category,
    AVG(rating) AS average_rating
FROM dbo.walmart_sales
GROUP BY category
ORDER BY average_rating DESC;

--Revenue by date

SELECT
    sales_date,
    SUM(Total) AS daily_revenue
FROM dbo.walmart_sales
WHERE sales_date IS NOT NULL
GROUP BY sales_date
ORDER BY sales_date;

-- Q1: Payment methods, number of transactions and quantity sold

SELECT
    payment_method,
    COUNT(*) AS no_payments,
    SUM(quantity) AS no_qty_sold
FROM dbo.walmart_sales
GROUP BY payment_method;

-- Q2: Highest-rated category in each branch

WITH ranked AS
(
    SELECT
        Branch,
        category,
        AVG(rating) AS avg_rating,
        RANK() OVER (
            PARTITION BY Branch
            ORDER BY AVG(rating) DESC
        ) AS sales_rank
    FROM dbo.walmart_sales
    GROUP BY Branch, category
)
SELECT
    Branch,
    category,
    avg_rating
FROM ranked
WHERE sales_rank = 1;

-- Q3: Busiest day for each branch

WITH daily_transactions AS
(
    SELECT
        Branch,
        DATENAME(WEEKDAY, sales_date) AS day_name,
        COUNT(*) AS no_transactions
    FROM dbo.walmart_sales
    WHERE sales_date IS NOT NULL
    GROUP BY
        Branch,
        DATENAME(WEEKDAY, sales_date)
),
ranked AS
(
    SELECT
        Branch,
        day_name,
        no_transactions,
        RANK() OVER (
            PARTITION BY Branch
            ORDER BY no_transactions DESC
        ) AS sales_rank
    FROM daily_transactions
)
SELECT
    Branch,
    day_name,
    no_transactions
FROM ranked
WHERE sales_rank = 1
ORDER BY Branch;

-- Q4: Total quantity sold per payment method

SELECT
    payment_method,
    SUM(quantity) AS no_qty_sold
FROM dbo.walmart_sales
GROUP BY payment_method;

-- Q5: Minimum, maximum and average rating for each category in each city

SELECT
    City,
    category,
    MIN(rating) AS min_rating,
    MAX(rating) AS max_rating,
    AVG(rating) AS avg_rating
FROM dbo.walmart_sales
GROUP BY City, category;

-- Q6: Total profit for each category

SELECT
    category,
    SUM(unit_price * quantity * profit_margin) AS total_profit
FROM dbo.walmart_sales
GROUP BY category
ORDER BY total_profit DESC;

-- Q7: Most common payment method for each branch

WITH cte AS
(
    SELECT
        Branch,
        payment_method,
        COUNT(*) AS total_trans,
        RANK() OVER (
            PARTITION BY Branch
            ORDER BY COUNT(*) DESC
        ) AS sales_rank
    FROM dbo.walmart_sales
    GROUP BY Branch, payment_method
)
SELECT
    Branch,
    payment_method AS preferred_payment_method
FROM cte
WHERE sales_rank = 1;

-- Q8: Categorise sales into Morning, Afternoon and Evening

SELECT
    Branch,
    CASE
        WHEN DATEPART(HOUR, [time]) < 12 THEN 'Morning'
        WHEN DATEPART(HOUR, [time]) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS shift,
    COUNT(*) AS num_invoices
FROM dbo.walmart_sales
GROUP BY
    Branch,
    CASE
        WHEN DATEPART(HOUR, [time]) < 12 THEN 'Morning'
        WHEN DATEPART(HOUR, [time]) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END
ORDER BY Branch, num_invoices DESC;

-- Q9: Five branches with the highest revenue decrease comparing 2022 and 2023

WITH revenue_2022 AS
(
    SELECT
        Branch,
        SUM(TRY_CONVERT(DECIMAL(18,2), Total)) AS revenue
    FROM dbo.walmart_sales
    WHERE YEAR(sales_date) = 2022
    GROUP BY Branch
),
revenue_2023 AS
(
    SELECT
        Branch,
        SUM(TRY_CONVERT(DECIMAL(18,2), Total)) AS revenue
    FROM dbo.walmart_sales
    WHERE YEAR(sales_date) = 2023
    GROUP BY Branch
)
SELECT TOP 5
    r2022.Branch,
    r2022.revenue AS last_year_revenue,
    r2023.revenue AS current_year_revenue,
    ROUND(
        ((r2022.revenue - r2023.revenue)
        / NULLIF(r2022.revenue, 0)) * 100,
        2
    ) AS revenue_decrease_percentage
FROM revenue_2022 AS r2022
INNER JOIN revenue_2023 AS r2023
    ON r2022.Branch = r2023.Branch
WHERE r2022.revenue > r2023.revenue
ORDER BY revenue_decrease_percentage DESC;

