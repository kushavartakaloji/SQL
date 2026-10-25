use data;
create table employees(emp_id int primary key,emp_name varchar(50),department varchar(30),city varchar(30),salary int,age int);
insert into employees values
(1, 'Akash', 'IT', 'Pune', 50000, 25),(2, 'Rahul', 'IT', 'Mumbai', 60000, 28),(3, 'Priya', 'HR', 'Pune', 45000, 26),
(4, 'Neha', 'HR', 'Mumbai', 55000, 29),(5, 'Amit', 'IT', 'Pune', 70000, 30),(6, 'Sneha', 'Sales', 'Delhi', 40000, 24),
(7, 'Rohan', 'Sales', 'Pune', 50000, 27),(8, 'Pooja', 'Finance', 'Mumbai', 65000, 32),(9, 'Vijay', 'Finance', 'Pune', 60000, 31),
(10, 'Kiran', 'IT', 'Delhi', 50000, 26),(11, 'Meera', 'HR', 'Pune', 45000, 28),(12, 'Sagar', 'Sales', 'Mumbai', 35000, 23);
select * from employees;
use data;
select * from employees where salary=(select max(salary) as max_salary from employees);
select * from employees where salary =(select min(salary)as min_salary from employees);
select * from employees where salary >(select avg(salary) as avg_salary from employees);
select * from employees where salary =(select salary from employees where emp_name='Rahul');
select * from employees where department=(select department from employees where emp_name='Amit');
select * from employees where salary > (select salary from employees where emp_name ='priya');
select * from employees where salary < (select salary from employees where emp_name ='priya');
select * from employees where city =(select city from employees where emp_name ='Akash');
select * from employees where salary=(select max(salary) from employees);
select * from employees where salary=(select min(salary) from employees);
select * from employees where salary >(select salary from employees where emp_name ='Neha');
select *from employees where salary < (select salary from employees where emp_name ='neha');

select * from employees where department = (select department,avg(salary) from employees group by department having avg(salary)>60000);

select * from employees where salary>(select avg(salary) from employees where department='IT');
select * from employees where salary>(select avg(salary) from employees where department='HR');
select max(salary) from employees where salary<(select max(salary)from employees );
select max(salary) from employees where salary<(select max(salary) from employees where salary<(select max(salary)as max_salary from employees));
select min(salary) from employees where salary>(select min(salary)from employees );
 














