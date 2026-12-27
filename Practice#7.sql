WITH table_1 AS 
(
Select 
    skills_to_job.skill_id AS skill_id,
    Count(job_postings.job_location) AS Remote_Jobs
From skills_job_dim AS skills_to_job
Inner JOIN job_postings_fact AS job_postings ON 
job_postings.job_id = skills_to_job.job_id
Where job_postings.job_location = 'Anywhere' AND
    job_postings.job_title_short = 'Data Analyst'
Group by skills_to_job.skill_id
Order by Remote_Jobs DESC
)

Select
    table_1.skill_id,
    skills_dim.Skills AS Skill_Name,
    table_1.Remote_Jobs
From table_1
Inner join skills_dim ON
table_1.skill_id = skills_dim.skill_id
Order BY
    Remote_Jobs DESC
Limit 5