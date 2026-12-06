-- id	name	department	salary	age
-- 1	  Alice	Engineering	120000	28
-- 2	  Bob	  Sales	      75000	  32
-- 3	 Charlie Engineering	95000	25
-- 4	  David	  Marketing	  85000	35
-- 5	  Emma	Engineering	 135000 30
-- 6	  Frank	Sales	        65000	24

-- Topic: SELECT + WHERE + ORDER BY
-- Question 1: Employee Salary Filter
-- You're working on an HR management application built with FastAPI and PostgreSQL.

-- Your application stores employee information in the above table.

SELECT name, salary
FROM employees
WHERE department='Engineering' AND salary >= 100000
ORDER BY salary DESC;

---------------------------
-- Write a SQL query that:
-- 1. Retrieves employees working in either Engineering or Sales.
-- 2. Includes only employees aged 25 or older.
-- 3. Returns id, name, department, and salary.
-- 4. Sorts employees by salary in descending order.
-- 5. Returns the second page, assuming a page size of two employees.

SELECT id, name, department, salary
FROM employees
WHERE age >= 25 AND department IN ('Engineering', 'Sales')
ORDER BY salary DESC
LIMIT 2 OFFSET 2;
------------------------
-- Write a SQL query that calculates the following statistics for employees who are 25 years old or older:
-- - Total number of employees as employee_count.
-- - Total salary as total_salary.
-- - Average salary as average_salary.
-- - Highest salary as highest_salary.
-- - Number of distinct departments as department_count.

SELECT COUNT(*) AS employee_count, SUM(salary) AS total_salary,
  AVG(salary) AS average_salary, MAX(salary) AS highest_salary,
  COUNT(DISTINCT department) AS department_count
FROM employees
WHERE age >= 25
