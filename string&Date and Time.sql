use exam;
select *from ElectronicsSales;
select distinct upper(product) from ElectronicsSales;
select upper(product) from ElectronicsSales group by product;
select distinct lower(Category) from ElectronicsSales;
select distinct length(customer) from ElectronicsSales;
select concat(customer," Work in ",city) from ElectronicsSales;
select  distinct substring(product,1,4)as substring from ElectronicsSales;
select left(Category,4)as Left_Name from ElectronicsSales;
select upper("Hasna");
select right(customer,3)as Right_Name from ElectronicsSales;
select " rahul ";
select trim( "rahul" )as trim;
select replace(customer ,"a","@")as replace_letter from ElectronicsSales;
select reverse(customer)as Reverse_Name from ElectronicsSales;
select instr(customer,"a")as instr_a from ElectronicsSales;
select now();
select curdate();
select curtime();
use hasna;
select *from sales;
select year(OrderDate) from sales;
select monthname(OrderDate) from sales;
select Day(OrderDate) from sales;
select dayname(OrderDate) from sales;
select datediff(orderdate,"2005,11,12")from sales;
select date_add(OrderDate,interval 2 Day) from sales;
select date_sub(OrderDate,interval 2 day)from sales;
select last_day(OrderDate)from sales;




