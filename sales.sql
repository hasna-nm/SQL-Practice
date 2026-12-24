use hasna;
select *from sales;
alter table sales modify column OrderDate date;
select product,quantity from sales;
select *from sales where TotalAmount>20000;
select *from sales where product="laptop";
select sum(Totalamount)as TotalAmount from sales;
select avg(TotalAmount) from sales;
select count(Quantity) from sales;
select max(TotalAmount) from sales;
select min(TotalAmount) from sales;
select product,TotalAmount from sales;
select *from sales order by Totalamount asc;
select *from sales order by Totalamount desc;
select product,quantity from sales order by Quantity asc;
select product,sum(TotalAmount) from Sales group by product;
select customer,avg(TotalAmount)as Average_Amount from sales group by Customer;
select product,sum(Quantity) from sales group by product order by sum(quantity) asc;


