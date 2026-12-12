--3657. Find Loyal Customers
select customer_id from customer_transactions
group by customer_id
having count(customer_id)>=3 and (max(transaction_date)-min(transaction_date))>=30
and (sum(case when transaction_type='refund' then 1 else 0 end)/count(transaction_type))*100<20
order by customer_id asc
