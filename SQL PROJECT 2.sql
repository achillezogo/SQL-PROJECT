Use DB;
Show tables;
Select* from customers;
Select*from data_dictionary;
Select * from orders;
Select* from products;
--- Calculate the yearly sales
Select year(order_date), sum(unit_selling_price_gbp)
From orders
Group by year(order_date);
--- Calculate quarterly sales
Select quarter(order_date),sum(unit_selling_price_gbp) as totalsales
From orders
Group by quarter(order_date);
--- Calculate monthly sales
Select monthname(order_date),sum(unit_selling_price_gbp) as totalsales
From orders
Group by monthname(order_date);
--- Calculate the total sales by region
show tables;
Select c.region,sum(o.unit_selling_price_gbp)as totalsales 
From customers as c join orders as o on c.customer_id = o.customer_id
Group by region;


