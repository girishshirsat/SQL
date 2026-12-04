"fond employee whose salary is second last in max"

SHOW DATABASES;
USE practice;
select * from employee;

SELECT id, name, salary
FROM employee
WHERE salary<MAX(select salary from employee);

with mx as (select salary from employee)
select max(salary)
from mx;


with mx as (SELECT MAX(salary) AS SecondHighestSalary 
FROM employee 
WHERE salary < (SELECT MAX(salary) FROM employee))
select employee.id, employee.name, employee.salary
from employee, mx
where employee.salary=mx.SecondHighestSalary;


ALTER TABLE employee ADD PRIMARY KEY (id);