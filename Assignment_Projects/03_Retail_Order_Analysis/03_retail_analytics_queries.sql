#project 3

-- Retail Store Order Analysis

create database RetailAnalyticsDB;
use RetailAnalyticsDB;

#1st table

create table items
(item_id int primary key auto_increment,
item_name varchar(100),
category VARCHAR(50),
brand VARCHAR(50),
purchase_price DECIMAL(10,2),
selling_price DECIMAL(10,2),
stock_quantity INT,
supplier_name VARCHAR(100)
);

INSERT INTO items
(item_name,category,brand,purchase_price,selling_price,stock_quantity,supplier_name)

VALUES

('Laptop','Electronics','HP',45000,52000,40,'ABC Traders'),

('Mobile','Electronics','Samsung',18000,22000,80,'XYZ Electronics'),

('Refrigerator','Electronics','LG',28000,34000,25,'Cool Appliances'),

('Office Chair','Furniture','Nilkamal',2200,3500,100,'Furniture World'),

('Dining Table','Furniture','Godrej',12000,17000,30,'Furniture World'),

('Rice 10kg','Grocery','India Gate',700,900,250,'Fresh Foods'),

('Cooking Oil','Grocery','Fortune',120,170,300,'Fresh Foods'),

('T-Shirt','Clothing','Levis',500,900,150,'Fashion Hub');

#2nd table

create table orders(order_id int primary key auto_increment,
order_date date,
customer_name varchar(50),
city varchar(50),
payment_mode varchar(30),
quantity int,
item_id int,
foreign key(item_id)
references items(item_id));

INSERT INTO orders
(order_date,customer_name,city,payment_mode,quantity,item_id)

VALUES

('2026-01-02','Rahul','Delhi','UPI',2,2),

('2026-01-03','Priya','Noida','Cash',1,1),

('2026-01-05','Amit','Delhi','Card',3,6),

('2026-01-07','Neha','Mumbai','UPI',1,3),

('2026-01-09','Rohit','Pune','Card',2,4),

('2026-01-10','Pooja','Delhi','Cash',5,7),

('2026-01-12','Ankit','Jaipur','UPI',2,8),

('2026-01-14','Komal','Delhi','Card',1,5),

('2026-01-16','Mohit','Noida','UPI',2,2),

('2026-01-18','Nisha','Lucknow','Cash',1,1);

-- Basic level

#1
select * from items;

#2
select * from orders;

#3
select item_name from items
where category='electronics';

#4
select *from orders
where city='delhi';

#5
select * from items
where stock_quantity>100;

#6
select * from orders 
where payment_mode='upi';

#7
select item_name from items
where purchase_price>20000;

#8
select distinct city from orders;

#9
select item_name from items
order by selling_price;

#10
select * from items
order by selling_price desc
limit 5;

-- inner joins

#11
select o.customer_name,i.item_name,o.quantity from
orders o inner join items i on o.item_id=i.item_id;

#12
select o.customer_name,i.category from orders o inner join
items i on o.item_id=i.item_id;

#13
select i.brand,o.quantity from orders o inner join items i 
on o.item_id=i.item_id;

#14
select o.customer_name,i.selling_price from orders o inner join items i
on i.item_id=o.item_id;

#15
select o.customer_name,i.supplier_name from orders o inner join items i 
on i.item_id=o.item_id;

-- group by questions

#16
select  i.item_name,sum(o.quantity) as 'total quantity sold' from items i left join orders o 
on i.item_id=o.item_id
group by item_name;

#17
select i.category,sum(o.quantity) from items i inner join orders o 
on i.item_id=o.item_id
group by i.category;

#18
select i.brand,sum(o.quantity) as 'total quantity sold' from items i left join orders o 
on i.item_id=o.item_id
group by i.brand;

#19
select i.supplier_name,sum(o.quantity) as 'total quantity sold', sum(o.quantity * i.selling_price) as 'total sales' from orders o right join items i 
on o.item_id=i.item_id
group by supplier_name;

#20
select city,count(order_id) as 'total orders' from orders
group by city;

#21
select payment_mode as 'payment mode analysis',count(*) as 'total' from orders
group by payment_mode;

#22
select i.item_id,i.item_name,count(o.order_id) as 'number of orders' from 
items i inner join orders o 
on i.item_id=o.item_id
group by i.item_id,i.item_name;

#23
select category,count(item_name) as 'total products' from items
group by category;

#24
select brand,count(item_name) from items
group by brand;

#25
select supplier_name,count(item_id) from items
group by supplier_name;

-- aggregate questions

#26
select i.item_name as 'most sold product',sum(o.quantity) as 'total quantity sold' from items i inner join orders o 
on i.item_id=o.item_id
group by i.item_name
order by sum(o.quantity) desc
limit 1;

#27
select i.item_name as 'lease sold product',sum(o.quantity) as 'total quantity sold'
from items i inner join orders o on i.item_id=o.item_id
group by i.item_name
order by sum(o.quantity)
limit 2;

#28
select item_name,selling_price from items
order by selling_price desc
limit 1;

#29
select item_name,selling_price from items
order by selling_price
limit 1;

#30
select avg(selling_price) as ' average selling price' from items;

#31
select sum(stock_quantity) as 'total stock available' from items;

#32
 select sum(quantity) as 'total quantity sold' from orders;
 
#33
 select count(item_id) as 'total number of products' from items ;
 
#34
 select count(order_id) as 'total number of orders' from orders;
 
#35
 select avg(quantity) as ' average order quantity' from orders;
 
--business analytics questions

#36
select i.category as 'most popular category', sum(o.quantity) as 'quantity sold'
from orders o inner join items i on i.item_id=o.item_id
group by i.category
order by count(o.quantity) desc 
limit 1;

#37
 select city as 'city placing most orders',count(*) from orders
 group by city
 order by count(*) desc
 limit 1;
 
#38
 select i.supplier_name,sum(o.quantity) from orders o inner join items i 
 on i.item_id=o.item_id
 group by supplier_name
 order by sum(o.quantity) desc
 limit 1;
 
#39
 select o.payment_mode,count(order_id) from orders o inner join items i 
 on i.item_id=o.item_id
 group by o.payment_mode
 order by count(order_id)  desc
 limit 1;
 
#40
 select i.item_name from item i left join orders o
 on i.item_id=o.item_id
 where o.order_id is null ;
 #no output means no items is in kind of not ever ordered
 
#41
 select item_name,stock_quantity from items 
 where stock_quantity<20;
 
#42
 select o.customer_name from orders o inner join items i
 on i.item_id=o.item_id
 where i.category like 'electronics';
 
#43
 select o.customer_name from orders o inner join items i 
 on i.item_id=o.item_id
 where i.category='Furniture';
 
#44
 select i.brand as 'highest quantity sold brand',sum(o.quantity) from orders o inner join items i 
 on i.item_id=o.item_id
 group by i.brand
 order by sum(o.quantity) desc
 limit 1;
 
#45
 select item_name,max(stock_quantity) as 'highest stock' from items
 group by item_name
 order by max(stock_quantity) desc
 limit 1;
 
#46
select item_name, stock_quantity as 'Lowest stocked item' from items
order by stock_quantity limit 1;

#47
select city as 'highest purchased city',sum(quantity) as 'total quantity' from orders
group by city
order by sum(quantity) desc
limit 1;

#48
select i.supplier_name as 'supplier having high number of products',count(i.item_name) from items i
group by i.supplier_name
order by count(i.item_name) desc
limit 1;

#49
select category, sum(stock_quantity) as available_stock
from items group by category
order by available_stock limit 1;

 
-- KPI report
#50
select 
 (select count(*) from items) as 'total products',
 (select count(*) from orders) as 'total orders',
 (select sum(quantity) from orders) as 'total quantity sold',
 (select sum(stock_quantity) from items) as 'total stock quantity',
 (select round(avg(selling_price))from items) as 'average selling price';

#51
select i.item_name,sum(o.quantity*i.selling_price) as 'revenue generated'
from items i inner join orders o 
on i.item_id=o.item_id
group by i.item_name;

#52
select i.item_name 'top 3 revenue generating products',sum(o.quantity*i.selling_price) as 'revenue' from orders o inner join items i
on i.item_id=o.item_id
group by i.item_name
order by revenue desc
limit 3;

#53
select i.category,sum(o.quantity*i.selling_price) as 'revenue'
from orders o inner join items i on i.item_id=o.item_id
group by i.category;

#54
select i.supplier_name,sum(o.quantity*i.selling_price) as 'total revenue'
from orders o inner join items i 
on i.item_id=o.item_id
group by i.supplier_name;

#55
select round(avg(o.quantity*i.selling_price)) as 'average revenue per order'
from orders o inner join items i 
on i.item_id=o.item_id;

#completed 

select * from items;
select *from orders;
