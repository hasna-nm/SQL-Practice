use hasna;
create table Emp_bckp as (select *from employeees);
show tables;
select *from Emp_bckp;
#common table expression,CTE
select *from employeees where salary >20000;
with abvslr as(select *from employeees where salary>30000)
select *from abvslr;
select *from employeees;
delimiter //
create procedure get_emp()
begin
   select *from employeees;
end //
delimiter ;
call get_emp;
   
