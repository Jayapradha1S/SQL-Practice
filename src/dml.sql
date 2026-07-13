--dml
--insert
insert into Department values(23,'civil','chennai'),(563,'ece','chennai');

---insert from another table
create table dept (
id int,
name varchar(20),
loc varchar(20)
);
insert into dept values(30,'it','coimbatore'),(1232,'marketing','salem');
select * from Department;
insert into Department select *  from dept;

--constraint violation for each constraint

select * from staff;

INSERT INTO staff
(emp_id, emp_name, email, age, monthly_salary, dept_id)
VALUES
(101, 'Arun Kumar', 'arun@gmail.com', 24, 30000, 1);

INSERT INTO staff
(emp_id, emp_name, email, age, monthly_salary, dept_id)
VALUES
(102, 'Priya', 'priya@gmail.com', 26, 35000, 23);

INSERT INTO staff
(emp_id, emp_name, email, age, monthly_salary, dept_id)
VALUES
(103, 'Rahul', 'rahul@gmail.com', 28, 42000, 563);

INSERT INTO staff
(emp_id, emp_name, email, age, monthly_salary, dept_id)
VALUES
(104, 'Meena', 'meena@gmail.com', 22, 28000, 1);

INSERT INTO staff
(emp_id, emp_name, email, age, monthly_salary, dept_id)
VALUES
(105, 'Karthik', 'karthik@gmail.com', 30, 50000, 23);

select * from staff;

update staff
set monthly_salary=45000
where emp_id=101;

update staff
set monthly_salary=52000,emp_name='rahul sharma'
where emp_id=102;

update staff
set monthly_salary=50000
where dept_id=1;

update Department
set Department.location='Hyderabad'
from Department
JOIN staff 
on Department.dept_id=staff.dept_id
where staff.emp_name='rahul sharma';

select * from Department;
select * from staff;

delete staff
where emp_id = 103;

delete staff
from staff
join Department
on staff.dept_id=Department.dept_id
where Department.dept_name='civil';
