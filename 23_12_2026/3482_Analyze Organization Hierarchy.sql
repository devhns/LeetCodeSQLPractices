--3482. Analyze Organization Hierarchy
-- hiyerarşik yapı: oracle'da recursive yazmaya gerek yok
with org as (
-- çalışanların seviyesi (ceo'dan başlayarak)
select employee_id, employee_name, level as lvl
from employees
start with manager_id is null
connect by prior employee_id = manager_id),
team as (
-- her yöneticinin kendisi dahil tüm alt ekibi
select connect_by_root employee_id as manager_id, employee_id as member_id, salary
from employees connect by prior employee_id = manager_id)
select o.employee_id, o.employee_name, o.lvl as "level", count(t.member_id) - 1 as team_size, 
sum(t.salary) as budget from org o join team t on o.employee_id = t.manager_id
group by o.employee_id, o.employee_name, o.lvl
order by o.lvl, budget desc, o.employee_name