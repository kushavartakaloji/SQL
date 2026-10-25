use data;
set autocommit=0;
start transaction;
create table stud2(std_id int,age int,marks int);
select *from stud2;
savepoint zero;
insert into stud2 values(1,23,75);
select*from stud2;
savepoint one;
insert into stud2 values(1,25,85);
select*from stud2;
savepoint two;

rollback to two;
select*from stud2;