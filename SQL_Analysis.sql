-- Author: Gayathri Mandle
-- Project: Financial KPI & Profitability Analysis
-- Tools Used: SQL (MySQL), Excel, Power BI, Python

-- Project: Financial KPI & Profitability Analysis

-- Q1: Total Sales & Profit
SELECT ROUND(SUM(sales),2) AS total_sales,
       ROUND(SUM(profit),2) AS total_profit
FROM superstore;

-- Q2: Sales & Profit by Region
SELECT region,
       ROUND(SUM(sales),2) AS total_sales,
       ROUND(SUM(profit),2) AS total_profit
FROM superstore
GROUP BY region
ORDER BY total_sales DESC;

-- Q3: Sales & Profit by Category
SELECT category,
       ROUND(SUM(sales),2) AS total_sales,
       ROUND(SUM(profit),2) AS total_profit
FROM superstore
GROUP BY category
ORDER BY total_profit DESC;

-- Q4: Top 5 Products by Sales
SELECT sub_category,
       ROUND(SUM(sales),2) AS total_sales
FROM superstore
GROUP BY sub_category
ORDER BY total_sales DESC
LIMIT 5;

-- Q5: Top 5 Products by Profit
SELECT sub_category,
       ROUND(SUM(profit),2) AS total_profit
FROM superstore
GROUP BY sub_category
ORDER BY total_profit DESC
LIMIT 5;

-- Q6: Profit Margin by Category
SELECT category,
       ROUND((SUM(profit)/SUM(sales))*100,2) AS profit_margin_pct
FROM superstore
GROUP BY category
ORDER BY profit_margin_pct DESC;

-- Q7: Yearly Sales Analysis
SELECT YEAR(
        CASE 
            WHEN order_date LIKE '%/%' THEN STR_TO_DATE(order_date, '%m/%d/%Y')
            WHEN order_date LIKE '%-%' THEN STR_TO_DATE(order_date, '%d-%m-%Y')
        END
    ) AS year,
    ROUND(SUM(sales),2) AS total_sales
FROM superstore
WHERE 
    CASE 
        WHEN order_date LIKE '%/%' THEN STR_TO_DATE(order_date, '%m/%d/%Y')
        WHEN order_date LIKE '%-%' THEN STR_TO_DATE(order_date, '%d-%m-%Y')
    END IS NOT NULL
GROUP BY year
ORDER BY year;

-- Q8: Monthly Sales Analysis
SELECT MONTH(
        CASE 
            WHEN order_date LIKE '%/%' THEN STR_TO_DATE(order_date, '%m/%d/%Y')
            WHEN order_date LIKE '%-%' THEN STR_TO_DATE(order_date, '%d-%m-%Y')
        END
    ) AS month,
    ROUND(SUM(sales),2) AS total_sales
FROM superstore
WHERE 
    CASE 
        WHEN order_date LIKE '%/%' THEN STR_TO_DATE(order_date, '%m/%d/%Y')
        WHEN order_date LIKE '%-%' THEN STR_TO_DATE(order_date, '%d-%m-%Y')
    END IS NOT NULL
GROUP BY month
ORDER BY month;

-- Q9: Most Profitable Region
SELECT region,
       ROUND(SUM(profit),2) AS total_profit
FROM superstore
GROUP BY region
ORDER BY total_profit DESC
LIMIT 1;