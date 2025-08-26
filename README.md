# 🏦 Bank Loan Analysis Project  

## 📌 Project Overview  
This project focuses on analyzing **bank loan applications** to identify key patterns in income, loan amount, credit history, and demographic factors.  
The analysis was performed using **Python, SQL, and Power BI** to build an end-to-end data pipeline from raw data to interactive dashboards.  

---

## 🎯 Objectives  
- Understand loan distribution across demographics (Gender, Education, Property Area).  
- Analyze the impact of **Applicant Income & Coapplicant Income** on Loan Amount.  
- Segment applicants by **Credit History** and identify risk groups.  
- Build **KPIs and Dashboards** in Power BI for quick business insights.  

---

## 📂 Project Structure  
bank-loan-analysis/

├── data/
│ bank_loan.csv # Raw dataset
│ bank_loan_clean.csv # Cleaned dataset

├── notebooks/
│  bankloan.ipynb # Python (Pandas) data cleaning & EDA

├── sql/
│ SQL file.sql # SQL queries for analysis

├── powerbi/
│ bank loan analysis.pbix # Power BI Dashboard file

├── README.md # Project Documentation


---

## 🛠️ Tools & Technologies  
- **Python (Pandas, Matplotlib, Seaborn)** → Data Cleaning & EDA  
- **SQL (MySQL / SQL Server)** → Aggregation & Analytical Queries  
- **Power BI** → Interactive Dashboard & KPIs  
- **Git & GitHub** → Version Control  

---

## 📊 Data Dictionary (Key Columns)  
- **Gender** → Male / Female  
- **Married** → Applicant marital status  
- **Dependents** → Number of dependents  
- **Education** → Graduate / Not Graduate  
- **Self_Employed** → Employment status  
- **ApplicantIncome** → Monthly income of applicant  
- **CoapplicantIncome** → Monthly income of coapplicant  
- **LoanAmount** → Loan amount (in thousands)  
- **Loan_Amount_Term** → Loan repayment term  
- **Credit_History** → 1 = Good history, 0 = Bad history  
- **Property_Area** → Urban / Semiurban / Rural  

---

## 📈 Key SQL Queries  
Some important insights extracted using SQL:  

```sql
-- Total applicants
SELECT COUNT(*) AS total_applicants FROM bank_loan_clean;

-- Average loan amount
SELECT AVG(LoanAmount) AS avg_loan FROM bank_loan_clean;

-- Applicants by Gender
SELECT Gender, COUNT(*) AS total FROM bank_loan_clean GROUP BY Gender;

-- Loan distribution by Property Area
SELECT Property_Area, COUNT(*) AS total, AVG(LoanAmount) AS avg_loan
FROM bank_loan_clean
GROUP BY Property_Area;

-- Credit history segmentation
SELECT Credit_History, COUNT(*) AS applicants, AVG(LoanAmount) AS avg_loan
FROM bank_loan_clean
GROUP BY Credit_History;
---

📊 Power BI Dashboard

The interactive dashboard includes:

KPIs: Total Applicants, Avg Loan, Total Loan, Avg Applicant Income, Avg Coapplicant Income

Bar Charts: Loan Amount by Education, Property Area, Gender

Pie Chart: Applicant Distribution by Credit History

Scatter Plot: Applicant Income vs Loan Amount

Filters/Slicers: Gender, Education, Property Area, Credit History

📌 Insights

Applicants with Credit History = 1 are more likely to have higher loan amounts.

Graduates tend to take larger loans compared to non-graduates.

Urban applicants have higher average loan amounts than rural applicants.

Applicant Income strongly influences the Loan Amount, while Coapplicant Income has less impact.


