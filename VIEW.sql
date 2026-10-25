use data;
create table employees(emp_id int primary key,emp_name varchar(50),department varchar(30),city varchar(30),salary int,age int);
insert into employees values
(1, 'Akash', 'IT', 'Pune', 50000, 25),(2, 'Rahul', 'IT', 'Mumbai', 60000, 28),(3, 'Priya', 'HR', 'Pune', 45000, 26),
(4, 'Neha', 'HR', 'Mumbai', 55000, 29),(5, 'Amit', 'IT', 'Pune', 70000, 30),(6, 'Sneha', 'Sales', 'Delhi', 40000, 24),
(7, 'Rohan', 'Sales', 'Pune', 50000, 27),(8, 'Pooja', 'Finance', 'Mumbai', 65000, 32),(9, 'Vijay', 'Finance', 'Pune', 60000, 31),
(10, 'Kiran', 'IT', 'Delhi', 50000, 26),(11, 'Meera', 'HR', 'Pune', 45000, 28),(12, 'Sagar', 'Sales', 'Mumbai', 35000, 23);
select * from employees;

create view high_salary as(select * from employees where salary>50000);
select * from high_salary;

show create view high_salary;

create view max_salary as(select * from employees where salary>50000 and city='pune');
select * from max_salary;

drop view high_salary;

create view show_departmentss as(select * from employees where department in('IT','HR'));
select * from show_departmentss;

create or replace view show_dept as(select* from employees where department='IT' order by salary desc);
select * from show_dept;



create view it_employees as(select * from employees where department='IT');
select * from it_employees;

show create view it_employees;

drop view it_employees;

create view employee_salary as(select emp_id,emp_name,salary from employees);
select * from employee_salary;

create or replace view high_salary as(select * from employees where salary>55000);
select * from high_salary;


create view department_salary as(select department,avg(salary) as avg_salary from employees group by department);
select * from department_salary;
