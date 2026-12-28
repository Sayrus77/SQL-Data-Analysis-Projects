-- Question 1: How many orders were placed, and how many were cancelled?

SELECT order_status, 
COUNT (*) as order_status_count
FROM orders
WHERE order_status = 'canceled'
GROUP BY order_status;

SELECT COUNT(*) as orders_placed
FROM orders

SELECT COUNT(*) as orders_placed,
COUNT(CASE WHEN order_status = 'canceled' THEN TRUE END) as orders_cancelled
FROM orders

/* 
First query gives the answer for question: how many orders were cancelled
While the sececond query gives the answer for question: how many orders
were placed overall.
Third query uses different approach with CASE WHEN and combines all of
these things.
*/