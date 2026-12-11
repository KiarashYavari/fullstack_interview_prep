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
-------------------------------------
-- customers
-- customer_id (PK)	name	city
-- 101	                Alice	San Jose
-- 102	                Bob	    Cupertino
-- 103	                Charlie	San Jose
-- 104	                David	Sunnyvale
-- 105	                Emma	San Jose
-- 106	                Jack	Cupertino

-- orders
-- order_id (PK)	customer_id (FK)	amount	status
-- 1	            101	                120	    completed
-- 2	            102	                200	    completed
-- 3	            101	                180	    completed
-- 4	            103	                500	    cancelled
-- 5	            102	                150	    completed
-- 6	            101	                400	    pending
-- 7	            103	                250	    completed
-- 8	            104	                100	    completed
-- Write a SQL query that:
-- 1. Retrieves customers who have never placed any orders, regardless of order status.
-- 2. Uses LEFT JOIN.
-- 3. Returns customer_id, name, and city.
-- 4. Sorts the results by customer name alphabetically.

SELECT c.customer_id, c.name, c.city
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id is NULL
ORDER BY c.name ASC;

-- sample expected output:
-- customer_id	name	city
-- 105	        Emma	San Jose
-- 106	        Jack	Cupertino
---------------------------------
-- Write a SQL query that:
-- 1. Joins customers with their orders.
-- 2. Considers only completed orders.
-- 3. Returns customer_id, name, order_count, total_spent, and average_order_amount.
-- 4. Includes only customers with at least two completed orders.
-- 5. Includes only customers who have spent at least $300.
-- 6. Sorts the results by total spending in descending order.

-- need to group all individual order records by customer_id for aggregate func

SELECT c.customer_id, c.name, COUNT(o.order_id) AS order_count, 
    SUM(o.amount) AS total_spent, AVG(o.amount) AS average_order_amount
FROM customers c
JOIN orders o ON
    c.customer_id = o.customer_id
WHERE o.status = 'completed'
GROUP BY customer_id, name
HAVING COUNT(o.order_id) >= 2 AND SUM(o.amount) >= 300
ORDER BY total_spent DESC;

-- expected output:
-- customer_id	name	order_count	 total_spent	 average_order_amount
-- 102	        Bob	        2	      350	            175
-- 101	        Alice	    2	      300	            150
-------------------------------------
-- Write a SQL query that:
-- 1. Joins customers with their orders.
-- 2. Considers only completed orders.
-- 3. Groups the results by city.
-- 4. Calculates the number of unique customers who placed completed orders as customer_count.
-- 5. Calculates the number of completed orders as order_count.
-- 6. Calculates total spending as total_revenue.
-- 7. Includes only cities with at least two completed orders and total revenue of at least $300.
-- 8. Sorts by total revenue in descending order.

-- expected output:
-- city	    customer_count	order_count	total_revenue
-- San Jose	    2	            3	            550
-- Cupertino	1	            2	            350

SELECT c.city, COUNT(DISTINCT c.customer_id) AS customer_count, SUM(o.amount) AS total_revenue, COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.status = 'completed'
GROUP BY city
HAVING COUNT(customer_id) >= 2 AND SUM(o.amount) >= 300
ORDER BY total_revenue DESC;
