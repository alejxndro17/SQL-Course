SELECT
    job_title,
    company_dim.name AS Company_Name,
    job_location,
    salary_year_avg
FROM
    job_postings_fact
LEFT JOIN company_dim ON
    job_postings_fact.company_id = company_dim.company_id
WHERE
    Job_title_short = 'Data Analyst' AND salary_year_avg IS NOT NULL AND Job_location ='Anywhere'
Order by salary_year_avg DESC
Limit 10