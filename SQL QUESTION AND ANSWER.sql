1.Display the details of all employees
   select * from employees;

2.Display the depart information from department table
   select department from employees;

3.Display the name and job for all the employee SELECT ENAME JOB FROM EMP:
   select emp_name from employees;

4.Display the name and salary for all the employees
   select emp_name,salary from employees;

5.Display the employee no and total salary for all the employees 
    select count(emp_id),sum(salary) from employees;

6.Display the employee name and annual salary for all employees.
    select emp_name,salary*12 as annual_salary from employees;

7.Display the names of all the employees who are working in depart number 10.
    select * from employees where department_id=10;

8.Display the names of all the employees who are working as clerks and drawing a salary more than 3000.
    select * from employees where department ='clerk' and salary >3000;

9.Display the employee number and name who are earning comm.
    select emp_no,emp_name from employees where comm is not null;

10.Display the employee number and name who do not earn any comm.
    select emp_no,emp_name from employees where comm is  null;

11.Display the names of employees who are working as clerks, salesman or analyst and drawing a salary more than 3000.
	select * from employees where department in (clerks,salesman,analyst) and salary>3000;



18.Display the names of employees working in depart number 10 or 20 or 40 or employees working as CLERKS, SALESMAN or ANALYST.
    select emp_name from employees where department in (10,20,40) or job in (clerks,salesman,analyst);

19.Display the names of employees whose name starts with alphabet S.
    select * from employees where emp_name like 's%';

20.Display the Employee names for employees whose name ends with alphabet S.
    select * from employees where emp_name like '%s';

21.Display the names of employees whose names have second alphabet A in their names.
    select * from employees where emp_name like '_a%';

22.Select the names of the employee whose names is exactly five characters in length.
    select * from employees where emp_name like '_____';

23.Display the names of the employee who are not working as MANAGERS.
    select * from emplyees where job!= manager;

24.Display the names of the employee who are not working as SALESMAN OR CLERK OR ANALYST.
    select * from employees where department not in(salesman,clerks,analyst);

25.Display all rows from emp table.
    select * from employees;

26.Display the total number of employee working in the company.
    select count(emp_id)as total_emp from employees;

27.Display the total salary beiging paid to all employees.
    select sum(salary) as total_salary from employees;

28. Display the maximum salary from emp table.
    select max(salary) as max_salary from employees;

29.Display the minimum salary from emp table.
    select min(salary) as min_salary from employees;

30.Display the average salary from emp table..
    select avg(salary) as avg_salary from employees;

31.Display the maximum salary being paid to CLERK.
    select max(salary) as max_salary from employees where department='clerk';

32.Display the maximum salary being paid to department number 20.
    select max(salry) as max_salary from employees where department_no=20;

33.Display the minimum salary being paid to any SALESMAN.
    select min(salary) as min_salary from employees where department='salesman';

34.Display the average salary drawn by MANAGERS.
    select avg(salary) as avg_salary from employees where department = 'managers';

35.Display the total salary drawn by ANALYST working in depart number 40.
    select sum(salary) as total_salary from employees where department_no=40;

36.Display the names of the employee in order of salary i.e the name of the employee earning lowest salary should appear first.
    select emp_name,salary from employees order by salary asc;

37.Display the names of the employee in descending order of salary.
    select emp_name,salary from employees order by salary desc;

38.Display the names of the employee in order of employee name.
    select * from employees order by emp_name asc;

39.Display empno, ename, deptno, sal sort the output first base on name and within name by deptno and within deptno by sal.
    select emp_no,emp_name,dept_no,salary from employees order by emp_no,emp_name,dept_no,salary asc;

40.Display the name of the employee along with their annual salary (sal*12). The name of the employee earning highest annual salary should apper first.
    select emp_name ,salary*12 as annual_salary from employees order by annual_salary desc;

41.Display name, salary, hra, pf, da, total salary for each employee. The output should be in the order of total salary, hra 15% of salary, da 10% of salary, pf 5% salary, total salary will be(salary+hra+da)-pf. 
    select emp_name,salary*15/100 as hra,salary*10/100 as da,salary*5/100 as pf ,( salary+salary*15/100 + salary*10/100 )-salary*5/100 as total_salary from employees order by total_salary asc ;

42.Display depart numbers and total number of employees working in each department.
    select department,count(emp_id) as total_emp from employees group by department;

43.Display the various jobs and total number of employees within each job group.
    select job,count(emp_id) as total_empoyee from employees group by job;

44.Display the depart numbers and total salary for each department.
    select department,sum(salary) as total_salary from employees group by department;

45.Display the depart numbers and max salary for each department.
    select department,max(salary) as total_salary from employees group by department;

46. Display the various jobs and total salary for each job
	select job,sum(salary)as total_salary from employees group by job;   

47. Display the depart numbers with more than three employees in each dept.
    select department,count(emp_id) as total_salary from employees group by department having count(emp_id)>3;

48.Display the various jobs along with total salary for each of the jobs where total salary is greater than 40000,
    select jobs,sum(salary) as total_salary from employees group by jobs having sum(salary)>40000;

49.Display the various jobs along with total number of employees in each job. The output should contain only those jobs with more than three employees.
	select jobs,count(emp_id) as total_salary from employees group by jobs having count(emp_id)>3;



57.Display the employee names who are working in accounting department.
   select emp_name from employees where department = 'accounting';
58.Display the employee names who are working in Chicago.
   select emp_name from employees where department = 'chicago';
   
  