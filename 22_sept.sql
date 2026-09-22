create database name;
use name;

CREATE TABLE Sal (
    Sale_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(50),
    City VARCHAR(30),
    Product VARCHAR(50),
    Category VARCHAR(30),
    Quantity INT,
    Sales_Amount DECIMAL(10,2),
    Profit DECIMAL(10,2)
);

INSERT INTO Sal VALUES
(1, 'Rahul', 'Jaipur', 'Laptop', 'Electronics', 2, 90000, 12000),
(2, 'Priya', 'Delhi', 'Mobile', 'Electronics', 3, 45000, 7000),
(3, 'Amit', 'Mumbai', 'Chair', 'Furniture', 5, 15000, 3000),
(4, 'Neha', 'Jaipur', 'Table', 'Furniture', 2, 12000, 2500),
(5, 'Ravi', 'Delhi', 'Headphones', 'Electronics', 4, 8000, 1800),
(6, 'Pooja', 'Mumbai', 'Laptop', 'Electronics', 1, 50000, 6500),
(7, 'Karan', 'Pune', 'Mobile', 'Electronics', 2, 30000, 5000),
(8, 'Sneha', 'Jaipur', 'Desk', 'Furniture', 3, 18000, 3500),
(9, 'Vikas', 'Delhi', 'Keyboard', 'Electronics', 5, 7500, 1500),
(10, 'Anjali', 'Mumbai', 'Chair', 'Furniture', 4, 12000, 2200),

(11, 'Rohit', 'Pune', 'Laptop', 'Electronics', 2, 95000, 13000),
(12, 'Simran', 'Jaipur', 'Mobile', 'Electronics', 1, 16000, 2500),
(13, 'Manish', 'Delhi', 'Table', 'Furniture', 3, 21000, 4000),
(14, 'Komal', 'Mumbai', 'Headphones', 'Electronics', 2, 5000, 1000),
(15, 'Arjun', 'Pune', 'Desk', 'Furniture', 2, 14000, 2800),
(16, 'Nisha', 'Jaipur', 'Laptop', 'Electronics', 1, 48000, 6000),
(17, 'Suresh', 'Delhi', 'Chair', 'Furniture', 6, 18000, 3600),
(18, 'Meena', 'Mumbai', 'Mobile', 'Electronics', 3, 42000, 6500),
(19, 'Deepak', 'Pune', 'Keyboard', 'Electronics', 4, 6000, 1200),
(20, 'Kavita', 'Jaipur', 'Table', 'Furniture', 2, 14000, 3000),

(21, 'Varun', 'Delhi', 'Laptop', 'Electronics', 1, 52000, 7000),
(22, 'Riya', 'Mumbai', 'Mobile', 'Electronics', 2, 28000, 4500),
(23, 'Mohit', 'Pune', 'Chair', 'Furniture', 5, 15000, 3000),
(24, 'Tanya', 'Jaipur', 'Desk', 'Furniture', 1, 7000, 1300),
(25, 'Gaurav', 'Delhi', 'Headphones', 'Electronics', 3, 7500, 1600),
(26, 'Shweta', 'Mumbai', 'Laptop', 'Electronics', 2, 88000, 11000),
(27, 'Akash', 'Pune', 'Table', 'Furniture', 4, 28000, 5500),
(28, 'Divya', 'Jaipur', 'Mobile', 'Electronics', 2, 30000, 5000),
(29, 'Nitin', 'Delhi', 'Keyboard', 'Electronics', 6, 9000, 1800),
(30, 'Isha', 'Mumbai', 'Chair', 'Furniture', 3, 9000, 1700),

(31, 'Yash', 'Pune', 'Laptop', 'Electronics', 1, 55000, 7500),
(32, 'Aarti', 'Jaipur', 'Mobile', 'Electronics', 4, 56000, 8500),
(33, 'Raj', 'Delhi', 'Desk', 'Furniture', 2, 13000, 2500),
(34, 'Muskan', 'Mumbai', 'Table', 'Furniture', 3, 18000, 3500),
(35, 'Vivek', 'Pune', 'Headphones', 'Electronics', 5, 10000, 2200),
(36, 'Pallavi', 'Jaipur', 'Laptop', 'Electronics', 2, 92000, 12500),
(37, 'Sameer', 'Delhi', 'Chair', 'Furniture', 4, 12000, 2400),
(38, 'Sakshi', 'Mumbai', 'Mobile', 'Electronics', 1, 15000, 2300),
(39, 'Harsh', 'Pune', 'Keyboard', 'Electronics', 3, 4500, 900),
(40, 'Preeti', 'Jaipur', 'Table', 'Furniture', 5, 35000, 7000),

(41, 'Abhishek', 'Delhi', 'Laptop', 'Electronics', 2, 100000, 14000),
(42, 'Nandini', 'Mumbai', 'Mobile', 'Electronics', 3, 45000, 7000),
(43, 'Rakesh', 'Pune', 'Chair', 'Furniture', 2, 6000, 1200),
(44, 'Bhavna', 'Jaipur', 'Desk', 'Furniture', 4, 28000, 5500),
(45, 'Tarun', 'Delhi', 'Headphones', 'Electronics', 2, 4000, 800),
(46, 'Shivani', 'Mumbai', 'Laptop', 'Electronics', 1, 47000, 6000),
(47, 'Ankit', 'Pune', 'Table', 'Furniture', 2, 15000, 2800),
(48, 'Renu', 'Jaipur', 'Mobile', 'Electronics', 2, 32000, 5200),
(49, 'Lokesh', 'Delhi', 'Keyboard', 'Electronics', 5, 7500, 1500),
(50, 'Pankaj', 'Mumbai', 'Chair', 'Furniture', 6, 18000, 3500);

select * from Sal;

-- Q1. Find the total number of sales records.
select count(*) from sales;

-- Q2. Count the number of sales made in Jaipur.
select count(*) from sales where city = 'Jaipur';

-- Q3. Count the number of sales where Quantity > 3.
select count(*) from sal where quantity > 3;

-- Q4. Count the number of Electronics category sales.
select count(*) from sal
where category = 'Electronics';

-- Q5. Count the number of sales where Sales_Amount > 50000.
select count(*)
from sal 
where sales_amount > 50000;

-- Q6. Find the total Sales_Amount of all sales.
select sum(Sales_Amount) from sal; 

-- Q7. Find the total sales amount for Jaipur.
select sum(sales_amount) 
from sal 
where city = 'Jaipur';

-- Q8. Find the total sales amount for the Electronics category.
select sum(sales_amount)
from sal 
where category = 'Electronics';

-- Q9. Find the total Profit where Sales_Amount > 50000.
select sum(profit) 
from sal 
where sales_amount > 50000;

-- Q10. Find the total sales amount where Quantity >= 3.
select sum(sales_amount)
from sal
where quantity >= 3;

-- Q11. Find the average Sales_Amount of all sales.
select avg(sales_amount)
from sal;

-- Q12. Find the average sales amount for Delhi.
select avg(sales_amount)
from sal
where city = 'Delhi';

-- Q13. Find the average Quantity where Sales_Amount > 30000.
select avg(quantity)
from sal 
where sales_amount > 30000;

-- Q14. Find the average sales amount where Quantity > 3.
select avg(Sales_amount)
from sal 
where quantity > 3;

-- Q15. Find the minimum Sales_Amount.
select min(sales_amount)
from sal; 

-- Q16. Find the minimum sales amount in Jaipur.
select min(sales_amount)
from sal 
where city = 'Jaipur';

-- Q17. Find the minimum Profit for Furniture category.
select min(profit) 
from sal 
where category = 'Furniture';

-- Q18. Find the total sales amount for Delhi where Quantity > 2.
select sum(sales_amount)
from sal 
where city = 'Delhi' and quantity > 2;

-- Q19. Find the average profit for Jaipur where Sales_Amount > 20000.
select avg(profit) 
from sal 
where city = 'Jaipur' and sales_amount > 20000;

-- Q20. Count the number of Laptop sales.
select count(*)
from sal
where product = 'laptop';

-- Q21. Find the total quantity sold for Electronics where Profit > 5000.
select count(quantity)
from sal
where category = 'Electronics' and profit > 5000;

-- Q22. Find the maximum profit for Mumbai where Quantity >= 2.
select max(profit) 
from sal 
where city = 'Mumbai' and quantity >= 2;

-- group by

-- Find total sales for each city.
select sum(sales_amount)
from sal 
group by city;


-- Find minimum profit for each city.
select min(profit)
from sal
group by city;

-- Count the number of sales for each product.
select product, count(*)
from sal
group by product;

-- Find average quantity for each category.
select category, avg(quantity)
from sal
group by category;

-- group by + where

-- Find total sales for each city where Quantity > 3.
select city,sum(sales_amount)
from sal 
where quantity > 3
group by city;

-- Count Electronics sales for each city.
select city, count(*)
from sal 
where category = 'Electronics'
group by city;









