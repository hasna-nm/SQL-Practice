use exam;
show tables;
select *from customer;
select *from orderss;
desc orderss;
SELECT orderss.Product, orderss.Amount, Customer.CustomerName, Customer.City FROM Customer INNER JOIN orderss ON Customer.CustomerID = orderss.CustomerID;
SELECT CustomerName, Product FROM orderss, Customer WHERE Amount > 3000;
SELECT orderss.OrderID, orderss.Product, Customer.CustomerName FROM Customer LEFT JOIN orderss ON Customer.CustomerID = orderss.CustomerID;
SELECT orderss.OrderID, customer.CustomerName, customer.City FROM customer RIGHT JOIN orderss ON customer.CustomerID = orderss.CustomerID;
SELECT orderss.OrderID, orderss.Product, customer.CustomerName, customer.City FROM customer CROSS JOIN orderss;
use hasna;
show tables;
desc employeees;
select  Full_Name,salary,if(salary>32000,"High salary","Low salary")as salary_status from employeees;
select  Full_Name,salary, 
case
when salary<30000 then "Low salary"
when salary<40000 then "Medium salary"
else "High salary"
end as salary_status 
from employeees;

