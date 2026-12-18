--3705. Find Golden Hour Customers
select customer_id,
count(order_id) as total_orders,
round((sum(case when (TO_CHAR(order_timestamp, 'HH24:MI:SS') between '11:00:00' and '14:00:00') or (TO_CHAR(order_timestamp, 'HH24:MI:SS') between '18:00:00' and '21:00:00') then 1 else 0 end)/count(order_id))*100) as peak_hour_percentage, round(avg(order_rating),2) as average_rating from restaurant_orders
group by customer_id
having count(order_id)>=3 
and round((sum(case when (TO_CHAR(order_timestamp, 'HH24:MI:SS') between '11:00:00' and '14:00:00') or (TO_CHAR(order_timestamp, 'HH24:MI:SS') between '18:00:00' and '21:00:00') then 1 else 0 end)/count(order_id))*100)>=60 
and round(avg(order_rating),2)>=4
and (sum(case when order_rating is not null then 1 else 0 end)/count(order_id))*100>=50
order by average_rating desc, customer_id desc