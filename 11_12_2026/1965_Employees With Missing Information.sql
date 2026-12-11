--1965. Employees With Missing Information
select * from (select  COALESCE(a.employee_id, b.employee_id) as employee_id 
from employees a FULL OUTER JOIN salaries b ON a.employee_id = b.employee_id
where  (a.name is null or b.salary is null))
order by employee_id