use data;
create table employees(emp_id int primary key,emp_name varchar(50),department varchar(30),city varchar(30),salary int,age int);
insert into employees values
(1, 'Akash', 'IT', 'Pune', 50000, 25),(2, 'Rahul', 'IT', 'Mumbai', 60000, 28),(3, 'Priya', 'HR', 'Pune', 45000, 26),
(4, 'Neha', 'HR', 'Mumbai', 55000, 29),(5, 'Amit', 'IT', 'Pune', 70000, 30),(6, 'Sneha', 'Sales', 'Delhi', 40000, 24),
(7, 'Rohan', 'Sales', 'Pune', 50000, 27),(8, 'Pooja', 'Finance', 'Mumbai', 65000, 32),(9, 'Vijay', 'Finance', 'Pune', 60000, 31),
(10, 'Kiran', 'IT', 'Delhi', 50000, 26),(11, 'Meera', 'HR', 'Pune', 45000, 28),(12, 'Sagar', 'Sales', 'Mumbai', 35000, 23);
select * from employees;


delimiter //
create procedure show_all_emp_id(in p_id int , out sal int)
begin
      select salary into sal from employees where emp_id=p_id;
end //
delimiter ;

call show_all_emp_id(1,@sal);
select @sal;

delimiter //
create procedure show_status (in name varchar(20),out emp varchar(20))
begin
      select city into emp from employees where emp_name=name ;
end //
delimiter ;
call show_status('priya',@emp);
select @emp;


delimiter //
create procedure show_dept(in p_id int,out dept varchar(20))
begin
      select department into dept from emplo 









