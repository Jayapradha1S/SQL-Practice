select * from staff;

INSERT INTO Staff
(emp_id, emp_name, email, age, monthly_salary, dept_id, date_join)
VALUES

(103, 'Rahul Sharma', 'rahul@gmail.com', 27, 55000.00, 30, NULL),
(112, 'Priya', 'priya@gmail.com', 25, 47000.00, 563, NULL),
(105, 'Karthik', 'karthik@gmail.com', 29, 60000.00, 1232, NULL),
(106, 'Divya', 'divya@gmail.com', 23, 45000.00, 1, NULL),
(107, 'Suresh', 'suresh@gmail.com', 31, 70000.00, 30, NULL),
(108, 'Anitha', 'anitha@gmail.com', 26, 52000.00, 563, NULL),
(109, 'Vignesh', 'vignesh@gmail.com', 28, 58000.00, 23, NULL),
(110, 'Sneha', 'sneha@gmail.com', 24, 49000.00, 1232, NULL);

select * from Department;

select distinct dept_id from staff;

select emp_name,age+2 as age2 from staff;

select emp_name,age from staff order by age asc;

select emp_name,age from staff where monthly_salary>40000 and dept_id=1 order by age asc;

select top 5 emp_name,age from staff order by age asc;

select avg(monthly_salary) as avgsal from staff group by dept_id;


---structure+data
select * into emp2 from staff;
select * from emp2;
---structure 
select * into emp3 from emp2 where 1=0;
select * from emp3;

insert into emp3 select * from staff;

INSERT INTO Staff
(emp_id, emp_name, age, monthly_salary, dept_id)
VALUES

(120, 'Rahul', 27, 52000.00, 30)
select * from staff;