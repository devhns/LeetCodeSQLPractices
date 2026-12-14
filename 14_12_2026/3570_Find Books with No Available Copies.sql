--3570. Find Books with No Available Copies
select a.book_id, a.title, a.author, a.genre, a.publication_year,
sum(case when b.return_date is null then 1 else 0 end) current_borrowers  
from library_books a, borrowing_records b
where a.book_id = b.book_id
group by a.book_id, a.title, a.author, a.genre, a.publication_year
having max(a.total_copies) - sum(case when b.return_date is null then 1 else 0 end) = 0
order by current_borrowers desc, a.title asc