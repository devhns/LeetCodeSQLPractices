--3564. Seasonal Sales Analysis
select season, category, total_quantity, total_revenue
from (
select 
(case when (TO_CHAR(a.sale_date,'MM') in ('12','01','02')) then 'Winter'
when (TO_CHAR(a.sale_date,'MM') in ('03','04','05')) then 'Spring'
when (TO_CHAR(a.sale_date,'MM') in ('06','07','08')) then 'Summer'
when (TO_CHAR(a.sale_date,'MM') in ('09','10','11')) then 'Fall'
end) season,
b.category,
ROW_NUMBER() OVER (PARTITION BY (case when (TO_CHAR(a.sale_date,'MM') in ('12','01','02')) then 'Winter'
when (TO_CHAR(a.sale_date,'MM') in ('03','04','05')) then 'Spring'
when (TO_CHAR(a.sale_date,'MM') in ('06','07','08')) then 'Summer'
when (TO_CHAR(a.sale_date,'MM') in ('09','10','11')) then 'Fall'
end) order by sum(a.quantity) desc, sum(a.quantity*a.price) desc, b.category asc) as rn,
sum(a.quantity) as total_quantity,
sum(a.quantity*a.price) as total_revenue 
from sales a, products b
where a.product_id = b.product_id
group by (case when (TO_CHAR(a.sale_date,'MM') in ('12','01','02')) then 'Winter'
when (TO_CHAR(a.sale_date,'MM') in ('03','04','05')) then 'Spring'
when (TO_CHAR(a.sale_date,'MM') in ('06','07','08')) then 'Summer'
when (TO_CHAR(a.sale_date,'MM') in ('09','10','11')) then 'Fall'
end), b.category
)
where rn = 1
order by season asc;