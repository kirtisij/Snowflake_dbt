WITH CTE AS (
		select
			TO_TIMESTAMP(STARTED_AT) AS STARTED_AT,
			DATE(TO_TIMESTAMP(STARTED_AT)) AS DATE_STARTED_AT,
            HOUR(TO_TIMESTAMP(STARTED_AT)) AS HOUR_STARTED_AT,
            MONTH(TO_TIMESTAMP(STARTED_AT)) AS MONTH_STARTED_AT,
			YEAR(TO_TIMESTAMP(STARTED_AT)) AS YEAR_STARTED_AT,
			{{DAY_TYPE('STARTED_AT')}} as DAY_TYPE,
			{{STATION_OF_YEAR('STARTED_AT')}} as STATION_OF_YEAR,
            {{past_future('STARTED_AT')}} PAST_FUTURE
		from
		{{ source('demo', 'bike') }}
		
		where STARTED_AT != 'started_at'
		)
		select 
		*
		from CTE