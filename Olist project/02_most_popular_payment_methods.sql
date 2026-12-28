-- Question 2: What are the most popular payment methods?

SELECT payment_type, COUNT (*) as number_of_payments
FROM order_payments
GROUP BY payment_type
ORDER BY number_of_orders DESC;

/*
Credit cards were the most popular payment method,
accounting for approximately 74% of all payments.

Boleto was the second most popular method with 19,784 payments,
followed by vouchers and debit cards.

Only 3 payments had an undefined payment method.
*/