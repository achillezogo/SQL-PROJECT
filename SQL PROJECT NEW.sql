Create database DB;
Use DB;
Show tables;
Show tables;
SELECT* FROM products;
Select * from customers;
SELECT 
    *
FROM
    orders;
Select * from data_dictionary;
--- Calculate the total revenue
Select sum(quantity * unit_selling_price_gbp) as total_sales
FROM orders;
--- Calculate the total orders
Select count(order_id)
From orders;
--- Calculate the total product
Select count(product_id)
From products;
--- Calculate the total sales by each category 
Select p.category,sum(o.quantity * o.unit_selling_price_gbp) as total_revenue
from products as p join orders as o on p.product_id = o.product_id
Group by p.category;
Use DB;
Show tables;
Select * from customers;
Select * from data_dictionary;
Select * from orders;
Select * from products;
--- Calculate the total unit price
Select sum(unit_selling_price_gbp) as totalunitprice
From orders;
--- Calculaty year total sales
Select year(account_created_date),sum(unit_selling_price_gbp) as total_sales
From orders as o join customers as c on o.customer_id = c.customer_id
Group by year(account_created_date);
--- Calculate the monthly total revunue
Select monthname(account_created_date),sum(unit_selling_price_gbp) as total_revenue
From orders as o join customers as c on o.customer_id = c.customer_id
Group by monthname(account_created_date);
--- Calculate the top 3 products by total orders
Select product_name,sum(unit_selling_price_gbp) as totalorders
From orders as o join products as p on o.product_id = p.product_id
Group by product_name order by totalorders DESC limit 3;


 





