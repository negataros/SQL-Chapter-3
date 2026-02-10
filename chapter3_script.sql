-- Question 1:  Population Categorization:

-- Using the population table, write a query that selects the county, 2017 population, and uses a case statement to characterize the 2017 population (call this pop_category) according to the following business rule:
-- high population greater than or equal to 500,000.
-- medium population between 100,000 to 500,000.
-- low population less than or equal to 100,000.
select
		county, 
		year,
		case
			when population >= 500000 then 'high population'
			when population >= 100000 and population <= 500000 then 'medium population'
			when population <= 100000 then 'low population'
		end as pop_category
from population
where year = 2017



-- Question 2:  Startup Classification:

-- Write a query that selects the company, landed date, number of new jobs, and a case statement to classify observations (rows) in the table where the project type is New Startup according to the following business rule:
-- small startup for fewer than 50 jobs.
-- midsize startup for 50 to 100 jobs.
-- large startup for more than 100 jobs.
select
	company,
	landed,
	new_jobs,
		case
			when new_jobs < 50 then 'small startup'
			when new_jobs >= 50 and new_jobs <=100 then 'midsize startup'
			when new_jobs > 100 then 'large startup'
		end as new_startup
from ecd;


-- Question 3:  Total Population Comparison:

-- Write a query using the population table to find the total population for 2010 and 2017, labeled as Total_Pop_2010 and Total_Pop_2017.
SELECT
    SUM(CASE WHEN year = 2010 THEN population END) AS Total_Pop_2010,
    SUM(CASE WHEN year = 2017 THEN population END) AS Total_Pop_2017
FROM population;


