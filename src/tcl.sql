begin transaction
update staff
set monthly_salary=monthly_salary+5000
where emp_id=101;
commit

select * from department;

begin transaction
update Department
set location='Bangalore'
where dept_id=23;
rollback;

begin transaction
update Department 
set location='vellore'
where dept_id=1232;

save transaction loca_upd;
update Department
set location='kolar'
where dept_id=563;
update Department
set location='hosur'
where dept_id=999;
rollback;