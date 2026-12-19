--3521. Find Product Recommendation Pairs
with t1 as (select a.user_id, a.product_id product1_id, b.product_id product2_id
from productpurchases a, productpurchases b
where a.user_id = b.user_id and a.product_id < b.product_id)

select t1.product1_id, t1.product2_id, p1.category product1_category,
p2.category product2_category, count(t1.user_id) customer_count
from t1, productinfo p1, productinfo p2
where t1.product1_id = p1.product_id and t1.product2_id = p2.product_id
group by t1.product1_id, t1.product2_id, p1.category, p2.category
having count(t1.user_id)>=3
order by customer_count desc, t1.product1_id, t1.product2_id