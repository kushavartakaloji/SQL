set autocommit=0;
create table abc(id int,name varchar(20),age int);
insert into abc values(1,'ruchi',25);
commit;
select*from abc;
insert into abc values(2,'abhi',27);
rollback;
select*from abc;

