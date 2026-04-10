WITH calc_employess as 
(SELECT
date_part(year, current_date)::int - date_part(year,birth_date)::int as Age,
date_part(year, current_date)::int - date_part(year,hire_date)::int as lengthofservice,
first_name || ' ' || last_name as full_name,
*
FROM {{source('sources','employees')}}
)
SELECT * FROM calc_employess