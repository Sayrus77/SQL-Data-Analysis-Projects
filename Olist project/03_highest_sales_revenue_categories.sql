/* Question 3: Which 10 product categories generated 
the highest sales revenue? */


SELECT products.product_category_name,
product_category_name_english,
SUM(price) as revenue
FROM order_items
INNER JOIN products
ON order_items.product_id = products.product_id
INNER JOIN product_category_name_translation
ON products.product_category_name 
= product_category_name_translation.product_category_name
GROUP BY products.product_category_name,
product_category_name_english
ORDER BY revenue DESC
LIMIT 10;

/*
This query identifies the 10 product categories that generated
the highest sales revenue.

Three tables were joined to calculate total sales by category
and translate the category names from Portuguese into English.

Revenue was calculated by summing individual product prices
to avoid double-counting payments from orders containing
multiple items. Shipping costs were excluded.
*/