select * from Department;
select * from staff;
select distinct staff.dept_id,dept_name from staff right join Department on staff.dept_id=Department.dept_id;
insert into Department values(3,'ai','herrr');


--emp count for each dept
select dept_name,count(emp_id) as emp_count 
from staff s 
right join Department d 
on s.dept_id=d.dept_id 
group by d.dept_name;

--show null matched dept with employees
select dept_name ,d.dept_id 
from Department d
left join staff s 
on d.dept_id=s.dept_id  
where s.dept_id is null;


---employees in IT dept
select emp_name
from staff s
left join Department d
on s.dept_id=d.dept_id 
where dept_name='it';


---emp count for each dept
select count(emp_id) as em_count,d.dept_id,d.dept_name
from staff s 
left join Department d
on s.dept_id=d.dept_id 
group by d.dept_id,d.dept_name ;


---minimum salary for each department
select d.dept_id,d.dept_name, min(monthly_salary) as min_sal
from staff s
right join Department d
on s.dept_id=d.dept_id 
group by d.dept_id,d.dept_name;

--emp name with dept name
select emp_name, dept_name
from staff s
left join Department d
on s.dept_id=d.dept_id;

insert into staff(emp_id,emp_name,email,age,monthly_salary) values(121,'orin','abc@123gmail.com',25,24500);

---employees who doesnt have dept
select emp_name from staff s
left join Department d 
on s.dept_id=d.dept_id
where d.dept_id is null;

---department with highest employee count
select top 1 with ties dept_name ,count(emp_id) AS Cou_emp
from Department d
Left Join staff s
on s.dept_id=d.dept_id
group by dept_name
order by count(emp_id) desc;

create table Project(
 pro_id int primary key,
 pro_name varchar(100),
 dept_id int, 
 foreign key (dept_id) 
 references Department(dept_id)
 );
 INSERT INTO Project (pro_id, pro_name, dept_id)
VALUES
(101, 'Student Management System', 1),
(102, 'Library Management', 1),
(103, 'Smart Grid', 2),
(104, 'AI Chatbot', 3),
(105, 'Hospital Management', 23),
(106, 'E-Commerce Website', 30),
(107, 'Inventory System', 30),
(108, 'IoT Home Automation', 563),
(109, 'Digital Marketing', 1232);

select * from Project;

--multiple join 
select emp_name,pro_name
from staff s
inner join Department d
on s.dept_id=d.dept_id
inner join Project p
on d.dept_id=p.dept_id
where dept_name='cse'; 
---use left join to preserve all----

---cross join(every possible ways)
select pro_name,dept_name
from Project 
cross join Department;

