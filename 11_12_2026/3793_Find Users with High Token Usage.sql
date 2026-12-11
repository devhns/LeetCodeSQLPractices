--3793. Find Users with High Token Usage
select user_id, count(prompt) as prompt_count,
round(avg(tokens),2) as avg_tokens
from (select user_id, prompt, tokens,
    avg(tokens) over (partition by user_id) as avg_t
    from prompts)
group by user_id
having count(*) >= 3 and count(case when tokens>round(avg_t,2) then 1 end)>=1
order by round(avg(tokens),2) desc, user_id asc