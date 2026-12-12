drop table if exists hr_attrition;

CREATE TABLE hr_attrition (
    age                        INTEGER,
    attrition                  VARCHAR(5),
    business_travel            VARCHAR(30),
    daily_rate                 INTEGER,
    department                 VARCHAR(50),
    distance_from_home         INTEGER,
    education                  INTEGER,
    education_field            VARCHAR(30),
    employee_number            INTEGER PRIMARY KEY,
    environment_satisfaction   INTEGER,
    gender                     VARCHAR(10),
    hourly_rate                INTEGER,
    job_involvement            INTEGER,
    job_level                  INTEGER,
    job_role                   VARCHAR(50),
    job_satisfaction           INTEGER,
    marital_status             VARCHAR(15),
    monthly_income             INTEGER,
    monthly_rate               INTEGER,
    num_companies_worked       INTEGER,
    over_time                  VARCHAR(5),
    percent_salary_hike        INTEGER,
    performance_rating         INTEGER,
    relationship_satisfaction  INTEGER,
    stock_option_level         INTEGER,
    total_working_years        INTEGER,
    training_times_last_year   INTEGER,
    work_life_balance          INTEGER,
    years_at_company           INTEGER,
    years_in_current_role      INTEGER,
    years_since_last_promotion INTEGER,
    years_with_curr_manager    INTEGER,
    age_group                  VARCHAR(10),
    tenure_group               VARCHAR(10),
    attrition_flag             INTEGER
);

select count(*) from hr_attrition;
select * from hr_attrition limit 10;

--Q1. How many employees are in each department, split by gender?
SELECT department, gender, COUNT(*) AS employees
FROM hr_attrition
GROUP BY department, gender
ORDER BY department, gender;

--Q2. Which job roles pay the most, and what is the pay range for each?
SELECT job_role, COUNT(*) AS employees,
       ROUND(AVG(monthly_income), 0) AS avg_income,
       MIN(monthly_income) AS lowest,
       MAX(monthly_income) AS highest
FROM hr_attrition
GROUP BY job_role
ORDER BY avg_income DESC;

--Q3.Do employees with a better performance rating get a bigger salary hike?
SELECT performance_rating, COUNT(*) AS employees,
       ROUND(AVG(percent_salary_hike), 1) AS avg_salary_hike
FROM hr_attrition
GROUP BY performance_rating
ORDER BY performance_rating;

--Q4. How long have employees been with the company in each department?
SELECT department,
       ROUND(AVG(years_at_company), 1) AS avg_years_at_company,
       ROUND(AVG(total_working_years), 1) AS avg_total_experience
FROM hr_attrition
GROUP BY department
ORDER BY avg_years_at_company DESC;

--Q5. Who are the 3 highest-paid employees in each department? (window function)
SELECT * FROM (
    SELECT department, employee_number, job_role, monthly_income,
           ROW_NUMBER() OVER (PARTITION BY department ORDER BY monthly_income DESC) AS pay_rank
    FROM hr_attrition
) t
WHERE pay_rank <= 3
ORDER BY department, pay_rank;

--Q6. How satisfied are employees in each department?
SELECT department,
       ROUND(AVG(job_satisfaction), 2) AS job_satisfaction,
       ROUND(AVG(environment_satisfaction), 2) AS environment_satisfaction,
       ROUND(AVG(work_life_balance), 2) AS work_life_balance
FROM hr_attrition
GROUP BY department;

--Q7. Which education field earns the most on average?
SELECT education_field, COUNT(*) AS employees,
       ROUND(AVG(monthly_income), 0) AS avg_income
FROM hr_attrition
GROUP BY education_field
ORDER BY avg_income DESC;

--Q8. Which top performers may be overdue for a promotion?
SELECT employee_number, job_role, job_level, performance_rating,
       years_since_last_promotion, monthly_income
FROM hr_attrition
WHERE attrition = 'No'
  AND performance_rating = 4
  AND years_since_last_promotion >= 5
ORDER BY years_since_last_promotion DESC, monthly_income;
SELECT employee_number, job_role, job_level, performance_rating,
       years_since_last_promotion, monthly_income
FROM hr_attrition
WHERE attrition = 'No'
  AND performance_rating = 4
  AND years_since_last_promotion >= 5
ORDER BY years_since_last_promotion DESC, monthly_income;
SELECT education_field, COUNT(*) AS employees,
       ROUND(AVG(monthly_income), 0) AS avg_income
FROM hr_attrition
GROUP BY education_field
ORDER BY avg_income DESC;