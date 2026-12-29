# HR Employee Attrition Analysis
# Install: pip install pandas matplotlib seaborn
import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv("hr_employee_attrition.csv")

print("Shape:", df.shape)
print("\nMissing values:\n", df.isnull().sum())
print("\nAttrition counts:\n", df["Attrition"].value_counts())
print("\nOverall attrition rate (%):", round((df["Attrition"].eq("Yes").mean())*100, 2))

# Department-wise attrition rate
dept = (df.assign(Left=df["Attrition"].eq("Yes"))
          .groupby("Department")["Left"].mean().mul(100).sort_values(ascending=False))
print("\nDepartment attrition rate (%):\n", dept.round(2))

# Overtime-wise attrition rate
ot = (df.assign(Left=df["Attrition"].eq("Yes"))
        .groupby("OverTime")["Left"].mean().mul(100))
print("\nOvertime attrition rate (%):\n", ot.round(2))

# Average monthly income by attrition status
print("\nAverage monthly income:\n", df.groupby("Attrition")["MonthlyIncome"].mean().round(0))

# Visual 1: Attrition by department
dept.plot(kind="bar", title="Attrition Rate by Department", ylabel="Attrition rate (%)")
plt.tight_layout()
plt.savefig("attrition_by_department.png", dpi=150)
plt.show()

# Visual 2: Attrition by overtime
ot.plot(kind="bar", title="Attrition Rate by Overtime", ylabel="Attrition rate (%)")
plt.tight_layout()
plt.savefig("attrition_by_overtime.png", dpi=150)
plt.show()
