# 📊 Layoffs Data Analysis (SQL Project)

## 📌 Project Overview
This project focuses on cleaning and analyzing layoffs data using SQL.  
The goal is to transform raw data into meaningful insights.

---

## 🧹 Data Cleaning Process
The following steps were performed:

- Removed duplicate records using ROW_NUMBER()
- Standardized text data (company, industry, country)
- Converted date format into SQL DATE format
- Handled NULL and blank values
- Removed irrelevant rows and columns

---

## 📊 Exploratory Data Analysis (EDA)
Performed analysis to understand trends:

- Company-wise layoffs
- Industry-wise layoffs
- Country-wise layoffs
- Yearly layoffs trends
- Top companies by layoffs
- Rolling totals over time

---

## 📁 Project Structure

```
layoffs-sql-project/
│
├── data/
├── sql/
│ ├── 01_data_cleaning.sql
│ └── 02_eda.sql
├── screenshots/
└── README.md
```


---

## 📸 Screenshots

### 🔹 Raw Data
![Raw Data](screenshots/raw_data.png)

### 🔹 Cleaned Data
![Clean Data](screenshots/clean_data.png)

### 🔹 Top Companies by Layoffs
![Top Companies](screenshots/top_companies.png)

---

## 📈 Key Insights

- Layoffs increased significantly in recent years  
- A few companies contributed a large share of total layoffs  
- Certain industries (e.g., tech and crypto) were more heavily affected  
- Layoffs trends vary across countries and time periods  

---

## 🛠 Tools Used
- MySQL
- SQL (CTE, Window Functions, Aggregations)

---

## 👨‍💻 Author
**Abdul Rafay**

