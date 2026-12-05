DROP TABLE IF EXISTS sales;

CREATE TABLE sales(
    Month VARCHAR(10),
    Sales INTEGER
);

INSERT INTO sales(Month, Sales) 
VALUES
("January",	10000),
("February",	15000),
("March",	12000),
("April",	20000),
("May",	25000);


-- Q1. Write a query to display:
-- 1. Month
-- 2. Sales
-- 3. Previous month's sales

SELECT 
    Month,
    Sales,
    LAG(Sales, 1) OVER() as privious_month
FROM sales;


-- Q2. Write a query to display:
-- 1. Month
-- 2. Sales
-- 3. Next month's sales

SELECT 
    Month,
    Sales,
    LEAD(Sales, 1) OVER(ORDER BY Month) as Next_month
FROM sales;


-- Q3 calculate the month-over-month (MoM) sales difference.
SELECT
    Month,
    Sales,
    LAG(Sales,1) OVER() As Privius_Month,
    (Sales-(LAG(Sales,1) OVER())) As MOM_Diff
FROM sales;


-- Q4 Calculate cumulative sales (running total) month by month.

SELECT
    Month,
    Sales,
    SUM(Sales) OVER (ORDER BY Month) AS Cum_Tot
FROM sales;

-- Q5. Calculate a 3-month moving average.
SELECT 
    Month,
    Sales,
    AVG(Sales) OVER(
    ORDER BY Month
    ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)
FROM sales;
