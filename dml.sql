use data;
create table emp(emp_no int,emp_name varchar(20),emp_salary int);
select*from emp;
insert into emp values(1,'ruchi',45000);
insert into emp values(2,'neha',55000),(3,'shruu',40000);
insert into emp values(5,'puja',35000),(6,'sanika',50000);
delete from emp where emp_no=6;
delete from emp where emp_name='puja';
insert into emp (emp_name) values('sanika');
update emp set emp_salary=600000 where emp_name='sanika';
update emp set emp_no=4 where emp_salary=600000;




