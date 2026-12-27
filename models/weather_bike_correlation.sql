select b.*, w.* from
{{ ref('trip_fact') }} b
left join 
{{ ref('daily_weather') }} w
on b.TRIP_DATE = w.daily_weather
order by TRIP_DATE desc
