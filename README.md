# 👥 HR Analytics Project — SQL Analysis

## Project Overview
A comprehensive multi-table SQL analysis of the IBM HR Analytics 
Employee Attrition & Performance dataset containing 1,470 employee 
records. This project uses advanced SQL techniques including INNER 
JOINs, LEFT JOINs, subqueries, window functions, and CASE WHEN 
statements to uncover key insights about employee attrition, 
compensation, performance, and tenure across departments.

## Tools Used
- Microsoft SQL Server (SSMS)
- SQL (INNER JOIN, LEFT JOIN, Subqueries, Window Functions,
  CASE WHEN, GROUP BY, CAST, AVG, MAX, MIN, COUNT)
- IBM HR Analytics Dataset (Kaggle)

## Database Structure
Four related tables linked by EmployeeNumber:

| Table | Contents | Rows |
|---|---|---|
| `employees` | Demographics, education, attrition | 1,470 |
| `job_details` | Department, role, travel, overtime | 1,470 |
| `compensation` | Income, salary hike, stock options | 1,470 |
| `performance` | Ratings, satisfaction, tenure | 1,470 |

## Business Questions Answered

| # | Query | Key Finding |
|---|---|---|
| 1 | Employee Full Profile — 2 table JOIN | All 1,470 employees matched across tables |
| 2 | Employee + Job + Compensation — 3 table JOIN | Highest salary: 19,999 in R&D Management |
| 3 | Average Salary by Department | Sales pays highest avg at 6,959/month |
| 4 | Attrition Rate by Department | Sales highest attrition at 20.63% |
| 5 | Average Salary by Job Role | HR Managers earn most — avg 18,088 |
| 6 | Performance Rating by Department | HR leads with 14.29% rating 4 employees |
| 7 | Employees Earning Above Average (Subquery) | Company avg = 6,502 — top earners in R&D |
| 8 | Longest Serving Employees — 4 table JOIN | R&D retains talent longest — up to 18 years |
| 9 | Full Employee Profile — All 4 Tables | Complete 360 view across all dimensions |
| 10 | LEFT JOIN — Missing Records Check | No missing records — data integrity confirmed |

## Key Business Insights

- **Sales has highest attrition at 20.63%** — 1 in 5 sales 
  employees leaves annually. High pressure roles and competitive 
  market demand targeted retention strategies for this department.

- **R&D is the most stable department at 13.84% attrition** — 
  consistent with longest average tenure of up to 18 years. 
  Technical roles show strongest employee loyalty.

- **HR Managers are the highest paid role** at an average of 
  18,088/month despite HR being the smallest department (63 
  employees). Specialized expertise commands premium compensation.

- **Company average salary is 6,502/month** — above average 
  earners are concentrated in R&D, particularly Managers and 
  Research Directors.

- **Performance ratings are predominantly 3 across all departments** 
  with only 13-16% of employees achieving rating 4 — suggesting 
  a standard bell curve performance distribution.

- **LEFT JOIN confirmed data integrity** — every employee record 
  has complete matching data across all four tables with zero 
  orphaned records.

## SQL Concepts Demonstrated

- **INNER JOIN** — matching records across 2, 3 and 4 tables
- **LEFT JOIN** — identifying missing or unmatched records
- **Subquery** — employees earning above company average
- **Window Functions** — OVER/PARTITION BY for department percentages
- **CASE WHEN** — conditional aggregation for attrition analysis
- **CAST** — data type conversion for numeric calculations
- **GROUP BY** — multi-table aggregation and summarization
- **Aggregate Functions** — AVG, MAX, MIN, COUNT, SUM, ROUND

## Project Files
- `HR_Analytics_Queries.sql` — All 10 analysis queries

## Dashboard Preview
![HR Analytics SQL Project](hr_analytics_screenshot.png)

## Part of a Growing Analytics Portfolio

| Project | Tool |
|---|---|
| Amazon Product Analysis | Excel |
| Restaurant Sales Analysis | SQL |
| Amazon Sales Dashboard | Power BI |
| Bank Marketing Analysis | Excel |
| Bank Marketing SQL Analysis | SQL |
| Bank Marketing Dashboard | IBM Cognos |
| **HR Analytics Project** | **SQL ← This project** |

## Created By
**Margaret Wanjiku** | Data Analyst
- 🔗 [LinkedIn](https://www.linkedin.com/in/margaret-wanjiku-2a6b7224a)
- 📧 margaretwanjiku438@gmail.com
- 🗂️ [GitHub Portfolio](https://github.com/margaretwanjiku438-oss)

*Created: July 2026*
