DROP TABLE IF EXISTS q3_sales;
CREATE TABLE q3_sales (order_id INT PRIMARY KEY, order_date DATE, amount DECIMAL(10,2));
INSERT INTO q3_sales VALUES
(1,'2026-01-05',1000),(2,'2026-01-20',1500),(3,'2026-02-03',2000),(4,'2026-02-25',1000),
(5,'2026-03-10',2700),(6,'2026-04-08',1200),(7,'2026-04-29',1500),(8,'2026-06-02',3000),
(9,'2026-06-30',600),(10,'2026-07-15',4500),(11,'2026-08-01',2000),(12,'2026-08-31',1600);


-- =====================================================================
-- Q3. Month-over-month revenue growth %.
-- Watch for: many rows per month, one month with no sales at all.
-- =====================================================================

SELECT * FROM q3_sales;

WITH total AS(
    SELECT
        order_date,
        SUM(amount) AS revenue
    FROM q3_sales
    GROUP BY order_date
)
SELECT 
    order_date,
    revenue,
    LAG(revenue,1) OVER(ORDER BY order_date) AS prev_month,
    ROUND((((revenue-(LAG(revenue,1) OVER(ORDER BY order_date)))/NULLIF((LAG(revenue,1) OVER(ORDER BY order_date)),0))*100),2) AS prsnt_growth
FROM total;
