select * from employees;
select * from departments;
select * from dependents;
select * from locations;
select * from regions;
select * from countries;
select * from jobs;

select CONCAT(first_name, ' ', last_name) as EmpName from employees as e, departments as d 
where e.department_id=d.department_id and d.location_id=1700;

select CONCAT(first_name, ' ', last_name) as EmpName, salary from employees where salary=(select MAX(salary) from employees
where salary<(select MAX(salary) from employees));


select CONCAT(e.first_name, ' ', e.last_name) as EmpName, department_name, job_title from employees as e INNER JOIN departments 
as d ON e.department_id=d.department_id
INNER JOIN jobs as j ON e.job_id = j.job_id where d.department_id=1 OR d.department_id=2 OR d.department_id=3;


select sub.employee_id as sub_id, CONCAT(sub.first_name, ' ', sub.last_name) as EmpName, sup.employee_id as sup_id, 
CONCAT(sup.first_name, ' ', sup.last_name) as MagName from employees 
as sub join employees as sup on sub.manager_id=sup.employee_id order by sup_id;

select CONCAT(first_name, ' ', last_name) as EmpName from employees where salary>(select max(salary) from employees  where department_id=2);


select employee_id, CONCAT(first_name, ' ', last_name) as EmpName from employees as e where e.salary>=15000;

select department_id, max(salary) as MaxSalary, min(salary) as minSalary from employees as e group by e.department_id;


select d.department_id, CONCAT(first_name, ' ', last_name) as DepName from departments as d, dependents as dep 
where d.department_id=dep.dependent_id;

select department_id, avg(salary) as avgSalary from employees as e group by e.department_id;


select CONCAT(e.first_name, ' ', e.last_name) as EmpName from employees as e JOIN dependents as d 
ON e.employee_id=d.employee_id where e.last_name LIKE 'B%';

select CONCAT(e.first_name, ' ', e.last_name) as EmpName, department_name, l.location_id, city from employees as e 
INNER JOIN departments as d 
ON e.department_id=d.department_id INNER JOIN locations as l ON d.location_id = l.location_id;

select * from employees as e join departments as d on e.department_id=d.department_id
join locations as l on d.location_id=l.location_id join countries as c on l.country_id=c.country_id 
join regions as r on c.region_id=r.region_id where r.region_name='Europe';

select * from employees as e where e.first_name LIKE '_e%';

select avg(salary) from employees where hire_date between '1990-01-01' and '1991-12-31';

select avg(min_salary+max_salary) from jobs as j group by j.job_title;

select count(*) as Total, manager_id from employees as e group by manager_id;


select e.first_name as FIRST_NAME, d.department_name as DEPT_NAME from employees as e join departments as d ON 
e.department_id=d.department_id where e.salary<=5000;

select e.first_name as FIRST_NAME, d.department_name as DEPT_NAME, salary from employees as e join departments as d ON 
e.department_id=d.department_id where d.department_name='IT' and d.department_name='Sales';


select min(salary), j.job_title from employees as e inner join jobs as j on e.job_id=j.job_id
where e.hire_date between '1994-01-01' and '1994-12-31' group by j.job_title;







