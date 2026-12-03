--solution 1

SELECT
    count(*) filter (where device_type = 'laptop') as laptop_views,
    count(*) filter (where device_type in ('phone', 'tablet')) as mobile_views
from viewership;

--solution 2

select 
    sum(case when device_type = 'laptop' then 1 else 0 end) as laptop_views,
    sum(case when device_type in ('phone', 'tablet') then 1 else 0 end) as mobile_views
from viewership;