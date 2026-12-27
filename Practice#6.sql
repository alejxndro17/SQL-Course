
-- It is always recommendable to start with the very basics
Create Table january_jobs AS
    Select *
    From job_postings_fact
    Where Extract(MONTH from job_posted_date) = '1';

    CREATE TABLE february_jobs AS
SELECT *
FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 2;


CREATE TABLE march_jobs AS
SELECT *
FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 3;

SELECT job_posted_date
From march_jobs