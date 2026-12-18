# Telco Customer Churn Analysis

**Task 1: Foundational Setup & Exploratory Data Analysis (EDA)**
ApexPlanet Data Analytics Internship (11 Dec 2026 – 24 Jan 2027)

## Project Overview
This project studies customer churn (customers leaving the company) in a telecom company. I cleaned the data and used exploratory data analysis (EDA) with charts to find patterns about which customers leave.

## Dataset
- **Name:** IBM Telco Customer Churn dataset
- **Original file:** `Telco_customer_churn.xlsx`
- **Size:** 7,043 rows × 33 columns
- **Source:** IBM sample dataset for telecom customer churn

## Python Libraries Used
- pandas
- numpy
- matplotlib
- seaborn

## Data Cleaning Steps
1. Loaded the Excel file using pandas.
2. Checked dataset information and missing values.
3. Removed duplicate rows.
4. Converted `Total Charges` to a numeric column.
5. Replaced missing `Churn Reason` values with `Not Applicable`.
6. Replaced the remaining missing `Total Charges` values with 0.
7. Saved the cleaned data as `Telco_Customer_Churn_Cleaned.csv`.

## EDA Charts

### 1. Customer Churn Distribution
![Churn Distribution](reports/1_churn_distribution.png)

### 2. Monthly Charges Distribution
![Monthly Charges](reports/2_monthly_charges.png)

### 3. Customer Contract Distribution
![Contract Distribution](reports/3_contract_distribution.png)

### 4. Correlation Heatmap
![Correlation Heatmap](reports/4_correlation_heatmap.png)

## Key Findings
1. **Overall churn rate is 26.54%.** Contract type matters a lot: month-to-month customers churn at 42.71%, one-year customers at 11.27%, and two-year customers at only 2.83%.
2. **Customers who left pay more.** Average monthly charges are 74.44 for churned customers and 61.27 for customers who stayed.
3. **Customers who left had a much shorter stay.** Average tenure is about 17.98 months for churned customers and 37.57 months for customers who stayed.

The most common churn reasons were "Attitude of support person" (192 customers) and "Competitor offered higher download speeds" (189 customers).

## Repository Structure
- `data/raw/` : original Excel dataset
- `data/processed/` : cleaned CSV dataset
- `notebooks/` : Task1_Data_Analysis.ipynb
- `scripts/` : for later tasks
- `reports/` : chart images
- `dashboards/` : for later tasks

## Author
Sanjay (GitHub: sanjayhss2007-tech)
