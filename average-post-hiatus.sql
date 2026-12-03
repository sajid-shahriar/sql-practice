with post_date as(
  select user_id, min(post_date) as first_post, max(post_date) as last_post
  from posts
  group by user_id
  having count(post_id) >= 2
)
select
  p.user_id,
  extract(day from(p.last_post - p.first_post)) :: int as in_between
  from post_date p
  where date_part('year', p.last_post::date) = 2021;
    