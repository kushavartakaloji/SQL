use data;
create table const(id int,city varchar(20) default 'pune');
insert into const values(1,'pune');
insert into const values(2,'mumbai');
insert into const values(3,'pune');
select*from const;