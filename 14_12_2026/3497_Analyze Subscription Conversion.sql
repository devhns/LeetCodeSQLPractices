--3497. Analyze Subscription Conversion 
select user_id, 
round(avg(case when activity_type = 'free_trial' then activity_duration else null end),2) as trial_avg_duration,
round(avg(case when activity_type = 'paid' then activity_duration else null end),2) as paid_avg_duration from useractivity
group by user_id
having sum(case when activity_type = 'free_trial' then 1 else 0 end)>0 and 
sum(case when activity_type = 'paid' then 1 else 0 end)>0
order by user_id asc
