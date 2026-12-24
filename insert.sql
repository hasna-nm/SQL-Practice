use hasna;
create table Employee (Employee_ID int, Employee_Name  varchar(50), Age int,Gender varchar(10),Department varchar(30),Salary Decimal(10,2),Joining_Date date,Email varchar(100));
desc employee;
insert into Employee values(101,"Shemil",25,"Male","IT",35000.00,"2024-01-15","Shemil@gmail.com");
truncate table Employee;
insert into Employee values(101,"Shemil",25,"Male","IT",35000.00,"2024-01-15","Shemil@gmail.com"),(102,"Shibila",24,"Female","HR",28000.00,"2024-03-10","Shibila@gmail.com"),(103,"Fuaad",26,"Male","Finance",42000.00,"2023-06-20","Fuaad@gmail.com"),(104,"Ziya",23,"Female","IT",50000.00,"2022-11-05","Ziya@gmail.com"),(105,"Anchana",25,"Female","Marketing",32000.00,"2023-08-12","Anchana@gmail.com"),(106,"Hajira",25,"Female","Sales",38000.00,"2024-02-25","Hajira@gmail.com");
select *from Employee;

alter table Employee add primary key(Employee_ID);
desc Employee;
alter table Employee add constraint unique_number unique(Email);
update Employee set salary=45000 where Employee_ID=101;
delete from students_details where Roll_number=4;
