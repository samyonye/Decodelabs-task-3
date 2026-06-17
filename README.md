SQL Query Documentation
Overview
This document walks through the SQL queries written to explore and analyze an e-commerce transactions database. Each query targets a specific business question from calculating overall revenue to identifying which customers spend the most and which products fly off the shelves. The goal was to turn raw order data into clear, actionable insights.

1. Database Table Setup
Before any analysis could begin, the e_commerce table was created to store all order records. Here is a breakdown of each column and what it represents:

Column Name	Data Type
order_id	TEXT
order_date	DATE
customer_id	TEXT
product_name	VARCHAR
quantity	INT
unit_price	FLOAT
shipping_address	VARCHAR
payment_method	VARCHAR
order_status	VARCHAR
tracking_number	TEXT
items_in_cart	INT
coupon_code	TEXT
referral_source	VARCHAR
total_price	FLOAT

2. SQL Queries and Explanations
2.1 View All Records
This is the starting point a simple query to pull every record from the table and get a feel for the data before diving deeper.
SELECT * FROM E_commerce

2.2 Total Revenue
This query sums up the total_price field across all orders to give us the business's overall revenue figure. It answers the most fundamental business question: how much money has the store made in total?
SELECT SUM(total_price) AS total_revenue FROM E_commerce

2.3 Average Order Value
Rather than just knowing the total, it's useful to understand the typical order size. This query computes the average spend per transaction, which helps with forecasting and understanding customer buying behavior.
SELECT AVG(total_price) AS average_order FROM E_commerce

2.4 Top 10 Highest Spending Customers
This query identifies the ten customers who have spent the most overall. By grouping orders by customer ID and summing their total spend, we rank them in descending order. These are the store's most valuable customers.
SELECT customer_id, SUM(total_price) AS total_spent FROM E_commerce GROUP BY customer_id ORDER BY total_spent DESC LIMIT 10

2.5 Most Sold Products
Here we look at which products have the highest total units sold. Grouping by product name and summing quantities reveals the bestsellers — the products that customers reach for most often.
SELECT product_name, SUM(quantity) AS total_sold FROM E_commerce GROUP BY product_name ORDER BY total_sold DESC

2.6 Order Status Breakdown
Not every order reaches its destination. This query counts how many orders fall into each status category — Shipped, Delivered, Pending, Cancelled, and Returned — giving a quick picture of fulfillment health.
SELECT order_status, COUNT(*) AS total_orders FROM E_commerce GROUP BY order_status ORDER BY total_orders DESC

2.7 Cancelled Orders
This query filters the data to show only the cancelled orders in full detail. Reviewing these records helps identify patterns — are certain products cancelled more? Certain payment methods? It's a useful starting point for reducing churn.
SELECT * FROM E_commerce WHERE order_status = 'Cancelled'

2.8 Customers with Multiple Orders
Repeat customers are a sign of loyalty. This query uses a HAVING clause to find customers who have placed more than one order, helping the business identify its returning buyers.
SELECT customer_id, COUNT(order_id) AS total_orders FROM E_commerce GROUP BY customer_id HAVING COUNT(order_id) > 1

2.9 Top 5 Highest-Value Orders
Finally, this query surfaces the five most expensive individual orders. These could represent bulk purchases or high-end product sales — worth examining for trends in large-ticket buying behavior.
SELECT * FROM E_commerce ORDER BY total_price DESC LIMIT 5

3. Summary
Together, these queries cover the essential angles of e-commerce analysis: revenue performance, customer value, product popularity, and operational health. They form a solid analytical foundation that can be built upon with more advanced queries, joins, or visualization dashboards as the dataset grows.
