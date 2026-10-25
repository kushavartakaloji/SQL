use data;
create table info(id int,name varchar(20),age int,city varchar(20));
alter table info add column mobile_no int;
alter table info drop column mobile_no ;
alter table info rename column name to first_name;
alter table info modify column city varchar(15);
select*from info;
