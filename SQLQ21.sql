-- Active: 1756989169419@@127.0.0.1@3306@practice
CREATE TABLE employees(
    Employee Varchar(10),
    Department VARCHAR(5),
    Salary	INTEGER
);

INSERT INTO employees(Employee, Department, Salary)
VALUES
("Amit", "IT", 50000),
("Rahul", "IT", 60000),
("Priya", "HR", 40000),
("Sneha", "HR",	50000),
("Karan", "IT",	70000),
("Neha", "HR",	60000);


-- Write a query to assign a unique row number to employees within each department, ordered by salary from highest to lowest.


SELECT Employee, Department, Salary,
ROW_NUMBER()OVER(PARTITION BY Department ORDER BY Salary DESC) as department_rank
FROM employees;