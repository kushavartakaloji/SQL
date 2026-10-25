use data;
create table orderr(order_id int,dep_name varchar(20),stu_id int);
insert into orderr values(101,'it',1);
insert into orderr values(102,'cs',1);
select * from orderr;

select * from custt left join orderr on custt.cust_id=orderr.dep_name
union
select * from custt right join orderr on custt.cust_id=orderr.dep_name;

