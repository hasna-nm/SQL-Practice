-- Data Cleaning
CREATE DATABASE Data_Cleaning;

USE Data_Cleaning;

CREATE TABLE Employeees (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(50),
    Department VARCHAR(50),
    City VARCHAR(50),
    Salary DECIMAL(10,2),
    Email VARCHAR(100)
);	

INSERT INTO Employeees VALUES
(1, 'Rahul', 'IT', 'Kochi', 35000, 'rahul@gmail.com'),
(2, 'Meera', 'HR', 'Kozhikode', 28000, NULL),
(3, 'Arjun', 'Finance', 'Kochi', NULL, 'arjun@gmail.com'),
(4, 'Sneha', 'Sales', 'Kannur', 32000, 'sneha@gmail.com'),
(5, 'Vishnu', 'IT', 'Kannur', 40000, NULL),
(6, 'Anjali', 'HR', NULL, 30000, 'anjali@gmail.com'),
(7, 'Kiran', NULL, 'Thrissur', 25000, 'kiran@gmail.com'),
(8, 'Divya', 'Finance', 'Thrissur', NULL, NULL),
(9, 'Akhil', 'Sales', 'Kochi', 35000, 'akhil@gmail.com'),
(10, 'Neha', 'HR', 'Kozhikode', 29000, 'neha@gmail.com'),
(11, 'Amal', 'IT', 'Kannur', NULL, 'amal@gmail.com'),
(12, 'Priya', 'Finance', NULL, 33000, NULL),
(13, 'Rohit', 'Sales', 'Thrissur', 31000, 'rohit@gmail.com'),
(14, 'Fathima', NULL, 'Kochi', 27000, 'fathima@gmail.com'),
(15, 'Nikhil', 'IT', 'Kozhikode', 38000, NULL);

select *from Employeees;
#Identify NULL values
select *from Employeees where Email is null or  Department is null or  city is null or salary is null;

#Remove unnecessary spaces
select trim(employee_name)as employee_name from employeees;
update employeees set employee_name= trim(employee_name);
#Convert department names to uppercase
update employeees set department=upper(department);
Set SQL_SAFE_UPDATES=0;
#Convert email addresses to lowercase –
update employeees set email=lower(email);
#Replace missing values
update employeees set email="Unknown" where email is null ;
update employees set city="Unknown" where city is null ;
update employees set salary=0.00 where salary is null ;
update employees set department="Unknown" where department is null ;









