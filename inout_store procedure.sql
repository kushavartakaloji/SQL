use data;
create table staff(staff_id int unique,staff_name varchar(30) primary key,age int,experience int not null,salary int,city varchar(20) default 'pune');
insert into staff values (1,'ram',30,5,30000,'pune'),(2,'riya',32,6,35000,'thane'),(3,'sneha',35,9,40000,'mumbai'),(4,'teena',37,7,38000,'pune'),(5,'shruu',32,6,35000,'beed'),(6,'shyam',35,10,45000,'nashik'),
(7,'priya',40,11,48000,'nanded'),(8,'shiv',38,9,42000,'mumbai'),(9,'dev',35,6,32000,'beed'),(10,'diya',45,15,60000,'nagpur'),(11,'sonali',28,3,25000,'pune'),(12,'rahul',39,7,36000,'mumbai'),
(13,'ganesh',43,17,65000,'pune'),(14,'siya',40,10,45000,'thane'),(15,'ninesh',38,12,500000,'nagpur');

delimiter //
create procedure up_salary(in p_id int,inout up_salary int)
begin
      set up_salary=up_salary+500;
      update staff set up_salary=salary+500 where staff_id=p_id;
end //
delimiter ;

set @sal=2000;
call up_salary(1,@sal);
select @sal;


