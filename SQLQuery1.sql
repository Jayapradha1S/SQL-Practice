create TABLE Department (
dept_id int primary key,
dept_name varchar(50) not null unique,
dept_location varchar(50) default 'Chennai'
);
create table Employee(
emp_id int primary key,
emp_name varchar(100) not null,
email varchar(100) unique,
age int check(age >= 18),
salary decimal(10,2) default 25000,
dept_id int,
foreign key (dept_id) 
references Department(dept_id)
);

select * from Department;

alter table Employee
add phone_num varchar(15);

alter table Employee
add date_join date;

alter table Department
alter column dept_name varchar(100);

alter table Employee
alter column emp_name varchar(150);

EXEC sp_rename 'Employee.salary', 'monthly_salary', 'COLUMN';
 

EXEC sp_rename 'Department.dept_location','location','COLUMN';

alter table Employee
drop column phone_num;


--rename table
Exec sp_rename 'Employee','staff';

select * from Department;

insert into Department values (1,'cse','hosur');

---drop the constraint
EXEC sp_help 'staff';
alter table staff
drop constraint DF__Employee__salary__5070F446;

alter table staff
add constraint df_employee_salary
default 25000
for monthly_salary;

select * from staff;

create table air(
id int ,
name varchar(18)
)
insert into air values(1,'jay')

select *from air;
truncate table air;
drop table air;

