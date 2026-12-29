-- HR Employee Attrition Analysis
-- Run after importing hr_employee_attrition.csv into a table named employees.

-- 1. Overall employee count and attrition
SELECT COUNT(*) AS total_employees,
       SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM employees;

-- 2. Attrition by department
SELECT Department, COUNT(*) AS total_employees,
       SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM employees
GROUP BY Department
ORDER BY attrition_rate_pct DESC;

-- 3. Attrition by overtime
SELECT OverTime, COUNT(*) AS total_employees,
       SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM employees
GROUP BY OverTime;

-- 4. Attrition by job satisfaction
SELECT JobSatisfaction, COUNT(*) AS total_employees,
       SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS employees_left
FROM employees
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;

-- 5. Average income: employees who left vs stayed
SELECT Attrition, ROUND(AVG(MonthlyIncome), 0) AS avg_monthly_income
FROM employees
GROUP BY Attrition;

-- 6. Attrition by tenure group
SELECT CASE
         WHEN YearsAtCompany <= 2 THEN '0-2 years'
         WHEN YearsAtCompany <= 5 THEN '3-5 years'
         ELSE '6+ years'
       END AS tenure_group,
       COUNT(*) AS total_employees,
       SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) AS employees_left,
       ROUND(100.0 * SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM employees
GROUP BY CASE
         WHEN YearsAtCompany <= 2 THEN '0-2 years'
         WHEN YearsAtCompany <= 5 THEN '3-5 years'
         ELSE '6+ years'
       END
ORDER BY attrition_rate_pct DESC;
