-- Question 4: How did monthly sales revenue change over time?


SELECT EXTRACT(MONTH FROM order_purchase_timestamp) as month, 
EXTRACT(YEAR FROM order_purchase_timestamp) as year,
SUM(payment_value) as revenue_per_month
FROM orders
JOIN order_payments
ON orders.order_id = order_payments.order_id
GROUP BY month, year
ORDER BY year ASC, month ASC;

/*
Monthly payments, including shipping costs, increased
significantly throughout 2017, reaching a peak of
R$1.19 million in November.

From January to August 2018, total payments increased
by approximately 137% compared to the same period in 2017.

Monthly payments remained relatively stable during
the first eight months of 2018, averaging over R$1 million.

The sharp decline in September and October 2018 may
be explained by incomplete data for these months.
*/