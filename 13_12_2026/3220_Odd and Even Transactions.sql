--3220. Odd and Even Transactions
select TO_CHAR(transaction_date,'YYYY-MM-DD') as transaction_date,
SUM(case when mod(amount,2)=1 then amount else 0 end) as odd_sum,
SUM(case when mod(amount,2)=0 then amount else 0 end) as even_sum from transactions
group by TO_CHAR(transaction_date,'YYYY-MM-DD')
order by transaction_date