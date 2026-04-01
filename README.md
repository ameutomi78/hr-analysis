# hr-analysis
MySQL HR ANALYSIS CSAE STUDY - work force structure, compensation analysis and organizational insight


# 📊 HR Database Analysis Project

![MySQL](https://img.shields.io/badge/Database-MySQL-blue)
![Power BI](https://img.shields.io/badge/Visualization-PowerBI-yellow)
![Status](https://img.shields.io/badge/Project-Completed-success)
![License](https://img.shields.io/badge/License-MIT-green)

## 📌 Project Overview

This project focuses on analyzing an HR database for a multinational organization to uncover insights about workforce structure, salary distribution, and organizational performance.

The analysis was performed using **MySQL** for data querying and **Power BI** for visualization. The database, named **`HR ANALYSIS`**, contains structured employee data across multiple regions, departments, and job roles.

---

## 🎯 Objectives

The key objectives of this analysis include:

* Understand workforce distribution across regions and departments
* Analyze salary patterns and identify inequality
* Evaluate managerial structure and reporting lines
* Identify high-cost and low-cost departments
* Support HR decision-making with data-driven insights

---

## 🗂️ Database Schema Overview

The database consists of **7 relational tables**:

| Table Name    | Description                                                                  |
| ------------- | ---------------------------------------------------------------------------- |
| `employees`   | Contains employee details such as name, salary, job, manager, and department |
| `departments` | Defines department structure within the organization                         |
| `jobs`        | Includes job roles and salary ranges (min/max salary)                        |
| `locations`   | Stores location details such as city and state                               |
| `countries`   | Contains country-level information                                           |
| `regions`     | Groups countries into global regions                                         |
| `dependents`  | Stores employee dependent information                                        |

### 📊 Dataset Summary

* 👥 40 Employees
* 🏢 11 Departments
* 🌍 25 Countries
* 🌐 4 Regions

---

## ❓ Analytical Questions Covered

This project answers the following **12 key business questions**:

1. List all employees with their departments and job titles
2. Identify the top 5 highest-paid employees and their departments
3. Calculate average, minimum, and maximum salary per department
4. Determine how many direct reports each manager has
5. Find employees earning below their job’s minimum salary
6. Identify employees hired before 1995
7. Count employees per region
8. Identify employees with dependents and count dependents
9. Rank employees within each department by salary
10. Find departments with average salary exceeding $8,000 (using CTE)
11. Classify employees into Entry, Mid, and Senior levels
12. Identify employees earning above company-wide average salary

---

## 🛠️ SQL Techniques Demonstrated

This project showcases a wide range of SQL skills:

* 🔗 **JOINs** (INNER JOIN across multiple tables)
* 📊 **Aggregations** (`AVG`, `SUM`, `COUNT`, `MIN`, `MAX`)
* 🔍 **Subqueries**
* 🪟 **Window Functions** (`RANK() OVER PARTITION BY`)
* 🧱 **Common Table Expressions (CTEs)**
* ⚖️ **CASE WHEN** for classification
* 🧹 **Data Cleaning Techniques** (TRIM, NULL handling, standardization)

---

## ⚙️ Setup & Installation (MySQL)

Follow these steps to run the project locally:

### 1. Clone or Download the Project

```bash
git clone https://github.com/your-username/hr-database-analysis.git
cd hr-database-analysis
```

### 2. Open MySQL

Launch your MySQL environment (MySQL Workbench or CLI).

### 3. Create the Database

```sql
CREATE DATABASE hr_analysis;
USE hr_analysis;
```

### 4. Import the SQL Script

* Open the provided `.sql` file
* Run the script to create tables and populate data

### 5. Run Analysis Queries

Execute the analytical queries to generate insights.

---

## 📈 Tools Used

* **MySQL** → Data cleaning, transformation, and analysis
* **Power BI** → Dashboard creation and visualization

---

## 🔍 Key Findings

Some important insights from the analysis:

* 💰 Significant salary variation exists across departments
* 🏢 Certain departments have disproportionately higher salary costs
* 🌍 Workforce distribution is uneven across regions
* 👔 Managerial hierarchy reveals gaps in reporting structure
* 📉 Some employees earn below their job’s minimum salary (potential HR issue)
* 📊 A small percentage of employees earn above the company average, indicating salary concentration

---

## 👤 Author

**Ame Utomi**
📎 LinkedIn: (https://linkedin.com/in/ame-utomi)

---

## ⭐ Acknowledgements

This project was created as part of a hands-on HR analytics case study to demonstrate SQL and data analysis skills.

