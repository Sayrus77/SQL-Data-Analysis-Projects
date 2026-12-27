/*
Question: What skills are required for top paying Data Engineering
jobs?
- Use the top 10 highest-paying Data Engineer jobs from the first
query
- Add the specific skills required for these roles
- Why? It provides a detailed look at which high paying jobs demand
certain skills, assisting job seekers to understand which skills
is better to gain.
*/


WITH top_paying_jobs AS (SELECT j.job_id,
j.job_title,
c.name as company_name,
j.salary_year_avg,
j.job_posted_date
FROM job_postings_fact as j
LEFT JOIN company_dim as c
ON j.company_id = c.company_id
WHERE job_title ILIKE '%data% %engineer%' 
AND salary_year_avg IS NOT NULL
AND job_location = 'Anywhere'
ORDER BY salary_year_avg DESC
LIMIT 10)

SELECT top_paying_jobs.*,
skills_job_dim.skill_id,
skills_dim.skills
FROM top_paying_jobs
INNER JOIN skills_job_dim 
ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim
ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY salary_year_avg DESC;