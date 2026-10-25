use data;
create table employees(emp_id int primary key,emp_name varchar(50),department varchar(30),city varchar(30),salary int,age int);
insert into employees values
(1, 'Akash', 'IT', 'Pune', 50000, 25),(2, 'Rahul', 'IT', 'Mumbai', 60000, 28),(3, 'Priya', 'HR', 'Pune', 45000, 26),
(4, 'Neha', 'HR', 'Mumbai', 55000, 29),(5, 'Amit', 'IT', 'Pune', 70000, 30),(6, 'Sneha', 'Sales', 'Delhi', 40000, 24),
(7, 'Rohan', 'Sales', 'Pune', 50000, 27),(8, 'Pooja', 'Finance', 'Mumbai', 65000, 32),(9, 'Vijay', 'Finance', 'Pune', 60000, 31),
(10, 'Kiran', 'IT', 'Delhi', 50000, 26),(11, 'Meera', 'HR', 'Pune', 45000, 28),(12, 'Sagar', 'Sales', 'Mumbai', 35000, 23);
select * from employees;

delimiter //
create procedure show_detail(in p_id int)
begin
        select * from employees where emp_id = p_id;
end //
delimiter ;
call show_detail(10);


delimiter //
create procedure show_salary(in sal int)
begin
        select * from employees where salary= sal ;
end //
delimiter ;
call show_salary(50000);


delimiter //
create  procedure show_emp_name (in p_id int)
begin
      select * from employees where emp_id = p_id;
end // 
delimiter ;
 call show_emp_name(3);
 
 delimiter //
 create procedure show_all(in P_name varchar(20))
 begin
       select * from employees where emp_name=P_name;
end //
delimiter ;
call show_all('amit');

delimiter //
create procedure show_city(in P_id int)
begin
      select city from employees where emp_id = p_id;
end //
delimiter ;
call show_city(4);
