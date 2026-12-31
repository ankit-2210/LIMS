

select * from employees;
select * from departments;
select * from locations;
select * from jobs;
select * from countries;


select max(e.salary) as MaxSalary from employees as e join departments as d on e.department_id=d.department_id
join locations as l on d.location_id=l.location_id join countries as c on l.country_id=c.country_id where c.country_id='US';

select sum(j.min_salary+j.max_salary) as TotalSalary from employees as e join jobs as j on e.job_id=j.job_id group by j.job_title;


select concat(e.first_name, ' ' , e.last_name) as EmpName from employees as e join departments as d on e.department_id=d.department_id
join locations as l on d.location_id=l.location_id where Right(l.street_address, 1)='%r_';

