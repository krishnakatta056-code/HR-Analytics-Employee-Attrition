# HR Analytics & Employee Attrition Analysis

## Project Overview

This project focuses on analyzing employee data to understand employee attrition patterns and workforce trends.

The main objective is to identify how employee attrition varies across departments, gender, age, job roles, overtime, job satisfaction and monthly income.

I used Microsoft Excel, MySQL and Power BI to clean, analyze and visualize the employee data.

## Project Objectives

- Analyze employee attrition and workforce information.
- Identify the total number of employees and employees who left.
- Calculate the overall employee attrition rate.
- Analyze attrition by department, gender, age and job role.
- Understand the relationship between overtime and employee attrition.
- Compare average monthly salaries of employees who stayed and left.
- Build an interactive HR Analytics dashboard.

## Dataset Description

**Dataset:** IBM HR Analytics Employee Attrition & Performance

- Total records: 1,470 employees
- Dataset type: Employee HR data
- Target field: Attrition

Important columns used:

- Age
- Attrition
- Gender
- Department
- JobRole
- MonthlyIncome
- OverTime
- JobSatisfaction
- YearsAtCompany
- BusinessTravel

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning, PivotTables and initial analysis |
| MySQL | Data storage, SQL queries, grouping and aggregation |
| Power BI | Data visualization and interactive dashboard |

## Project Workflow

### 1. Data Cleaning Using Excel

- Imported and inspected the employee dataset.
- Checked rows, columns and column names.
- Checked missing values and duplicate EmployeeNumber records.
- Removed unnecessary constant columns:
  - EmployeeCount
  - Over18
  - StandardHours
- Checked and corrected data types.
- Created summary calculations.
- Created PivotTables for department, gender, age, job role and overtime analysis.
- Created charts and an initial Excel dashboard.
- Exported the cleaned employee data into CSV format.

### 2. Data Analysis Using MySQL

Created a database named `HR_Analytics` and imported the cleaned CSV file into the `employees` table.

SQL operations performed:

- SELECT
- WHERE
- COUNT
- SUM
- GROUP BY
- ORDER BY
- CASE WHEN
- AVG
- ROUND
- CREATE VIEW

Analysis performed:

- Total employees
- Active employees
- Employees who left
- Overall attrition rate
- Department-wise attrition
- Gender-wise attrition
- Age-wise attrition
- Job role-wise attrition
- Overtime-wise attrition
- Average salary analysis
- Job satisfaction analysis
- Business travel analysis

Created SQL views to organize summary and department-wise analysis.

### 3. Data Visualization Using Power BI

Connected MySQL to Power BI and imported the employee dataset.

Created DAX measures:

- Total Employees
- Employees Left
- Active Employees
- Attrition Rate
- Average Salary

Created an interactive dashboard containing:

- KPI Cards
- Department-wise Employee Attrition
- Gender-wise Employee Attrition
- Job Role-wise Employee Attrition
- Age-wise Employee Attrition
- Overtime-wise Employee Attrition
- Average Salary by Attrition
- Job Satisfaction-wise Attrition
- OverTime Slicer

### 4. Key Performance Indicators (KPIs)

| KPI | Result |
|---|---:|
| Total Employees | 1,470 |
| Employees Left | 237 |
| Active Employees | 1,233 |
| Attrition Rate | 16.12% |

### 5. Key Business Insights

1. The organization has 1,470 employees.
2. A total of 237 employees left the organization.
3. The overall attrition rate is 16.12%.
4. Research & Development has the highest employee attrition count (133), followed by Sales (92) and Human Resources (12).
5. Male employee attrition count (150) is higher than female employee attrition count (87).
6. Employees who left have a lower average monthly income than employees who stayed.
7. Employees working overtime have a higher attrition count than employees not working overtime.

These findings describe patterns in the dataset and do not establish the causes of employee attrition.

### 6. Conclusion

This project helped me understand employee attrition patterns using Excel, MySQL and Power BI.

I performed data cleaning, SQL-based analysis, KPI calculations and interactive dashboard development.

The analysis provides useful workforce insights that can help HR teams investigate employee attrition and support data-driven decision-making.

## Project Files

```text
HR-Analytics-Employee-Attrition/
│
├── README.md
│
├── Dataset/
│   ├── HR_Data.csv
│   └── HR_Analytics_Cleaned.xlsx
│
├── SQL/
│   └── hr_analysis.sql
│
├── PowerBI/
│   └── HR_Analytics_Dashboard.pbix
│
└── Images/
    └── HR_Dashboard.png
```

## Skills Demonstrated

- Data Cleaning
- Data Analysis
- Excel PivotTables
- SQL Queries
- Data Aggregation
- DAX Measures
- KPI Development
- Power BI Dashboard Design
- Business Insights

## Author

**Data Analytics Project**

Tools: Microsoft Excel | MySQL | Power BI
