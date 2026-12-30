Use DB;
Show tables;
Select * from customers;
Select * from data_dictionary;
Select * from orders;
Select * from products;
--- Calculate the total order.
Select count(order_id) as total_orders
from orders; 
--- remember we use count when we need to count things.
--- Calculate the total revenue.
Select sum(quantity *unit_selling_price_gbp) as total_revenue
From orders;
--- We do not need to apply joint here because they are all in the same table.alter. quantity and price.
--- Check the total revenue by order status.
Select order_status, Sum(quantity * unit_selling_price_gbp) as total_revenue
From orders
Group by order_status;
--- Calculate the average rating by category.
Select category, AVG(avg_rating) as average_rating
From products
Group by category;
