CREATE TABLE Employee (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50),
    Department VARCHAR(20),
    Salary INT,
    Experience INT
);

INSERT INTO Employee VALUES
(101,'Alice','HR',50000,2),
(102,'Bob','HR',65000,5),
(103,'Charlie','HR',65000,4),
(104,'David','IT',80000,7),
(105,'Eva','IT',75000,5),
(106,'Frank','IT',75000,3),
(107,'Grace','Sales',55000,2),
(108,'Henry','Sales',70000,6),
(109,'Ivy','Sales',70000,4),
(110,'Jack','IT',90000,10);

select Name,
row_number() over(order by Salary desc) as row_k
from Employee;

select Name,
rank() over(order by Salary desc) as rank_k
from Employee;

select Name,
dense_rank() over(order by Salary desc) as rank_k
from Employee;

select name,
row_number()over(order by Experience desc) as row_n
from Employee;

select name,Department,
row_number()over(partition by Department
order by Salary DESC) as row
from Employee;

with cte as(
select Name,Department,salary,
row_number()over(partition by Department order by Salary desc)as row_l
from Employee)
select Name,Department,Salary from cte where row_l=1;

with cte as(
select Name,Department,Salary,
row_number()over(partition by Department order by Salary desc)as rw
from Employee)
select Name,Department,Salary from cte where rw<3;

--Delete duplicate salary rows while keeping only the highest experience employee for each salary.
with cte as (
select name,Salary,
row_number()over(partition by salary order by experience desc) as row1
from Employee)
select Name,Salary,row1 from cte where row1=1;
--instead of select print del


--find the employee immediately below the highest salary in every department.
with cte as (
select name,Department,Salary,
row_number()over(partition by Department order by Salary desc) as rw_1
from Employee)
select name,Department,rw_1,Salary from cte where rw_1=2;

with cte as(select name,Salary,Department,
dense_rank()over(partition by Department order by salary asc) as row2
from Employee)
select name,Salary,Department from cte where row2=1;


