with order_count_cte as(
  select user_id, count(order_id) as order_count
  from trades
  where status = 'Completed'
  group by user_id
)

select u.city, sum(t.order_count) as total_orders
from users  u left join order_count_cte t on u.user_id = t.user_id
group by u.city
order by total_orders desc
limit 3;
