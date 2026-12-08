-- GROUP BY
-- Instead of calculating aggregate statistics for the entire table, GROUP BY allows us to calculate statistics for individual groups.
-- Engineering        

-- Alice: 120k

-- Charlie: 95k

-- Emma: 135k

-- Sales

-- Bob: 75k

-- Frank: 65k

-- Marketing

-- David: 85k

SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department;

-- HAVING
-- HAVING filters groups after aggregation.

-- For example, retrieve departments whose total salary exceeds $100,000.

SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department
HAVING SUM(salary) > 100000;

-- department	  total_salary
-- Engineering	350000
-- Sales	      140000
-------------------------------------------
-- 1
-- FROM
-- Retrieve data from tables
-- |
-- |

-- 2
-- WHERE
-- Filter individual rows
-- |
-- |

-- 3
-- GROUP BY
-- Group remaining rows
-- |
-- |

-- 4
-- HAVING
-- Filter aggregated groups
-- |
-- |

-- 5
-- SELECT
-- Produce output columns
-- |
-- |

-- 6
-- ORDER BY
-- Sort results
-- |
-- |

-- 7
-- LIMIT / OFFSET
-- Apply pagination

-- id	name	  department	salary	age
-- 1	Alice	  Engineering	120000	28
-- 2	Bob	    Sales	      75000	  32
-- 3	Charlie	Engineering	95000	  25
-- 4	David	  Marketing	  85000	  35
-- 5	Emma	  Engineering	135000	30
-- 6	Frank	  Sales	      65000	  24

-- Write a SQL query that:
-- 1. Groups employees by department.
-- 2. Calculates the number of employees as employee_count.
-- 3. Calculates the average salary as average_salary.
-- 4. Calculates the total salary as total_salary.
-- 5. Sorts the results by average salary in descending order.

SELECT department, COUNT(*) AS employee_count,
  AVG(salary) AS average_salary,
  SUM(salary) AS total_salary
From employees
Group BY department
ORDER BY average_salary DESC;

----------------------------------------
-- Requirements
-- Write a SQL query that:
-- 1. Considers only employees aged 25 or older.
-- 2. Groups employees by department.
-- 3. Calculates employee_count, average_salary, and total_salary.
-- 4. Includes only departments with at least two qualifying employees.
-- 5. Includes only departments whose average salary is at least $90,000.
-- 6. Sorts the results by total salary in descending order.

SELECT department,
  count(*) AS employee_count, AVG(salary) AS average_salary,
  SUM(salary) AS total_salary
From employees
WHERE age >= 25
GROUP BY department
HAVING COUNT(*) >= 2 AND AVG(salary) >= 90000
ORDER BY total_salary DESC;

