use hasna;
select *from employeees;
select *from employeees where salary>35000;
select Department,count(*)as total_employee from employeees group by Department having total_employee>1;
select *from employeees limit 3;
select *from employeees where Gender in ("female");
select *from employeees where age between 23 and 25;
select *from employeees where Full_Name like "S%";
SELECT avg(Salary) from employeees;
#sub query
select *from employeees where salary >(select avg(Salary) from employeees);
select *from employeees where Salary =(select max(Salary) from employeees);

