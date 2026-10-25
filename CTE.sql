use data;
create table employees(emp_id int primary key,emp_name varchar(50),department varchar(30),city varchar(30),salary int,age int);
insert into employees values
(1, 'Akash', 'IT', 'Pune', 50000, 25),(2, 'Rahul', 'IT', 'Mumbai', 60000, 28),(3, 'Priya', 'HR', 'Pune', 45000, 26),
(4, 'Neha', 'HR', 'Mumbai', 55000, 29),(5, 'Amit', 'IT', 'Pune', 70000, 30),(6, 'Sneha', 'Sales', 'Delhi', 40000, 24),
(7, 'Rohan', 'Sales', 'Pune', 50000, 27),(8, 'Pooja', 'Finance', 'Mumbai', 65000, 32),(9, 'Vijay', 'Finance', 'Pune', 60000, 31),
(10, 'Kiran', 'IT', 'Delhi', 50000, 26),(11, 'Meera', 'HR', 'Pune', 45000, 28),(12, 'Sagar', 'Sales', 'Mumbai', 35000, 23);
select * from employees;

with show_city as
(select * from employees where department='HR')
select * from show_city;

with show_table as
(select emp_name ,salary, department from employees where department='IT' and city='pune')
select * from show_table;

with show_salary as
(select * from employees where salary>55000)
select * from show_salary;

with show_name as 
(select emp_name,department,salary from employees)
select * from show_name;

with show_avg_salary as
(select avg(salary)as avg_salary from employees)
select* from show_avg_salary;

with show_max_salary as
(select max(salary)as max_salary from employees)
select* from show_max_salary;

with show_min_salary as
(select min(salary)as min_salary from employees)
select* from show_min_salary;


with show_total_emp as
(select department,count(emp_id)as total_emp from employees group by department)
select * from show_total_emp;


with show_avg_salary as
(select department,avg(salary)as avg_salary from employees group by department)
select * from show_avg_salary;

with show_city as
(select * from employees where city='pune' and salary>50000)
select * from show_city;