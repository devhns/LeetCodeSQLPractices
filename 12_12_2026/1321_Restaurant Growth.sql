--1321. Restaurant Growth
select to_char(visited_on, 'YYYY-MM-DD') as visited_on, amount, average_amount
from (
    select visited_on, 
    SUM(SUM(amount)) over (order by visited_on rows between 6 preceding and CURRENT row) as amount,
    ROUND(AVG(SUM(amount)) over (order by visited_on rows between 6 preceding and CURRENT row),2) as average_amount
    from customer
    group by visited_on
    having count(customer_id)>0
)
where visited_on >= (select min(visited_on) from customer) + 6
Order by visited_on asc
