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
