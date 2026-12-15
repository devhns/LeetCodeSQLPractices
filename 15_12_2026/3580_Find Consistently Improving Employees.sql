--3580. Find Consistently Improving Employees
select employee_id,name,(day_0-day_2) as improvement_score 
from (select  a.employee_id,
a.name, 
lag(b.rating,0) OVER(PARTITION BY a.employee_id order by b.review_date) as day_0,
lag(b.rating,1) OVER(PARTITION BY a.employee_id order by b.review_date) as day_1,
lag(b.rating,2) OVER(PARTITION BY a.employee_id order by b.review_date) as day_2,
row_number() OVER (PARTITION BY a.employee_id ORDER BY b.review_date DESC) as rn
from employees a, performance_reviews b
where a.employee_id = b.employee_id)
where (day_0>day_1 and day_1>day_2) and day_0 is not null and day_1 is not null and day_2 is not null and rn=1
order by improvement_score desc, name asc