CREATE DATABASE NULL_FUNCTIONS_PRACTICE;
USE NULL_FUNCTIONS_PRACTICE;
CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(50),
    Phone VARCHAR(15),
    Email VARCHAR(100),
    City VARCHAR(50)
);
INSERT INTO Customers VALUES
(1, 'Arun', '9876543210', 'arun@gmail.com', 'Kozhikode'),
(2, 'Meera', NULL, 'meera@gmail.com', 'Kochi'),
(3, 'Rahul', '9876501234', NULL, 'Calicut'),
(4, 'Anu', NULL, NULL, 'Thrissur'),
(5, 'John', '9876547890', 'john@gmail.com', NULL),
(6, 'Diya', '9876512345', NULL, 'Kannur'),
(7, 'Vishnu', NULL, 'vishnu@gmail.com', 'Kochi'),
(8, 'Sneha', '9876522222', 'sneha@gmail.com', NULL),
(9, 'Amal', NULL, NULL, 'Palakkad'),
(10, 'Fathima', '9876533333', 'fathima@gmail.com', 'Malappuram');
CREATE TABLE Products (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(50),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Rating DECIMAL(3,1)
);
INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 55000, 4.5),
(102, 'Mobile', 'Electronics', 25000, NULL),
(103, 'Headphones', 'Accessories', 2000, 4.2),
(104, 'Keyboard', 'Accessories', 1500, NULL),
(105, 'Monitor', 'Electronics', 12000, 4.7),
(106, 'Mouse', 'Accessories', 800, NULL),
(107, 'Tablet', 'Electronics', 30000, 4.3),
(108, 'Printer', 'Electronics', 9000, NULL),
(109, 'Speaker', 'Accessories', 3500, 4.0),
(110, 'Webcam', 'Accessories', 2500, NULL);
CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Product_ID INT,
    Quantity INT,
    Discount DECIMAL(10,2),
    Shipping_Charge DECIMAL(10,2),
    Payment_Method VARCHAR(30),
    Delivery_Date DATE,
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID),
    FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
);
INSERT INTO Orders VALUES
(1001, 1, 101, 1, 2000, 500, 'UPI', '2026-11-10'),
(1002, 2, 102, 2, NULL, 300, 'Card', '2026-11-12'),
(1003, 3, 103, 3, 200, NULL, 'Cash', NULL),
(1004, 4, 104, 2, NULL, NULL, NULL, '2026-11-15'),
(1005, 5, 105, 1, 1000, 400, 'UPI', NULL),
(1006, 6, 106, 5, NULL, 200, NULL, '2026-11-18'),
(1007, 7, 107, 1, 1500, NULL, 'Card', '2026-11-20'),
(1008, 8, 108, 2, NULL, 350, 'UPI', NULL),
(1009, 9, 109, 4, 500, NULL, NULL, '2026-11-22'),
(1010, 10, 110, 2, NULL, 250, 'Cash', '2026-11-25'),
(1011, 1, 103, 2, 100, 150, 'UPI', NULL),
(1012, 3, 107, 1, NULL, NULL, 'Card', '2026-11-27'),
(1013, 5, 102, 1, 500, 300, NULL, NULL),
(1014, 7, 105, 2, NULL, 450, 'UPI', '2026-11-28'),
(1015, 9, 101, 1, 3000, NULL, 'Card', NULL);
select *from customers;
#is not null
select customer_Name,Email from customers where Email is not null;
#is null
select customer_Name,Email from customers where Email is null;
#ifnull
select customer_Name ,ifnull(email,"Not found")as email from customers;
#coalesce
select customer_name,coalesce(phone,email,"no info") from  customers;
#Display all customers whose phone number is not available.
select customer_Name,phone from customers where phone is null;
#Find all customers who have provided their email address.
select customer_Name,Email from customers where email is not null;
#Display products where either the category or rating is missing.
select *from  Products;
select product_Name,Category,Rating from  Products where Rating is null;
#Display all products with their ratings. If the rating is missing, display 0
select product_Name,ifnull(rating,"0")as rating from products;
#Display all orders with their shipping charges. Replace missing shipping charges with 100
select *from orders;
select order_id,ifnull(shipping_charge,100)as shipping_cost from orders;
#Display each customer's contact information. If the phone number is missing, use the email address instead.
select *from customers;
select customer_name,coalesce(phone,email,"no info") from  customers;
#Display each customer's preferred contact detail in this order:
#- Phone number
#- Email address
#- City
#- If all are missing, display 'No Contact Information'.
select customer_Name,coalesce(phone,email,city,"no contact information")as info from customers;
use hasna;
show tables;
select A.customer,A.orderid as order1,B.orderid as order2 from electronicssales A inner join electronicssales B on A.Customer=B.Customer and  A.orderid < B.orderid;






