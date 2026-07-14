CREATE TABLE Dep (
    DID INT PRIMARY KEY,
    Depart VARCHAR(50) NOT NULL
);
CREATE TABLE Empl (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    DID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DID) REFERENCES Dep(DID)
);
INSERT INTO Dep (DID, Depart)
VALUES
(10, 'IT'),
(20, 'HR'),
(30, 'Sales'),
(40, 'Marketing');

INSERT INTO Empl (EmpID, Name, DID, Salary)
VALUES
(1, 'John', 10, 50000),
(2, 'Alice', 10, 70000),
(3, 'Bob', 20, 40000),
(4, 'David', 20, 60000),
(5, 'Eva', 30, 80000);

--emp great than avg salary
select Name,Salary 
from Empl 
where Salary > (select avg(Salary) from Empl);

select name 
from Empl 
where Salary in (select max(salary) from Empl);

--Show employees earning less than the minimum salary in department 30.
select name 
from Empl 
where Salary < (select min(Salary) from Empl where DID=30);

--max salary emp
select Name 
from Empl 
where Salary=(select max(Salary) from Empl);

SELECT DB_NAME();
USE jayapradha_sql;
GO

--employees in IT---
select Name 
from Empl 
where DID in (select DID from Dep where Depart='IT'); 

--employees not in hr---
SELECT Name 
from Empl 
where DID NOT IN (select DID from Dep where Depart='HR');

--dept names with no employees---
select Depart from Dep where DID not IN (select DID from Empl);

--correlated Subqueries---
--employees with higher salary for each department--
select Name from Empl e WHERE salary =(select max(Salary) from Empl where DID=e.DID);

select Name,(select avg(salary) from Empl where DID=e.DID) AS AVERAGE from Empl e where Salary >(select avg(salary) from Empl where DID=e.DID);

SELECT Depart
FROM Dep d
WHERE EXISTS
(
    SELECT *
    FROM Empl e
    WHERE e.DID = d.DID
);
--Show employees earning more than all employees in department 20.
SELECT Name from Empl where salary> all(select Salary from Empl where DID=20);


SELECT Name from Empl where salary> any(select Salary from Empl where DID=20);

SELECT DID from Empl group by DID having avg(Salary) >(select avg(Salary) from Empl); 