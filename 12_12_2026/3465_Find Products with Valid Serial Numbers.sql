--3465. Find Products with Valid Serial Numbers
select * from products
where REGEXP_LIKE(description, '(^|\s)SN[0-9]{4}-[0-9]{4}(\s|$)')
--(^|\s) kod cümlenin baþýnda(^) ya da (\s) ortasýndadýr
--kod cümlenin ortasýnda (\s) ya da sonundadýr ($)
order by product_id asc
