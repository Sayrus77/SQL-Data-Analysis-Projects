/*
Answer: What are the most optimal skills to learn (aka it's in high demand and a high-paying skill)?
- Identify skills in high demand and associated with high average salaries for Data Engineer roles
- Concentrates on remote positions with specified salaries
- Why? Targets skills that offer job security (high demand) and financial benefits (high salaries),
offering strategic insights for career development in data engineering
*/

WITH skills_demanded AS (
    SELECT skills_dim.skill_id, 
    skills_dim.skills,
    COUNT (skills) as number_of_jobs
    FROM job_postings_fact
    INNER JOIN skills_job_dim
    ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim
    ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE job_title_short = 'Data Engineer'
    AND job_work_from_home = True
    AND salary_year_avg IS NOT NULL
    GROUP BY skills_dim.skill_id
),
    top_paying_skills AS (
    SELECT skills_dim.skill_id, 
    skills_dim.skills,
    ROUND(AVG(salary_year_avg), 0) as average_skill_salary
    FROM job_postings_fact
    INNER JOIN skills_job_dim
    ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim
    ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE job_title_short = 'Data Engineer' AND salary_year_avg IS NOT NULL
    AND job_work_from_home = True
    GROUP BY skills_dim.skill_id
)

SELECT 
skills_demanded.skill_id,
skills_demanded.skills,
number_of_jobs,
average_skill_salary
FROM skills_demanded
INNER JOIN top_paying_skills
ON skills_demanded.skill_id = top_paying_skills.skill_id
ORDER BY average_skill_salary DESC, 
number_of_jobs DESC
LIMIT 20;

