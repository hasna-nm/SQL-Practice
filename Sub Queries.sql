CREATE DATABASE SUBQUERY_PRACTICE;
USE SUBQUERY_PRACTICE;

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50)
);

INSERT INTO Departments VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Sales'),
(4, 'Finance');

CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Salary INT,
    Dept_ID INT
);

INSERT INTO Employees VALUES
(101, 'Arun', 30000, 1),
(102, 'Rahul', 45000, 2),
(103, 'Anu', 35000, 2),
(104, 'Meera', 50000, 3),
(105, 'Vishnu', 28000, 1),
(106, 'Sneha', 60000, 3),
(107, 'Kiran', 40000, 4),
(108, 'Akhil', 55000, 2),
(109, 'Neha', 32000, 4),
(110, 'Ravi', 48000, 3);
select *from employees;
select *from employees where Salary>(select avg (salary) from employees);
#Find the employee or employees who receive the highest salary in the company.
select *from employees where Salary=(select max(salary) from employees);
#Display employees who work in the same department as Rahul.
select *from departments;
select *from employees;
select *from employees where dept_id=(select dept_id from employees where emp_name="Rahul");
#Find employees whose salary is less than the salary of Meera.
select *from employees where salary<(select salary from employees where emp_name="meera");
#Display employees whose salary is greater than the average salary of the IT department.
select *from employees where salary>(select avg(salary) from employees where dept_id=(select dept_id from departments where dept_name="it"));
#Find the employee or employees who receive the lowest salary in the company.
select *from employees where salary=(select min(salary) from employees);
#Display employees whose salary is equal to the average salary of the company.
select *from employees where salary=(select avg(salary) from employees);
#Display employees who work in departments where at least one employee earns more than ₹50,000.
select dept_id from employees where salary>50000;
select *from employees where dept_id in(select dept_id from employees where salary>50000);
#Display employees who do not work in departments where an employee earns more than ₹50,000.
select *from employees where dept_id not in(select dept_id from employees where salary>50000);
#Display employees whose salary is greater than at least one employee working in the HR department.
select *from employees where salary> any(select salary from employees where dept_id="1");
#Display employees whose salary is greater than all employees working in the HR department.
select *from employees where salary> all (select salary from employees where dept_id=1);




