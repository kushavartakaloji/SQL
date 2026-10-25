use data;
create table emp1(emp_id int primary key,emp_name varchar(20),emp_salary int);
insert into emp1 values(1,'ruchi',35000);
insert into emp1 values(2,'rashi',45000);
insert into emp1 values(3,'ram',55000);
select * from emp1;

create table emp2(emp_id int primary key ,emp2_name varchar(20),emp_salary int,
foreign key(emp_id) references emp1(emp_id));
insert into emp2 values(1,'neha',1);
insert into emp2 values(2,'sneha',3);
insert into emp2 values(3,'riya',2);
select * from emp2;


