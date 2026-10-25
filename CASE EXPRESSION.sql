use data;
create table employees(emp_id int primary key,emp_name varchar(50),department varchar(30),city varchar(30),salary int,age int);
insert into employees values
(1, 'Akash', 'IT', 'Pune', 50000, 25),(2, 'Rahul', 'IT', 'Mumbai', 60000, 28),(3, 'Priya', 'HR', 'Pune', 45000, 26),
(4, 'Neha', 'HR', 'Mumbai', 55000, 29),(5, 'Amit', 'IT', 'Pune', 70000, 30),(6, 'Sneha', 'Sales', 'Delhi', 40000, 24),
(7, 'Rohan', 'Sales', 'Pune', 50000, 27),(8, 'Pooja', 'Finance', 'Mumbai', 65000, 32),(9, 'Vijay', 'Finance', 'Pune', 60000, 31),
(10, 'Kiran', 'IT', 'Delhi', 50000, 26),(11, 'Meera', 'HR', 'Pune', 45000, 28),(12, 'Sagar', 'Sales', 'Mumbai', 35000, 23);
select * from employees;

select * ,
case
    when salary>=60000 then 'high'
    when salary>=55000 then 'average'
    else 'low_salary'
end as result
from employees;

select 
emp_name,salary,
case
    when salary>=60000 then 'senior'
    when salary>=55000 then 'mid-level'
    else 'junior'
end as employee_level
from employees;


select 
emp_name,salary,
case
    when salary>=60000 then 'good'
    else 'average'
end as salary_status
from employees;

select * ,
case
    when salary>=80000 then '18% bonus'
    when salary>=60000 then '10% bonus'
    else '10 bonus'
end as bonus_status
 from employees;
 
 select * ,
 case
     when department='IT' then salary+ 5000
     when department='HR' then salary+ 3000
     else 'salary'+ 2000
end as new_salary
from employees;


select 
emp_name,salary,
case
    when salary>=80000 then '20%'
    when salary>=60000 then '10%'
    else '5%'
end as tax_category
from employees;
 
 
 select 
 emp_name,city,
 case
     when city='pune' then 'pune office'
     when city='mumbai' then 'mumbai office'
     when city='delhi' then 'delhi office'
end as office_location
from employees;

select
emp_name,salary,
case
    when salary<50000 then 'low salary'
    when salary>=50000 then 'medium salary'
    when salary>=70000 then 'high salary'
 end as salary_range
 from employees;
 
 select
 emp_name,salary,
 case
	when salary>=100000 then 'very high'
    when salary>=75000 then 'high'
    when salary>=50000 then 'medium'
    else 'low'
end as salary_category
from employees;


select
emp_name,department,
case
    when department='IT' then 'techniacal'
    when department='HR' then 'non-techniacal' 
    when department='SALES' then 'business'
    else 'other'
end as department_type
from employees;


select
emp_name,salary,
case
     when salary>=90000 then 'A'
     when salary>=70000 then 'B'
     when salary>=50000 then 'c'
     else 'd'
end as salary_grade
from employees;

 
 
 
