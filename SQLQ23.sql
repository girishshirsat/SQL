
-- Q Find the second-highest distinct salary in each department and display the employees earning that salary.





WITH High_Sal AS (SELECT 
    Employee,
    Department,
    Salary,
    DENSE_RANK() OVER(PARTITION BY Department ORDER BY Salary DESC) as Sal_Rank
FROM employees)
SELECT 
    Employee,
    Department,
    Salary
FROM High_Sal
WHERE Sal_Rank = 2;
