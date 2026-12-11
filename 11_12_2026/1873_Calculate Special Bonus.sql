--1873. Calculate Special Bonus
select employee_id,
(CASE WHEN name NOT LIKE 'M%' and MOD(employee_id,2)=1 THEN salary
ELSE 0 End) as bonus from employees
order by employee_id