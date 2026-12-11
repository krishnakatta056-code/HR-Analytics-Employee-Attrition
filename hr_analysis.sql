show databases;
use hr_analytics;
select * from employees;
select COUNT(*) from employees;
select * from employees LIMIT 5;
SELECT COUNT(*) AS Total_Employees from employees;
select EmployeeNumber, Age, Gender, Department, JobRole from Employees;
select * from employees where Attrition = 'Yes';
select Age from employees where Attrition = 'No';
select COUNT(*) AS Employees_Left from employees where Attrition = 'Yes';
select COUNT(*) AS Active_Employee from employees where Attrition = 'No';
select COUNT(CASE when Attrition = 'Yes' THEN 1 END) AS Employee_Left, COUNT(*) AS Total_Employees, ROUND(COUNT(CASE when Attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*), 2) AS Attrition_Rate from employees;
select Department,COUNT(*) AS Total_Employees, SUM(CASE WHEN Attrition ='Yes' THEN 1 ELSE 0 END) AS Employee_Left from employees GROUP BY Department;
select Gender,COUNT(*) AS Total_Employees, Sum(CASE WHEN Attrition ='Yes' THEN 1 ELSE 0 END) AS Employee_Left from employees GROUP BY Gender;
select Gender,COUNT(*) AS Total_Employees, Sum(CASE WHEN Attrition ='No' THEN 1 ELSE 0 END) AS Active_Employee from employees GROUP BY Gender;
select JobRole,COUNT(*) AS Total_Employees, Sum(CASE WHEN Attrition ='Yes' THEN 1 ELSE 0 END) AS Employees_Left from employees GROUP BY JobRole ORDER BY Employees_Left DESC;
select OverTime,COUNT(*) AS Total_Employees, Sum(CASE WHEN Attrition ='Yes' THEN 1 ELSE 0 END) AS Employee_Left from employees GROUP BY OverTime;
select Department,ROUND(AVG(MonthlyIncome), 2) AS Average_Salary from employees GROUP BY Department;
select Attrition,ROUND(AVG(MonthlyIncome), 2) AS Average_Salary from employees GROUP BY Attrition;
select Department,COUNT(*) AS Total_Employees,SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left, ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Attrition_Persentage from employees GROUP BY Department;
USE HR_Analytics;

CREATE OR REPLACE VIEW Employee_Summary AS
SELECT COUNT(*) AS Total_Employees, SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,SUM(CASE WHEN Attrition = 'No' THEN 1 ELSE 0 END) AS Active_Employees,ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)* 100.0 / COUNT(*), 2) AS Attrition_Rate FROM employees;
SELECT * FROM Employee_Summary;
CREATE OR REPLACE VIEW Department_Attrition AS
SELECT Department,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left FROM employees GROUP BY Department;
SELECT * FROM Department_Attrition;
CREATE OR REPLACE VIEW JobRole_Attrition AS
SELECT JobRole,
    COUNT(*) AS Total_Employees,SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left
FROM employees GROUP BY JobRole;
SELECT * FROM JobRole_Attrition;
SHOW FULL TABLES
WHERE Table_type = 'VIEW';
CREATE OR REPLACE VIEW Age_Attrition AS
SELECT Age,
    COUNT(*) AS Total_Employees,SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left
FROM employees GROUP BY Age;
SELECT * FROM Age_Attrition ORDER BY Age;
CREATE OR REPLACE VIEW Department_Attrition AS
SELECT
    Department,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left
FROM employees
GROUP BY Department;
SELECT * FROM Department_Attrition;
SHOW FULL TABLES
WHERE Table_type = 'VIEW';
USE HR_Analytics;
SELECT COUNT(*) AS Total_Employees
FROM employees;
SELECT
    EmployeeNumber,
    COUNT(*) AS Duplicate_Count
FROM employees
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1;
SELECT
    COUNT(*) AS Total_Employees,
    SUM(Age IS NULL) AS Missing_Age,
    SUM(Attrition IS NULL) AS Missing_Attrition,
    SUM(Department IS NULL) AS Missing_Department,
    SUM(MonthlyIncome IS NULL) AS Missing_Income
FROM employees;
SHOW FULL TABLES
WHERE Table_type = 'VIEW';
SELECT * FROM Department_Attrition;
SELECT * FROM Employee_Summary;

SELECT * FROM JobRole_Attrition;

SELECT * FROM Age_Attrition;