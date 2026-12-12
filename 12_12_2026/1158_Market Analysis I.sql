--1158. Market Analysis I
select c.user_id as buyer_id, TO_CHAR(c.join_date,'YYYY-MM-DD') as join_date , 
sum(case when  a.order_date between '2019-01-01' and '2019-12-31' then 1 else 0 end) as orders_in_2019 
from orders a,  users c 
where c.user_id = a.buyer_id (+) 
group by c.user_id, c.join_date