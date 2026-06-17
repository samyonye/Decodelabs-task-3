create table E_commerce(
order_id text,
order_date date,
customer_id text,
product_name varchar,
quantity int,
unit_price float,
shipping_address varchar,
payment_method varchar,
order_status varchar,
tracking_number text,
items_in_cart int,
coupon_code text,
referral_source varchar,
total_price float
)


--
select * from E_commerce

--TOTAL REVENUE
select sum(total_price) as total_revenue
from E_commerce

--AVERAGE ORDER
select avg(total_price) as average_order
from E_commerce

-- TOP 10 HIGHEST SPENDING CUSTOMER
select customer_id, sum (total_price) as total_spent
from E_commerce
group by customer_id
order by total_spent desc
limit 10

--MOST SOLD PRODUCT
select product_name, sum(quantity) as total_sold
from E_commerce
group by product_name
order by total_sold desc

--ORDER STATUS
select order_status, count(*) as total_orders
from E_commerce
group by order_status
order by total_orders desc

--cancelled orders
select * from E_commerce
where order_status = 'Cancelled'

--CUSTOMERS WITH MULTIPLE ORDERS
select customer_id, count (order_id) as total_orders
from E_commerce
group by customer_id
having count (order_id) > 1

--TOP 5 HIGHEST ORDER
select * from E_commerce
order by total_price desc
limit 5