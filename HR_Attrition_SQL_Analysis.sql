CREATE TABLE employees (
    EmployeeID VARCHAR(20) PRIMARY KEY,
    Age INT,
    Gender VARCHAR(20),
    Department VARCHAR(50),
    JobRole VARCHAR(100),
    MonthlyIncome INT,
    OverTime VARCHAR(5),
    YearsAtCompany INT,
    YearsInCurrentRole INT,
    JobSatisfaction INT,
    WorkLifeBalance INT,
    DistanceFromHome INT,
    TrainingTimesLastYear INT,
    PromotedLast2Years VARCHAR(5),
    Attrition VARCHAR(5)
);
select * from employees ;


##total row 
SELECT COUNT(*) AS total_employees
FROM employees;


##job leave
SELECT COUNT(*) AS Employees_Left
FROM employees
WHERE Attrition = 'Yes';


##on job
SELECT COUNT(*) AS Employees_Stayed
FROM employees
WHERE Attrition = 'No';


##avg month income
SELECT ROUND(AVG(MonthlyIncome), 2)
AS Average_Salary
FROM employees;


##min & max salary 
SELECT
    MAX(MonthlyIncome) AS Maximum_Salary,
    MIN(MonthlyIncome) AS Minimum_Salary
FROM employees;


##total employee for department wize
SELECT Department,
       COUNT(*) AS Total_Employees
FROM employees
GROUP BY Department
ORDER BY Total_Employees DESC;


##employee left by department 
SELECT Department,
       COUNT(*) AS Employees_Left
FROM employees
WHERE Attrition = 'Yes'
GROUP BY Department
ORDER BY Employees_Left DESC;


##employee left by gender 
SELECT Gender,
       COUNT(*) AS Employees_Left
FROM employees
WHERE Attrition = 'Yes'
GROUP BY Gender
ORDER BY Employees_Left DESC;


##employee left by overtime
SELECT OverTime,
       COUNT(*) AS Employees_Left
FROM employees
WHERE Attrition = 'Yes'
GROUP BY OverTime;


##employee left by jobsatisfaction 
SELECT JobSatisfaction,
       COUNT(*) AS Employees_Left
FROM employees
WHERE Attrition = 'Yes'
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;


##
SELECT Department,
       COUNT(*) AS Total_Employees,

       SUM(CASE
           WHEN Attrition = 'Yes' THEN 1
           ELSE 0
       END) AS Employees_Left,

       ROUND(
           SUM(CASE
               WHEN Attrition = 'Yes' THEN 1
               ELSE 0
           END) * 100.0 / COUNT(*), 2
       ) AS Attrition_Rate

FROM employees
GROUP BY Department
ORDER BY Attrition_Rate DESC;


##
SELECT Attrition,
       ROUND(AVG(MonthlyIncome), 2)
       AS Average_Salary
FROM employees
GROUP BY Attrition;