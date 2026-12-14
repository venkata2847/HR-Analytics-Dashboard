USE hr_analytics;

-- 1. Display available tables
SHOW TABLES;

-- 2. Check imported employee records
SELECT COUNT(*) AS total_employees
FROM hr_employee_attrition;

-- 3. Display first 10 employee records
SELECT *
FROM hr_employee_attrition
LIMIT 10;

-- 4. Verify table structure
DESCRIBE hr_employee_attrition;

-- 5. Check missing values in EmployeeNumber
SELECT COUNT(*) AS missing_employee_numbers
FROM hr_employee_attrition
WHERE EmployeeNumber IS NULL;

-- 6. Check duplicate employee numbers
SELECT EmployeeNumber, COUNT(*) AS duplicate_count
FROM hr_employee_attrition
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1;

-- 7. Check attrition categories
SELECT Attrition, COUNT(*) AS employee_count
FROM hr_employee_attrition
GROUP BY Attrition;

-- 8. Check department records
SELECT Department, COUNT(*) AS employee_count
FROM hr_employee_attrition
GROUP BY Department;


