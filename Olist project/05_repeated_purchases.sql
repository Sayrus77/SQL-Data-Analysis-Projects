-- Question 5: What percentage of customers made repeat purchases?

WITH customer_orders AS (SELECT customer_unique_id, 
COUNT(customer_id) as number_of_orders
FROM customers
GROUP BY customer_unique_id)

SELECT
    COUNT(*) AS total_customers,
    COUNT(CASE WHEN number_of_orders > 1 THEN 1 END)
        AS returning_customers,
        ROUND (COUNT(CASE WHEN number_of_orders > 1 THEN 1 END)
        * 100.0 / COUNT(*), 2) AS returning_customers_percentage
FROM customer_orders;

/*
This query calculates the percentage of customers
who placed more than one order.

A CTE was used to count the number of orders placed
by each unique customer.

Out of 96,096 unique customers, 2,997 placed multiple
orders, resulting in a repeat customer rate of 3.12%.

The remaining 96.88% placed only one order during
the period covered by the dataset.
*/