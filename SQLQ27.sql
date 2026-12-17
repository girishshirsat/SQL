DROP TABLE IF EXISTS q2_payments;
CREATE TABLE q2_payments (id INT PRIMARY KEY, department VARCHAR(20), employee_name VARCHAR(30), amount DECIMAL(10,2));
INSERT INTO q2_payments VALUES
(1,'IT','Asha',90000),(2,'IT','Ravi',90000),(3,'IT','Meena',75000),(4,'IT','John',60000),
(5,'HR','Sara',50000),(6,'HR','Vikram',45000),(7,'HR','Neha',40000),
(8,'Sales','Imran',70000),(9,'Sales','Priya',65000),(10,'Sales','Karan',65000),
(11,'Legal','Anil',80000);

-- =====================================================================
-- Q2. 2nd highest amount per department (window function).
-- Watch for: ties at the top, a department with only one row.
-- =====================================================================

select * from q2_payments;

WITH high AS(
SELECT
    department,
    employee_name,
    amount,
    DENSE_RANK() OVER(PARTITION BY department ORDER BY amount DESC) AS high_amt
FROM q2_payments)
SELECT
    department,
    employee_name,
    amount,
    high_amt
FROM high 
WHERE high_amt = 2;

