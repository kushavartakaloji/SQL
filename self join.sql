use data;
create table order3(order_id int,order_name varchar(20),emp_id int); 
insert into order3 values(1,'rashi',1);
insert into order3 values(2,'riya',2);
insert into order3 values(3,'siya',1);
insert into order3 values(4,'diya',2);

select e1.order_name as staff,e2.order_name as head from order3 e1 left join order3 e2 on e1.emp_id=e2.order_id;

select e.order_name as employee,m.order_name as manager from order3 e left join order3 m on e.emp_id=m.order_id; 