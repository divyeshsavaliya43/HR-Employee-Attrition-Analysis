# HR Employee Attrition Analysis

## Project objective
Analyse employee attrition (employees leaving the company) and identify patterns across department, overtime, satisfaction, income and tenure.

## Important dataset note
`hr_employee_attrition.csv` is a **synthetic practice dataset** generated for learning. It is not real company or employee data. Do not present its results as findings about a real organisation.

## Dataset
1,000 sample employee records; 15 columns:
- EmployeeID, Age, Gender, Department, JobRole
- MonthlyIncome, OverTime, YearsAtCompany, YearsInCurrentRole
- JobSatisfaction, WorkLifeBalance, DistanceFromHome
- TrainingTimesLastYear, PromotedLast2Years, Attrition

Ratings for JobSatisfaction and WorkLifeBalance use 1 (low) to 4 (high). Attrition = Yes means the employee left.

## Tools
- Excel: cleaning, pivot tables and quick summaries
- SQL: aggregation and department / overtime / tenure analysis
- Python: exploratory data analysis and charts
- Power BI: interactive dashboard

## Start here
1. Open the CSV in Excel and check blanks, duplicates and data types.
2. Import the CSV into a SQL database table called `employees`; run `analysis_queries.sql`.
3. Put `analysis.py` and the CSV in the same folder. Install dependencies with:
   `pip install pandas matplotlib`
   Then run: `python analysis.py`
4. In Power BI Desktop, select Get Data > Text/CSV and import the CSV.

## Suggested Power BI dashboard
KPI cards:
- Total Employees = COUNTROWS(employees)
- Employees Left = CALCULATE(COUNTROWS(employees), employees[Attrition] = "Yes")
- Attrition Rate = DIVIDE([Employees Left], [Total Employees], 0)

Charts:
- Attrition rate by Department (bar chart)
- Employees left by JobRole (bar chart)
- Attrition by OverTime (stacked column)
- Attrition by JobSatisfaction (column chart)
- MonthlyIncome by Attrition (clustered column)
- YearsAtCompany vs Attrition (column chart using tenure groups)

Slicers: Department, Gender, JobRole, OverTime.

## Suggested project conclusion format
Use the actual numbers from your dashboard. Explain which groups show higher attrition in this sample, then recommend that HR investigate workload, employee feedback, compensation and career progression. Correlation does not prove the cause of attrition.
