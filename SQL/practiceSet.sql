select * from dbo.employees;

ALTER TABLE employees
ADD pincode int, salarybracket int;

UPDATE employees SET pincode=700091;
ALTER TABLE employees alter column salarybracket varchar(255);

UPDATE employees
SET salarybracket = CASE  
	when salary<5000 THEN 'LOW'  
	when salary>5000 and salary<15000 THEN 'MEDIUM'
	when salary>5000 THEN 'HIGH'  
	else
	NULL
END  

select * from employees where salary>12000.00 and hire_date between '1995-01-01' and '2000-12-31';

select * from dbo.countries;
select count(country_id) as info from countries group by region_id;

select employee_id from employees where phone_number is null;
update employees set phone_number='9876543210' where phone_number is null;

update employees set phone_number=NULL where phone_number='9876543210';

ALTER TABLE employees ALTER column phone_number DEFAULT '9876543210';
ALTER TABLE employees MODIFY phone_number DEFAULT '9876543210';


CREATE TABLE EmployeeProjects (
    project_id INT IDENTITY(1,1) PRIMARY KEY,
    project_name VARCHAR (30),
    employee_id INT,
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id),
	employee_name VARCHAR(30)
); 
select * from EmployeeProjects;






