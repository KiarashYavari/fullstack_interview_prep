-- table: customers
-- customer_id (PK)	name	city
-- 101	            Alice	San Jose
-- 102	            Bob	    Cupertino
-- 103	            Charlie	San Jose
-- 104	            David	Sunnyvale
-- 105	            Emma	San Jose

--table: orders
-- order_id (PK)	customer_id (FK)	amount	status
-- 1	              101	             120	completed
-- 2	              102	             200	completed
-- 3	              101	             180	completed
-- 4	              103	             500	cancelled
-- 5	              102	             150	completed
-- 6	              101	             400	pending
-- 7	              103	             250	completed
-- 8	              104	             100	completed
---------------------------------
-- Customer order history
-- Topics: INNER JOIN, WHERE, ORDER BY

-- Using the customers and orders tables above, write a SQL query that:
-- 1. Joins customers with their orders.
-- 2. Includes only completed orders.
-- 3. Includes only customers living in San Jose.
-- 4. Returns customer_id, name, order_id, and amount.
-- 5. Sorts the results by order amount in descending order.

SELECT c.customer_id, c.name, o.order_id, o.amount
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
WHERE c.city = 'San Jose' AND o.status = 'completed'
ORDER BY o.amount DESC;

--example of expected output:
-- customer_id	name	order_id	amount
-- 103	        Charlie	    7	     250
-- 101	        Alice	    3	     180
-- 101	        Alice	    1	     120