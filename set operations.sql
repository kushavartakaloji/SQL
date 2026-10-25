use data;
create table AA(id_name varchar(20));
insert into AA values('a'),('b'),('c'),('d');
select * from AA;

create table BB(id_name varchar(20));
insert into BB values('d'),('e'),('f');
select * from BB;

select * from AA union select * from BB; 
select * from AA union all select * from BB; 
select * from AA intersect select * from BB; 
select * from AA except select * from BB;   


