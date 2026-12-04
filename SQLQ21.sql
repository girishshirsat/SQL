-- Active: 1756989169419@@127.0.0.1@3306@practice
CREATE TABLE employees(
    Employee Varchar(10),
    Department VARCHAR(5),
    Salary	INTEGER
);

INSERT INTO employees(Employee, Department, Salary)
VALUES
("Amit", "IT", 70000),
("Rahul", "IT", 60000),
("Priya", "IT", 50000),
("Sneha", "HR",	80000),
("Karan", "IT",	60000),
("Neha", "HR",	60000);


-- Q1 Write a query to assign a unique row number to employees within each department, ordered by salary from highest to lowest.
SELECT 
    Employee, 
    Department, 
    Salary,
    ROW_NUMBER()OVER(PARTITION BY Department ORDER BY Salary DESC) as department_rank
FROM employees;



-- Q2 Write a query to rank employees by salary within each department, from highest to lowest.
SELECT 
    Employee, 
    Department, 
    Salary,
    RANK() OVER(
        PARTITION BY Department 
        ORDER BY Salary Desc) As salary_rank
FROM employees;




-- Q3 Using the same employees table, write a query to find the ranking of employees based on salary within each department.
SELECT 
    Employee,
    Department,
    Salary,
    DENSE_RANK() OVER(PARTITION BY Department
                      ORDER BY Salary DESC) as sal_rank
    FROM employees;