select
  date_part('month', submit_date::date) as mth,
  product_id as product,
  round(avg(stars), 2) as avg_stars
from reviews
group by mth, product_id
order by mth, product_id;