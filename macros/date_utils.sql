{% macro past_future(X) %}
CASE WHEN TO_TIMESTAMP({{X}}) <= Current_date then 'PAST'
ELSE 'FUTURE' END
    
{% endmacro %}


{% macro STATION_OF_YEAR(X) %}
CASE WHEN MONTH(TO_TIMESTAMP({{X}})) in (12,1,2)
				THEN 'WINTER'
				WHEN MONTH(TO_TIMESTAMP({{X}})) in (3,4,5)
				THEN 'SPRING'
				WHEN MONTH(TO_TIMESTAMP({{X}})) in (6,7,8)
				THEN 'SUMMER'
				ELSE 'AUTUMN' 
				END
    
{% endmacro %}

{%macro DAY_TYPE(x) %}
CASE 
			WHEN DAYNAME(TO_TIMESTAMP({{x}})) in ('Sat','Sun')
			THEN 'WEEKEND'
			ELSE 'BUSINESSDAY'
			END 
         
{% endmacro%}