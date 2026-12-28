# Olist E-Commerce Data Analysis | SQL

## Project Overview

In this project, I analysed a real-world e-commerce dataset from
Olist, a Brazilian e-commerce platform. The dataset contains
approximately 100,000 orders placed between 2016 and 2018.

The aim of this project was to explore customer behaviour,
payment preferences, product performance and monthly sales trends
using PostgreSQL.

## Tools Used

- PostgreSQL
- pgAdmin 4
- Visual Studio Code
- Git and GitHub

## Dataset

The dataset was obtained from Kaggle.

[Download the original dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

It consists of nine tables containing information about orders,
customers, products, payments, sellers, reviews and geographical
locations.

## Questions and Findings

### 1. How many orders were placed and cancelled?

| Metric | Result |
|---|---:|
| Total orders | 99,441 |
| Cancelled orders | 625 |
| Cancellation rate | 0.63% |

Less than 1% of all orders were cancelled during the period
covered by the dataset.

### 2. What were the most popular payment methods?

| Payment method | Number of payments |
|---|---:|
| Credit card | 76,795 |
| Boleto | 19,784 |
| Voucher | 5,775 |
| Debit card | 1,529 |
| Not defined | 3 |

Credit cards were the most popular payment method, accounting
for approximately 74% of all payment transactions.

### 3. Which 10 product categories generated the highest sales revenue?

I joined the order items, products and category translation
tables to identify the ten highest-revenue product categories.

Revenue was calculated by summing individual product prices,
excluding shipping costs, to avoid double-counting payments
for orders containing multiple products.

### 4. How did monthly sales revenue change over time?

Monthly payments increased significantly throughout 2017,
reaching a peak of approximately R$1.19 million in November.

| Period | Total payments |
|---|---:|
| January–August 2017 | R$3.67 million |
| January–August 2018 | R$8.69 million |

Total payments increased by approximately 137% compared with
the same period of the previous year.

This calculation includes shipping costs and all order statuses.
The unusually low figures for September and October 2018 may
reflect incomplete data.

### 5. What percentage of customers made repeat purchases?

| Metric | Result |
|---|---:|
| Unique customers | 96,096 |
| Returning customers | 2,997 |
| Repeat customer rate | 3.12% |

Only 3.12% of customers placed more than one order during the
observed period. This suggests that customer retention could
be an area worth investigating further.

## SQL Skills Applied

- Database and table creation
- Primary and foreign keys
- Data importing
- INNER JOIN
- Aggregate functions
- GROUP BY and ORDER BY
- CASE WHEN expressions
- Common Table Expressions (CTEs)
- Date extraction
- Percentage calculations

## What I Learned

One of the main challenges I faced was avoiding duplicate
calculations when joining multiple tables. For example, joining
order items with payments could lead to inflated revenue figures
when an order contained multiple products.

I also learned how to use CTEs to break down more complicated
queries and how to distinguish individual orders from unique
customers.

This project helped me improve my understanding of SQL and
gave me practical experience working with real-world data.

## Acknowledgements

- Olist for providing the public dataset.
- Luke Barousse for his SQL for Data Analytics course.
- ChatGPT for assistance with debugging, query explanations
  and documentation.
