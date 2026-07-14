CREATE TABLE Emp (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    dept_id INT
);
INSERT INTO Emp VALUES
(101,'Rahul',35000,1),
(102,'Priya',42000,2),
(103,'Arjun',28000,1),
(104,'Kavya',50000,3),
(105,'Kiran',47000,3);

CREATE PROCEDURE showmp
as 
begin 
select emp_id,emp_name,salary from Emp ;
end;

exec showmp;

alter procedure showmp
as 
begin
select emp_id,emp_name,salary from Emp order by salary asc;
end;

drop procedure showmp;
