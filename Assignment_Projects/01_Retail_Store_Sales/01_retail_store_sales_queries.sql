#project 1

-- Retail Store Sales Analysis System

CREATE DATABASE RetailStoreDB;
use RetailStoreDB;

CREATE TABLE store_sales
(
sale_id INT PRIMARY KEY AUTO_INCREMENT,
order_date DATE,
customer_name VARCHAR(50),
gender VARCHAR(10),
age INT,
city VARCHAR(40),
state VARCHAR(40),
product_name VARCHAR(60),
category VARCHAR(40),
quantity INT,
unit_price DECIMAL(10,2),
discount DECIMAL(10,2),
total_amount DECIMAL(10,2),
payment_mode VARCHAR(20),
salesperson VARCHAR(50)
);

INSERT INTO store_sales
(order_date,customer_name,gender,age,city,state,product_name,category,quantity,unit_price,discount,total_amount,payment_mode,salesperson)

VALUES

('2026-01-01','Rahul','Male',24,'Delhi','Delhi','Laptop','Electronics',1,55000,5000,50000,'Credit Card','Amit'),

('2026-01-02','Priya','Female',29,'Delhi','Delhi','Mobile','Electronics',2,18000,1000,35000,'UPI','Rohit'),

('2026-01-03','Ankit','Male',32,'Noida','UP','Chair','Furniture',4,2500,500,9500,'Cash','Neha'),

('2026-01-05','Sneha','Female',28,'Mumbai','Maharashtra','Sofa','Furniture',1,30000,2000,28000,'Debit Card','Amit'),

('2026-01-06','Rohan','Male',35,'Pune','Maharashtra','Television','Electronics',1,45000,3000,42000,'Credit Card','Neha'),

('2026-01-08','Meena','Female',41,'Jaipur','Rajasthan','Dining Table','Furniture',1,25000,1500,23500,'UPI','Rahul'),

('2026-01-10','Amit','Male',30,'Delhi','Delhi','Refrigerator','Electronics',1,42000,2000,40000,'Credit Card','Neha'),

('2026-01-12','Pooja','Female',27,'Lucknow','UP','Washing Machine','Electronics',1,28000,1000,27000,'Cash','Rohit'),

('2026-01-14','Karan','Male',26,'Chandigarh','Punjab','Office Chair','Furniture',2,4500,500,8500,'UPI','Rahul'),

('2026-01-15','Komal','Female',31,'Delhi','Delhi','Microwave','Electronics',1,15000,500,14500,'Debit Card','Amit'),

('2026-01-18','Sahil','Male',36,'Jaipur','Rajasthan','Bed','Furniture',1,38000,3000,35000,'Cash','Neha'),

('2026-01-19','Ritika','Female',25,'Noida','UP','Laptop','Electronics',1,60000,4000,56000,'Credit Card','Rahul'),

('2026-01-21','Deepak','Male',38,'Mumbai','Maharashtra','Air Conditioner','Electronics',1,52000,3000,49000,'UPI','Amit'),

('2026-01-22','Anjali','Female',34,'Pune','Maharashtra','Wardrobe','Furniture',1,32000,2000,30000,'Cash','Neha'),

('2026-01-23','Manoj','Male',42,'Delhi','Delhi','Mobile','Electronics',3,16000,2000,46000,'UPI','Rohit'),

('2026-01-25','Neha','Female',29,'Lucknow','UP','Study Table','Furniture',2,7000,1000,13000,'Debit Card','Rahul'),

('2026-01-26','Tarun','Male',40,'Delhi','Delhi','Television','Electronics',1,47000,2000,45000,'Cash','Amit'),

('2026-01-27','Shweta','Female',33,'Mumbai','Maharashtra','Sofa','Furniture',1,35000,3000,32000,'Credit Card','Neha'),

('2026-01-29','Mohit','Male',37,'Jaipur','Rajasthan','Laptop','Electronics',1,62000,5000,57000,'UPI','Rahul'),

('2026-01-30','Nisha','Female',26,'Delhi','Delhi','Mixer Grinder','Home Appliance',2,4500,500,8500,'Cash','Rohit');

-- basic questions

#1
select*from store_sales;

#2
select customer_name,city,product_name from store_sales;

#3
select customer_name,city from store_sales
where city="Delhi";

#4
select distinct product_name,category from store_sales
where category="electronics";

#5
select * from store_sales
where total_amount>30000;

#6
select customer_name,age from store_sales
where age>30;

#7
select* from store_sales
order by total_amount desc;

#8
select * from store_sales
where sale_id between 1 and 5;

#9
select customer_name from store_sales
where customer_name like "r%";

#10
select distinct city from store_sales;

-- intermidate questions

#11
select sum(total_amount) as "TOTAL SALES REVENUE" from store_sales;

#12
select avg(total_amount) as "AVERAGE SALES AMOUNT" from store_sales;

#13
select max(total_amount) as "HIGHEST SALE AMOUNT" from store_sales;

#14
select min(total_amount) as "LOWEST SALE AMOUNT" from store_sales;

#15
select count(sale_id) as "TOTAL ORDERS" from store_sales;

#16
select city,sum(total_amount) as "TOTAL SALES" from store_sales
group by city;

#17
select category,sum(total_amount) as "TOTAL SALES" from store_sales
group by category;

#18
select salesperson,sum(total_amount) as  "TOTAL REVENUE" from store_sales
group by salesperson;

#19
SELECT payment_mode,count(sale_id) as "ORDERS COUNT" from store_sales
group by payment_mode;

#20
select customer_name,count(customer_name) as "PURCHASE REPEATS" from store_sales
group by customer_name
having count(customer_name)>1;

set SQL_SAFE_UPDATES=0;
update store_sales
set customer_name='Karan'
where customer_name = 'amit';

-- advanced questions

#21
select city,sum(total_amount) as "Highest sales" from store_sales
group by city
order by sum(total_amount) desc
limit 1; 

#22
select category,sum(total_amount) as "Highest revenue is" from store_sales
group by category
order by sum(total_amount) desc
limit 1;

#23
select monthname(order_date) as "month",sum(total_amount) as "total sales" from store_sales
group by monthname(order_date);

#24
select customer_name,total_amount as "top 5 sale transactions" from store_sales
order by total_amount desc
limit 5;

#25
select product_name,sum(quantity) as  "quantity sold total" from store_sales
group by product_name;

#26
select city,avg(total_amount) as "average sales" from store_sales
group by city;

#27
select sale_id,quantity*unit_price as "Gross amount",total_amount from store_sales;
#here to see gross amount column inside the dataset like all columns and at last we want gross_smount means use select* "," comma to seperate it and view gross amt in full dataset as a virtual column

#28
select customer_name,payment_mode from store_sales
where payment_mode="UPI";

#29
select payment_mode,count(payment_mode) from store_sales
group by payment_mode
order by count(payment_mode) desc
limit 2; 
#here upi and cash are same count we would not know that if we use limit there we should use some advanced function (subqueries)

#30
select product_name,unit_price from store_sales
where category="Furniture" # here we can use "AND" function also like where category="Furniture" and unit_price>20000;
having unit_price>20000;

#31
select distinct customer_name,age from store_sales 
where age between 25 and 35; #or use where age>=25 and age<=35;
#in this dataset karan is 2 times so it should return only one karan but its giving karan because the ages are different the columns which i write after distinct should
  have duplicate values then only it will give only one name one karan

#32
select gender,count(gender) from store_sales
group by gender;

#33
select state,sum(total_amount) as "total sales" from store_sales
group by state;

#34
select salesperson,sum(total_amount) from store_sales
group by salesperson
order by sum(total_amount) desc
limit 1;

#35
select count(sale_id) as "Total Orders",sum(total_amount) as 'total revenue',
max(total_amount) as 'highest sale',min(total_amount) as 'lowest sale',avg(quantity*unit_price) as 'average order value' from store_sales;
#,#quantity*unit_price as 'gross amount' = gross amount calculation might not be necessary if i can give qty*unit_price cal inside avg() 

select*from store_sales;




