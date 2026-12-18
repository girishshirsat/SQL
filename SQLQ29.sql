DROP TABLE IF EXISTS q4_orders;
CREATE TABLE q4_orders (order_id INT PRIMARY KEY, customer_id VARCHAR(10), order_date DATE);
INSERT INTO q4_orders VALUES
(1,'C1','2026-01-05'),(2,'C1','2026-02-10'),(3,'C2','2026-01-15'),(4,'C2','2026-03-01'),
(5,'C3','2026-02-14'),(6,'C4','2026-01-31'),(7,'C5','2026-01-02'),(8,'C5','2026-02-28'),
(9,'C6','2025-01-20'),(10,'C7','2026-01-10'),(11,'C7','2026-01-25');

-- =====================================================================
-- Q4. Customers who ordered in January 2026 but never in February 2026.
-- Watch for: month-end dates, January orders from another year.
-- =====================================================================

SELECT * FROM q4_orders;


SELECT customer_id
FROM q4_orders
WHERE order_date >= '2026-01-01' AND order_date < '2026-03-01'
GROUP BY customer_id
HAVING SUM(CASE WHEN order_date <  '2026-02-01' THEN 1 ELSE 0 END) > 0 AND SUM(CASE WHEN order_date >= '2026-02-01' THEN 1 ELSE 0 END) = 0;
