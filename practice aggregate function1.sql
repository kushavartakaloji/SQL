use data;	

create table student_details (student_id int primary key,student_name varchar(50) not null,email varchar(100) unique,age int check (age >= 18),course varchar(30) default 'python',city varchar(30) not null,fees int check (fees > 0));

insert into student_details values
(1, 'amit', 'amit@gmail.com', 21, 'python', 'pune', 15000),
(2, 'neha', 'neha@gmail.com', 22, 'sql', 'mumbai', 10000),
(3, 'rahul', 'rahul@gmail.com', 20, 'python', 'pune', 15000),
(4, 'priya', 'priya@gmail.com', 23, 'data science', 'delhi', 25000),
(5, 'sneha', 'sneha@gmail.com', 21, 'sql', 'pune', 10000),
(6, 'rohit', 'rohit@gmail.com', 24, 'java', 'mumbai', 18000),
(7, 'pooja', 'pooja@gmail.com', 22, 'python', 'delhi', 15000),
(8, 'akash', 'akash@gmail.com', 25, 'data science', 'pune', 25000),
(9, 'kiran', 'kiran@gmail.com', 20, 'sql', 'delhi', 10000),
(10, 'anil', 'anil@gmail.com', 23, 'java', 'pune', 18000),
(11, 'riya', 'riya@gmail.com', 21, 'python', 'mumbai', 15000),
(12, 'manoj', 'manoj@gmail.com', 26, 'data science', 'delhi', 25000),
(13, 'swati', 'swati@gmail.com', 22, 'sql', 'mumbai', 10000),
(14, 'vijay', 'vijay@gmail.com', 24, 'java', 'delhi', 18000),
(15, 'komal', 'komal@gmail.com', 20, 'python', 'pune', 15000),
(16, 'sachin', 'sachin@gmail.com', 25, 'data science', 'mumbai', 25000),
(17, 'meera', 'meera@gmail.com', 23, 'sql', 'pune', 10000),
(18, 'varun', 'varun@gmail.com', 21, 'java', 'mumbai', 18000),
(19, 'anjali', 'anjali@gmail.com', 22, 'python', 'delhi', 15000),
(20, 'nikhil', 'nikhil@gmail.com', 24, 'data science', 'pune', 25000),
(21, 'deepa', 'deepa@gmail.com', 26, 'sql', 'delhi', 10000),
(22, 'suresh', 'suresh@gmail.com', 20, 'java', 'pune', 18000),
(23, 'kavya', 'kavya@gmail.com', 23, 'python', 'mumbai', 15000),
(24, 'arjun', 'arjun@gmail.com', 25, 'data science', 'delhi', 25000),
(25, 'pallavi', 'pallavi@gmail.com', 21, 'sql', 'mumbai', 10000),
(26, 'omkar', 'omkar@gmail.com', 22, 'java', 'delhi', 18000),
(27, 'tejas', 'tejas@gmail.com', 24, 'python', 'pune', 15000),
(28, 'gauri', 'gauri@gmail.com', 20, 'data science', 'mumbai', 25000),
(29, 'varsha', 'varsha@gmail.com', 23, 'sql', 'pune', 10000),
(30, 'sahil', 'sahil@gmail.com', 26, 'java', 'delhi', 18000);
select * from student_details;
select min(fees) as min_fees from student_details;
select max(fees) as max_fees from student_details;
select course, avg(fees) as avg_fees from student_details group by course;
select  city,count(student_id) as count_student from student_details group by city;
select course,count(student_id)as count_student from student_details group by course having count(student_id)>5;
select city, count(age) as count_age from student_details group by city having count(age)>22;
select course,sum(fees) as totl_fees from student_details group by course having sum(fees)>10000;
select city,round(avg(age),0) as avg_age from student_details group by city having avg(age)>22;
select course,max(fees) as max_fees from student_details group by course having max(fees)>18000;
select course , sum(fees) as total_fees from student_details group by course having sum(fees)>10000;
select* from student_details order by fees desc;
select * from student_details order by fees asc;
select * from student_details order by student_name asc;
select city, avg(fees) as avg_fees from student_details group by city order by avg(fees) desc;
select course,min(fees) as min_fees from student_details group by course order by min(fees) asc;
select * from student_details limit 4;
select * from student_details limit 5 offset 3;
select * from student_details limit 1 offset 10;
select course,max(fees) as max_fees from student_details group by course order by max(fees) desc limit 1 offset 1; 




