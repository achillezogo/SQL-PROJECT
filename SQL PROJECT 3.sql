Use DB;
Show tables;
Select * from customers;
Select * from data_dictionary;
Select * from orders;
Select * from products;
--- Find the year with the highest sales.
Select year(order_date),Max(unit_selling_price_gbp) as highestsales
From orders
Group by year(order_date);
--- Calculate the total quantity sold in each year.
Select year(order_date),sum(quantity) as totalquantity
From orders
Group by year(order_date);
--- Find the top 3 products by total quantity sold.
Select p.product_name, sum(quantity) as totalquantity
From products as p join orders as o on p.product_id = o.product_id
Group by p.product_name order by totalquantity DESC LIMIT 3;
