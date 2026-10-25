use data;

create table employees1(emp_id int primary key,emp_name varchar(30),dept_id int,salary int);
insert into employees1 values(1, 'rahul', 101, 25000),(2, 'priya', 102, 30000),(3, 'amit', 101, 28000),(4, 'sneha', 103, 35000),
(5, 'riya', 105, 22000),(6, 'karan', null, 27000);
select * from employees1;

create table departments1 (dept_id int primary key,dept_name varchar(30),location varchar(30));
insert into departments1 values(101, 'it', 'pune'),(102, 'hr', 'mumbai'),(103, 'finance', 'delhi'),(104, 'marketing', 'hyderabad'),(106, 'sales', 'nashik');
select * from departments1;

select * from employees1 inner join departments1 on employees1.dept_id = departments1.dept_id;
select * from employees1 left join departments1 on employees1.dept_id = departments1.dept_id;
select * from employees1 right join departments1 on employees1.dept_id = departments1.dept_id;
select * from employees1 left join departments1 on employees1.emp_id = departments1.dept_id;  
select * from employees1 cross join departments1;












