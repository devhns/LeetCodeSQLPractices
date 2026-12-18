--3673. Find Zombie Sessions
select session_id,
user_id,
(CAST(MAX(event_timestamp) AS DATE) - CAST(MIN(event_timestamp) AS DATE)) * 1440 as session_duration_minutes,
sum(case when event_type = 'scroll' then 1 else 0 end) as scroll_count from app_events
group by session_id, user_id
having (CAST(MAX(event_timestamp) AS DATE) - CAST(MIN(event_timestamp) AS DATE)) * 1440 > 30
and sum(case when event_type = 'scroll' then 1 else 0 end)>=5
and (sum(case when event_type = 'click' then 1 else 0 end)/sum(case when event_type = 'scroll' then 1 else 0 end))*100<20
and sum(case when event_type = 'purchase' then 1 else 0 end)=0
order by scroll_count desc, session_id asc