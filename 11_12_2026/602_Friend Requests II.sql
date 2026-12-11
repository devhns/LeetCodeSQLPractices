--602. Friend Requests II: Who Has the Most Friends
with t1 as (select requester_id as id from requestaccepted
UNION ALL
select accepter_id as id from requestaccepted) 

select * from (select id, count(id) as num from t1
group by id
order by count(id) desc)
where rownum=1