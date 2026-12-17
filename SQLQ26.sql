DROP TABLE IF EXISTS q1_orders;
CREATE TABLE q1_orders (order_id INT PRIMARY KEY, customer_id VARCHAR(10), order_date DATE, amount DECIMAL(10,2));
INSERT INTO q1_orders VALUES
(1,'C101','2026-10-05',500),(2,'C101','2026-11-20',700),(3,'C102','2026-12-01',2000),
(4,'C103','2026-09-18',300),(5,'C103','2026-10-22',400),(6,'C103','2026-12-10',350),
(7,'C104','2026-11-11',900),(8,'C105','2026-10-30',1500),(9,'C106','2026-09-25',450),
(10,'C106','2026-12-15',450),(11,'C107','2026-11-02',600),(12,'C108','2026-06-15',5000),
(13,'C108','2026-12-05',100),(14,'C102','2026-08-01',800),(15,'C107','2026-09-10',900);



-- =====================================================================
-- Q1. Top 5 customers by total spend in the last 90 days.
-- Watch for: old orders, the boundary date, a tie for 5th place.
-- =====================================================================

SELECT * FROM q1_orders;



WITH spend AS (
    SELECT 
        customer_id,
        SUM(amount) AS total_spent
    FROM q1_orders
    WHERE order_date >= CURDATE() - INTERVAL 90 DAY
    GROUP BY customer_id
),
ranked_customers AS (
    SELECT 
        customer_id,
        total_spent,
        DENSE_RANK() OVER (ORDER BY total_spent DESC) AS top_five
    FROM spend
)
SELECT 
    customer_id,
    total_spent,
    top_five
FROM ranked_customers
LIMIT 5;
--WHERE top_five <= 5;
