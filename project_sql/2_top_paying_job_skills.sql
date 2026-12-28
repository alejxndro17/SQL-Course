With top_paying_jobs AS 
(
SELECT
    job_postings_fact.job_id,
    job_title,
    company_dim.name AS Company_Name,
    job_location,
    salary_year_avg,
    skill_id
FROM
    job_postings_fact
LEFT JOIN company_dim ON
    job_postings_fact.company_id = company_dim.company_id
Left join skills_job_dim ON
    job_postings_fact.job_id = skills_job_dim.job_id
WHERE
    Job_title_short = 'Data Analyst' 
    AND salary_year_avg IS NOT NULL 
    AND Job_location ='Anywhere'
    AND skill_id IS NOT NULL
Order by salary_year_avg DESC
)

SELECT
    skills_dim.skills,
    Count(top_paying_jobs.job_title)
FROM
    top_paying_jobs
Left JOIN skills_dim ON
    top_paying_jobs.skill_id = skills_dim.skill_id
GROUP BY
    skills_dim.skills
Order BY
    Count(top_paying_jobs.job_title) DESC
Limit 20