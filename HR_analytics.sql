-- ================================================
-- HR ANALYTICS PROJECT — SQL ANALYSIS
-- Analyst: Margaret Wanjiku
-- Date: July 2026
-- Tool: Microsoft SQL Server (SSMS)
-- Dataset: IBM HR Analytics — Kaggle (1,470 employees)
-- Tables: employees, job_details, compensation, performance
-- ================================================
-- Query 1: Employee Full Profile
-- INNER JOIN employees + job_details
SELECT 
    e.EmployeeNumber,
    e.Age,
    e.Gender,
    e.MaritalStatus,
    e.Attrition,
    j.Department,
    j.JobRole,
    j.JobLevel,
    j.BusinessTravel,
    j.OverTime
FROM employees e
INNER JOIN job_details j 
    ON e.EmployeeNumber = j.EmployeeNumber
ORDER BY e.EmployeeNumber;


-- Query 2: Employee + Job + Compensation
SELECT 
    e.EmployeeNumber,
    e.Age,
    e.Gender,
    e.Attrition,
    j.Department,
    j.JobRole,
    j.JobLevel,
    c.MonthlyIncome,
    c.PercentSalaryHike,
    c.StockOptionLevel
FROM employees e
INNER JOIN job_details j 
    ON e.EmployeeNumber = j.EmployeeNumber
INNER JOIN compensation c 
    ON e.EmployeeNumber = c.EmployeeNumber
ORDER BY CAST(c.MonthlyIncome AS INT) DESC;

-- Query 3: Average Salary by Department
SELECT 
    j.Department,
    COUNT(e.EmployeeNumber) AS total_employees,
    AVG(CAST(c.MonthlyIncome AS INT)) AS avg_monthly_income,
    MAX(CAST(c.MonthlyIncome AS INT)) AS max_monthly_income,
    MIN(CAST(c.MonthlyIncome AS INT)) AS min_monthly_income
FROM employees e
INNER JOIN job_details j 
    ON e.EmployeeNumber = j.EmployeeNumber
INNER JOIN compensation c 
    ON e.EmployeeNumber = c.EmployeeNumber
GROUP BY j.Department
ORDER BY avg_monthly_income DESC;

-- Query 4: Attrition Rate by Department
SELECT 
    j.Department,
    COUNT(e.EmployeeNumber) AS total_employees,
    SUM(CASE WHEN e.Attrition = 'yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(SUM(CASE WHEN e.Attrition = 'yes' THEN 1 ELSE 0 END) 
        * 100.0 / COUNT(e.EmployeeNumber), 2) AS attrition_rate_percent
FROM employees e
INNER JOIN job_details j 
    ON e.EmployeeNumber = j.EmployeeNumber
GROUP BY j.Department
ORDER BY attrition_rate_percent DESC;

-- QUERY 5: Average Salary by Job Role
SELECT 
    j.JobRole,
    j.Department,
    COUNT(e.EmployeeNumber) AS total_employees,
    AVG(CAST(c.MonthlyIncome AS INT)) AS avg_monthly_income,
    MAX(CAST(c.MonthlyIncome AS INT)) AS max_monthly_income
FROM employees e
INNER JOIN job_details j 
    ON e.EmployeeNumber = j.EmployeeNumber
INNER JOIN compensation c 
    ON e.EmployeeNumber = c.EmployeeNumber
GROUP BY j.JobRole, j.Department
ORDER BY avg_monthly_income DESC;

-- QUERY 6: Performance Rating by Department
SELECT 
    j.Department,
    p.PerformanceRating,
    COUNT(e.EmployeeNumber) AS total_employees,
    ROUND(COUNT(e.EmployeeNumber) * 100.0 / 
        SUM(COUNT(e.EmployeeNumber)) OVER 
        (PARTITION BY j.Department), 2) AS percentage
FROM employees e
INNER JOIN job_details j 
    ON e.EmployeeNumber = j.EmployeeNumber
INNER JOIN performance p 
    ON e.EmployeeNumber = p.EmployeeNumber
GROUP BY j.Department, p.PerformanceRating
ORDER BY j.Department, p.PerformanceRating DESC;

-- ================================================

-- QUERY 7: Employees Earning Above Company Average (Subquery!)
SELECT 
    e.EmployeeNumber,
    e.Gender,
    e.Age,
    j.Department,
    j.JobRole,
    CAST(c.MonthlyIncome AS INT) AS MonthlyIncome,
    CAST((SELECT AVG(CAST(MonthlyIncome AS INT)) 
          FROM compensation) AS INT) AS company_avg_income
FROM employees e
INNER JOIN job_details j 
    ON e.EmployeeNumber = j.EmployeeNumber
INNER JOIN compensation c 
    ON e.EmployeeNumber = c.EmployeeNumber
WHERE CAST(c.MonthlyIncome AS INT) > 
    (SELECT AVG(CAST(MonthlyIncome AS INT)) 
     FROM compensation)
ORDER BY CAST(c.MonthlyIncome AS INT) DESC;

-- ================================================

-- QUERY 8: Longest Serving Employees by Department
SELECT 
    e.EmployeeNumber,
    e.Gender,
    e.Age,
    j.Department,
    j.JobRole,
    CAST(p.YearsAtCompany AS INT) AS YearsAtCompany,
    CAST(p.YearsInCurrentRole AS INT) AS YearsInCurrentRole,
    CAST(c.MonthlyIncome AS INT) AS MonthlyIncome
FROM employees e
INNER JOIN job_details j 
    ON e.EmployeeNumber = j.EmployeeNumber
INNER JOIN compensation c 
    ON e.EmployeeNumber = c.EmployeeNumber
INNER JOIN performance p 
    ON e.EmployeeNumber = p.EmployeeNumber
ORDER BY CAST(p.YearsAtCompany AS INT) DESC;

-- ================================================

-- BONUS QUERY 9: Full Employee Profile (All 4 Tables!)
SELECT 
    e.EmployeeNumber,
    e.Age,
    e.Gender,
    e.MaritalStatus,
    e.Attrition,
    j.Department,
    j.JobRole,
    j.JobLevel,
    j.BusinessTravel,
    j.OverTime,
    CAST(c.MonthlyIncome AS INT) AS MonthlyIncome,
    CAST(c.PercentSalaryHike AS INT) AS PercentSalaryHike,
    p.PerformanceRating,
    p.JobSatisfaction,
    p.WorkLifeBalance,
    CAST(p.YearsAtCompany AS INT) AS YearsAtCompany,
    CAST(p.YearsSinceLastPromotion AS INT) AS YearsSinceLastPromotion
FROM employees e
INNER JOIN job_details j 
    ON e.EmployeeNumber = j.EmployeeNumber
INNER JOIN compensation c 
    ON e.EmployeeNumber = c.EmployeeNumber
INNER JOIN performance p 
    ON e.EmployeeNumber = p.EmployeeNumber
ORDER BY e.EmployeeNumber;

-- ================================================

-- BONUS QUERY 10: LEFT JOIN — Find Employees Missing Job Details
SELECT 
    e.EmployeeNumber,
    e.Age,
    e.Gender,
    e.Attrition,
    j.Department,
    j.JobRole
FROM employees e
LEFT JOIN job_details j 
    ON e.EmployeeNumber = j.EmployeeNumber
WHERE j.EmployeeNumber IS NULL;