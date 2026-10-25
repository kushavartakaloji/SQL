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

--arithematic operaters--

alter table faculty_details add column update_salary int as(salary+1000);
select update_salary,update_salary*12 as ann_salary from faculty_details;
alter table faculty_details add column dec_salary int as(salary-2000); 
alter table faculty_details add column annual_salary int as(update_salary*12);
alter table faculty_details add column half_salary int as(annual_salary/2);
select * from faculty_details;

--relational operators--

select * from faculty_details where annual_salary<50000;
select * from faculty_details where salary>50000;
select * from faculty_details where teacher_id>3;
select * from faculty_details where experience>=5;
select * from faculty_details where dec_salary<=60000;
select * from faculty_details where department='it';
select * from faculty_details where department!='it';
select*from faculty_details;

--logical operators--

select * from faculty_details where teacher_id=4 and experience=6;
select * from faculty_details where subject='english' or department='it';
select * from faculty_details where not department='it';
select*from faculty_details;

--special operators--

select * from faculty_details where teacher_name like 'a%';
select * from faculty_details where subject like '_a%';
select * from faculty_details where teacher_name like '%h';

select * from faculty_details where teacher_name  not like 'a%';
select * from faculty_details where subject not like '_a%';
select * from faculty_details where teacher_name  not like '%h';

select * from faculty_details where teacher_id is null;
select * from faculty_details where subject is not null;

select * from faculty_details where experience between 5 and 20;
select * from faculty_details where experience not between 5 and 20;

select * from faculty_details where teacher_id in (5,6,7,8);
select * from faculty_details where teacher_id not in(2,3,4,5);


 
 
 
 
























