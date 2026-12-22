--3642. Find Books with Polarized Opinions
select a.book_id, a.title, a.author, a.genre, a.pages,
(max(b.session_rating) - min(b.session_rating)) as rating_spread,
round(((sum(case when b.session_rating <=2 then 1 else 0 end) + sum(case when b.session_rating>=4 then 1 else 0 end))/count(session_id)),2) as polarization_score  
from books a, reading_sessions b
where a.book_id = b.book_id
group by a.book_id, a.title, a.author, a.genre, a.pages
having count(session_id) >=5 and
sum(case when b.session_rating >= 4 then 1 else 0 end)>=1
and sum(case when b.session_rating <= 2 then 1 else 0 end)>=1
and ((sum(case when b.session_rating <=2 then 1 else 0 end) + sum(case when b.session_rating>=4 then 1 else 0 end))/count(session_id))*100 >= 60
order by polarization_score desc, a.title desc