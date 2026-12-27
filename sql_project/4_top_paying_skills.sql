/*
Question: What are the top skills based on salary? 
- Look at the average salary associated with each skill for Data Engineer positions
- Focus on roles with specified salaries, regardless of location
- Why? It reveals how different skills impact salary of Data Engineers
and it helps to identify the most rewarding skill to acquire or gain.
*/

SELECT skills_dim.skills,
ROUND(AVG(salary_year_avg), 0) as average_skill_salary
FROM job_postings_fact
INNER JOIN skills_job_dim
ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim
ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title_short = 'Data Engineer' AND salary_year_avg IS NOT NULL
GROUP BY skills
ORDER BY average_skill_salary DESC
LIMIT 20;