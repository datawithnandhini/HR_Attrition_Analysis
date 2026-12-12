# 📊 HR Attrition Analysis Dashboard

## Overview
This project analyzes employee attrition data to identify the factors influencing employee turnover and workforce retention. The analysis combines **Python, SQL, PostgreSQL/MySQL/SQL Server, and Power BI** to perform data cleaning, exploratory data analysis (EDA), business query analysis, and interactive dashboard reporting.

The goal is to transform raw HR data into actionable insights that help organizations understand attrition patterns and support data-driven decision-making.

---

## Dataset
**Dataset:** HR_Attrition_Cleaned.xls

**Dataset Size**: 1,470 employee records and 35 attributes covering demographics, job information, compensation, performance, satisfaction, tenure, and attrition indicators.

The dataset contains employee-related information including:

- Demographics (Age, Gender, Marital Status)
- Department and Job Role
- Monthly Income
- Job Satisfaction
- Work-Life Balance
- Overtime
- Years at Company
- Performance Rating
- Attrition Status

---

## Tools & Technologies

- **Python**
  - Pandas
  - NumPy
  - Matplotlib
  - Seaborn
- **Jupyter Notebook**
- **SQL**
  - PostgreSQL
  - MySQL
  - SQL Server
- **Power BI**
- **Excel**

---

## Project Workflow

### 1. Data Loading
- Imported HR dataset into Python using Pandas.
- Reviewed dataset structure, columns, and data types.

### 2. Data Cleaning
- Handled missing values.
- Removed duplicate records.
- Corrected inconsistent data formats.
- Created additional fields such as age groups and tenure groups.

### 3. Exploratory Data Analysis (EDA)
Performed analysis to understand:
- Employee demographics
- Attrition trends
- Department-wise employee distribution
- Income and satisfaction patterns
- Overtime impact on attrition
- Tenure and experience analysis

### 4. SQL Analysis
Loaded cleaned data into SQL databases and executed analytical queries.

Sample business questions answered:
- Employee distribution by department and gender
- Highest-paying job roles
- Salary hike vs performance rating analysis
- Department-wise employee tenure
- Top-paid employees by department
- Employee satisfaction analysis
- Income comparison across education fields
- Promotion eligibility insights

### 5. Power BI Dashboard
Built an interactive dashboard to visualize employee attrition metrics and workforce trends.

#### Dashboard Highlights
- Total Employees
- Attrition Rate
- Average Monthly Income
- Average Job Satisfaction
- Attrition by Department
- Attrition by Job Role
- Overtime Impact Analysis
- Attrition by Age Group
- Attrition by Tenure
- Monthly Income by Role

#### Interactive Filters
- Department
- Gender
- Overtime
- Marital Status

---

## Key Insights

- Overall attrition rate is approximately **16.1%**.
- Employees working overtime show significantly higher attrition rates.
- Sales department experiences the highest employee turnover.
- Younger employees and employees with shorter tenure show higher attrition rates.
- Certain job roles experience higher attrition compared to others.
- Job satisfaction and work-life balance have a notable impact on employee retention.

---


## Project Structure
HR-Attrition-Analysis/
│
├── dataset/
│   └── HR_Attrition_Cleaned.xls
│
├── notebooks/
│   └── HR_Data_analytics.ipynb
│
├── sql/
│   └── HR_Attrition_Analytics_SQLQueries.sql
│
├── dashboard/
│   └── HR_Attrition_Dashboard.pbix
│
├── images/
│   └── HR_Attrition_Analysis.png
│
└── README.md


## How to Run
## Python Analysis

1. Clone the repository.
2. Open Jupyter Notebook.
3. Install required libraries:
pip install pandas numpy matplotlib seaborn

1. Open and run: 
- HR_Data_analytics.ipynb
## SQL Analysis

1. Create a database in PostgreSQL, MySQL, or SQL Server.
2. Import the cleaned HR dataset.
3. Execute queries from: 
- HR_Attrition_Analytics_SQLQueries.sql
## Power BI Dashboard

1. Open HR_Attrition_Dashboard.pbix.
2. Refresh the dataset connection.
3. Explore dashboard filters and visualizations.


## Business Value
This project demonstrates end-to-end data analytics skills including:

- Data Cleaning
- Exploratory Data Analysis
- SQL Querying
- Data Modeling
- Dashboard Development
- Business Insight Generation
It showcases how data analytics can help organizations understand employee attrition and improve workforce management strategies.


## Author
**Nandhini Balasubramaniam**

- GitHub: https://github.com/datawithnandhini
- LinkedIn: https://www.linkedin.com/in/nandhini-balu1/

