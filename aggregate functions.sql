use data;
create table faculty_details (teacher_id int primary key,teacher_name varchar(50) not null,email varchar(100) unique,subject varchar(50) not null,department varchar(50) default 'general',experience int check (experience >= 0),salary int not null);
select * from faculty_details;
insert into faculty_details values(1, 'rajesh', 'rajesh@gmail.com', 'mathematics', 'science', 8, 55000);
insert into faculty_details values(2, 'priya', 'priya@gmail.com', 'english', 'arts', 5, 42000);
insert into faculty_details values(3, 'amit', 'amit@gmail.com', 'physics', 'science', 10, 70000);
insert into faculty_details values(4, 'sneha', 'sneha@gmail.com', 'computer science', 'it', 6, 60000);
insert into faculty_details values(5, 'neha', 'neha@gmail.com', 'chemistry', 'science', 7, 58000);
insert into faculty_details values(6, 'rahul', 'rahul@gmail.com', 'history', 'arts', 4, 4000);
insert into faculty_details values(7, 'pooja', 'pooja@gmail.com', 'python', 'it', 5, 52000);
insert into faculty_details values(8, 'karan', 'karan@gmail.com', 'database', 'it', 9, 68000);
insert into faculty_details values(9, 'anjali', 'anjali@gmail.com', 'economics', 'commerce', 6, 56000);
insert into faculty_details values(10, 'vikram', 'vikram@gmail.com', 'accounting', 'commerce', 8, 62000);
insert into faculty_details values(11, 'viky', 'vikyam@gmail.com', 'accounting', 'general', 8, 62000);
delete from faculty_details where teacher_id=11;

--aggregate function--
select sum(salary)as total_salary from faculty_details;
select max(salary)  as max_salary from faculty_details;
select min(salary)  as min_salary from faculty_details;
select  round(avg(salary),1) as avg_salary from faculty_details;
select count(salary) as count_salary from faculty_details;
--group by--
 select department,max(salary)as max_salary from  faculty_details group by department;
 select department from  faculty_details group by department;
 select department,round(avg(salary),1)as avg_salary from  faculty_details group by department;
 select * from faculty_details;
 --having--
 select department,count(salary) as total_count from faculty_details group by department having department='it';
 
 --limi & offset--
select * from faculty_details limit 4;
select * from faculty_details limit 5 offset 3;
select * from faculty_details limit 1 offset 10;
 
 
