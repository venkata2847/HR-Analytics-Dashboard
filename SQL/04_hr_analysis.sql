USE hr_analytics;

-- 1. Total Employees
SELECT COUNT(*) AS total_employees
FROM hr_employee_attrition;


-- 2. Total Active Employees
SELECT COUNT(*) AS active_employees
FROM hr_employee_attrition
WHERE Attrition = 'No';


-- 3. Total Employees Left
SELECT COUNT(*) AS employees_left
FROM hr_employee_attrition
WHERE Attrition = 'Yes';


-- 4. Overall Attrition Rate
SELECT
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS attrition_rate
FROM hr_employee_attrition;


-- 5. Department-wise Employee Count
SELECT
    Department,
    COUNT(*) AS total_employees
FROM hr_employee_attrition
GROUP BY Department
ORDER BY total_employees DESC;


-- 6. Department-wise Attrition
SELECT
    Department,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        AS employees_left
FROM hr_employee_attrition
GROUP BY Department;


-- 7. Gender-wise Employee Distribution
SELECT
    Gender,
    COUNT(*) AS total_employees
FROM hr_employee_attrition
GROUP BY Gender;


-- 8. Gender-wise Attrition
SELECT
    Gender,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        AS employees_left
FROM hr_employee_attrition
GROUP BY Gender;


-- 9. Average Employee Age
SELECT
    ROUND(AVG(Age), 2) AS average_age
FROM hr_employee_attrition;


-- 10. Age Group Distribution
SELECT
    CASE
        WHEN Age < 25 THEN 'Under 25'
        WHEN Age BETWEEN 25 AND 34 THEN '25-34'
        WHEN Age BETWEEN 35 AND 44 THEN '35-44'
        WHEN Age BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55+'
    END AS age_group,
    COUNT(*) AS total_employees
FROM hr_employee_attrition
GROUP BY age_group
ORDER BY MIN(Age);


-- 11. Average Monthly Salary
SELECT
    ROUND(AVG(MonthlyIncome), 2) AS average_monthly_salary
FROM hr_employee_attrition;


-- 12. Department-wise Average Salary
SELECT
    Department,
    ROUND(AVG(MonthlyIncome), 2) AS average_salary
FROM hr_employee_attrition
GROUP BY Department
ORDER BY average_salary DESC;


-- 13. Job Role-wise Employee Count
SELECT
    JobRole,
    COUNT(*) AS total_employees
FROM hr_employee_attrition
GROUP BY JobRole
ORDER BY total_employees DESC;


-- 14. Job Role-wise Attrition
SELECT
    JobRole,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        AS employees_left
FROM hr_employee_attrition
GROUP BY JobRole
ORDER BY employees_left DESC;


-- 15. Overtime Analysis
SELECT
    OverTime,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        AS employees_left
FROM hr_employee_attrition
GROUP BY OverTime;


-- 16. Job Satisfaction Analysis
SELECT
    JobSatisfaction,
    COUNT(*) AS total_employees
FROM hr_employee_attrition
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;


-- 17. Work-Life Balance Analysis
SELECT
    WorkLifeBalance,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        AS employees_left
FROM hr_employee_attrition
GROUP BY WorkLifeBalance
ORDER BY WorkLifeBalance;


-- 18. Years at Company Analysis
SELECT
    CASE
        WHEN YearsAtCompany < 2 THEN '0-1 Years'
        WHEN YearsAtCompany BETWEEN 2 AND 5 THEN '2-5 Years'
        WHEN YearsAtCompany BETWEEN 6 AND 10 THEN '6-10 Years'
        ELSE 'Above 10 Years'
    END AS experience_group,
    COUNT(*) AS total_employees
FROM hr_employee_attrition
GROUP BY experience_group;


-- 19. Business Travel Analysis
SELECT
    BusinessTravel,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        AS employees_left
FROM hr_employee_attrition
GROUP BY BusinessTravel;


-- 20. Education Field Analysis
SELECT
    EducationField,
    COUNT(*) AS total_employees
FROM hr_employee_attrition
GROUP BY EducationField
ORDER BY total_employees DESC;


