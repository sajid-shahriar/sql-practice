-- solution 1

with like_count as (
    select page_id, count(user_id) as likes
    from page_likes
    group by page_id
)
select p.page_id
from pages p
left join like_count l
on p.page_id = l.page_id
where likes is null
order by p.page_id asc;

--solution 2

--using except operator
--we can use the EXCEPT operator. This operator allows us to subtract the rows from one result set that exist in another result set.

select page_id
from pages
except
select distinct(page_id)
from page_likes
order by page_id;

--solution 3
--using left join

select p.page_id
from pages p
left join page_likes pl
on p.page_id = pl.page_id
where pl.user_id is null
order by p.page_id;

--solution 4
--using not in clause
select p.page_id
from pages p
where p.page_id not in (
    select distinct(l.page_id)
    from page_likes l
)
order by p.page_id;