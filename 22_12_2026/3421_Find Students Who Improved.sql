--3421. Find Students Who Improved
with min_sıra as 
(select * from (select student_id, subject, score, exam_date, row_number() over(partition by student_id, subject order by exam_date asc) as misıra from scores) 
where misıra=1), max_sıra as 
(select * from (select student_id, subject, score, exam_date, row_number() over(partition by student_id, subject order by exam_date desc) as masıra from scores)
where masıra=1)

select a.student_id, a.subject, b.score as first_score, c.score as latest_score  
from scores a, min_sıra b, max_sıra c
where a.student_id = b.student_id and a.student_id = c.student_id
and a.subject= b.subject and a.subject = c.subject
group by a.student_id, a.subject,  b.score, c.score
having count(distinct a.exam_date) >=2
and c.score > b.score
order by a.student_id, a.subject