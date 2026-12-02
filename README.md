# Walmart Retail Sales Analysis

**End-to-end retail sales analysis using Python, Pandas and Microsoft SQL Server**

## Project Overview

This project analyses Walmart retail sales data to explore sales performance, customer purchasing patterns, payment methods, product categories and branch-level performance.

The project uses Python for data exploration and cleaning, followed by Microsoft SQL Server for data storage and business analysis. SQL queries were developed to answer practical business questions and identify useful trends in the sales data.

## Tools and Technologies

- Python
- Pandas
- Microsoft SQL Server
- SQL
- SQLAlchemy
- pyodbc
- Visual Studio Code
- Git and GitHub

## Project Workflow

### 1. Data Acquisition

- Obtained the retail sales dataset from Kaggle using the Kaggle API.
- Loaded the downloaded CSV file into Python using Pandas.

### 2. Data Exploration and Cleaning

Used Python and Pandas to:

- Inspect the dataset structure and data types.
- Review descriptive statistics.
- Identify duplicate records and missing values.
- Remove duplicate and incomplete records.
- Clean the unit price field and convert it to a numeric data type.
- Calculate total sales using unit price multiplied by quantity.
- Export the cleaned dataset for database analysis.

The dataset contained 10,051 rows before cleaning and 9,969 rows afterwards.

### 3. Database Integration

- Connected Python to Microsoft SQL Server using SQLAlchemy and pyodbc.
- Used Pandas `to_sql()` to load the cleaned dataset into the SQL Server database.
- Stored the data in the `WalmartDB` database for further analysis.

### 4. SQL Analysis

Developed SQL queries to investigate nine business questions:

1. Which payment methods are used most frequently, and how many transactions and items are associated with each?
2. Which product category has the highest average rating in each branch?
3. Which weekday is busiest for each branch?
4. What is the total quantity sold through each payment method?
5. What are the minimum, maximum and average product ratings by category and city?
6. Which product categories generate the highest total profit?
7. What is the most frequently used payment method in each branch?
8. How can transactions be classified into morning, afternoon and evening sales periods?
9. Which five branches experienced the largest revenue decrease when comparing 2022 with 2023?

## SQL Skills Demonstrated

- Data aggregation using `SUM()`, `COUNT()`, `AVG()`, `MIN()` and `MAX()`
- Grouping and filtering with `GROUP BY` and `WHERE`
- Conditional logic using `CASE`
- Common Table Expressions (CTEs)
- Joins
- Window functions and ranking
- Date and time functions
- Data type conversion and data quality checks
- Revenue, quantity and profitability analysis

## Key Outcomes

- Prepared a cleaned retail sales dataset for database analysis.
- Integrated Python with Microsoft SQL Server.
- Used SQL to investigate sales trends, payment preferences, branch performance, customer ratings and profitability.
- Translated raw sales data into business-focused analysis.

## Author

Poornisha Ramesh
## Author

**Poornisha Ramesh**

- **LinkedIn:** [linkedin.com/in/poornisha-ramesh](https://www.linkedin.com/in/poornisha-ramesh/)

- **GitHub:** [github.com/PRamesh747](https://github.com/PRamesh747)
