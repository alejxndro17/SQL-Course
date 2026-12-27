WITH Quarter_Review AS 
(
    SELECT
        job_title_short,
        job_location,
        job_via,
        job_posted_date::DATE,
        salary_year_avg
    FROM january_jobs
    WHERE salary_year_avg > 70000 AND job_title_short = 'Data Analyst'

    UNION

    SELECT
        job_title_short,
        job_location,
        job_via,
        job_posted_date::DATE,
        salary_year_avg
    FROM february_jobs
    WHERE salary_year_avg > 70000 AND job_title_short = 'Data Analyst'

    UNION

    SELECT
        job_title_short,
        job_location,
        job_via,
        job_posted_date::DATE,
        salary_year_avg
    FROM march_jobs
    WHERE salary_year_avg > 70000 AND job_title_short = 'Data Analyst'
)

SELECT
    job_title_short,
    Round(AVG(salary_year_avg),2) As Average
From Quarter_Review
GROUP BY job_title_short