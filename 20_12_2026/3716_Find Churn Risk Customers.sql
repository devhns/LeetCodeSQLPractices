--3716. Find Churn Risk Customers
with t2 as (select user_id, event_date as max_date, event_type, plan_name, monthly_amount, 
row_number() over(partition by user_id order by event_date desc) as rn from subscription_events)
select t1.user_id,
t2.plan_name as current_plan,
t2.monthly_amount as current_monthly_amount,
max(t1.monthly_amount) as max_historical_amount,
CAST(MAX(t1.event_date) AS DATE) - CAST(MIN(t1.event_date) AS DATE) as days_as_subscriber 
from subscription_events t1, t2
where t1.user_id = t2.user_id 
and t2.rn = 1
and t2.event_type <> 'cancel'
group by t1.user_id, t2.plan_name, t2.monthly_amount
having sum(case when t1.event_type = 'downgrade' then 1 else 0 end)>0
and CAST(MAX(t1.event_date) AS DATE) - CAST(MIN(t1.event_date) AS DATE) >= 60
and t2.monthly_amount<(max(t1.monthly_amount)/2)
order by days_as_subscriber desc, t1.user_id asc
