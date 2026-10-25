use data;
create table con3(id int check(id>5));
insert into con3 values(6),(10);
select * from con3;
insert into con3 values(3);
insert into con3 values(8);