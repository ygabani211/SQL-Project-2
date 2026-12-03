<div align="center">

# 📊 DataTransformer SQL Project

### 🚀 Exploring, transforming, and analysing data with MySQL

![MySQL](https://img.shields.io/badge/Database-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-FF6F00?style=for-the-badge&logo=databricks&logoColor=white)
![Project](https://img.shields.io/badge/Project-Data%20Transformation-7B2CBF?style=for-the-badge)

**A practical SQL project covering database relationships, data cleaning, date and string functions, subqueries, joins, window functions, and conditional logic.**

</div>

---

## 🌟 About the Project

Welcome to **DataTransformer**! This project demonstrates how SQL can be used to create and work with a relational database, connect related tables, transform data, and perform useful analysis using **MySQL**.

The project includes **17 SQL query examples** using:

- 🔗 SQL Joins
- 🧠 Subqueries and aggregate functions
- 📅 Date and time functions
- 🔤 String manipulation functions
- 📈 Window functions
- ✅ Conditional logic with `CASE`

Whether you are learning SQL or practising database analysis, this project provides practical examples of commonly used MySQL queries.

## 🧰 Technologies Used

| Technology | Purpose |
|:--|:--|
| 🐬 **MySQL** | Database management system |
| 🛠️ **MySQL Workbench** | Writing and executing SQL queries |
| 📄 **SQL** | Database creation, querying, and data transformation |

---

## 🗂️ Database Schema — `DataTransformer`

The database contains **three main tables**:

| Table | Description | Main Columns |
|:--|:--|:--|
| 👤 `Customers` | Stores customer details | `CustomerID`, `FirstName`, `LastName`, `Email`, `RegistrationDate` |
| 🛒 `Orders` | Stores customer order records | `OrderID`, `CustomerID`, `OrderDate`, `TotalAmount` |
| 💼 `Employees` | Stores employee information and salaries | `EmployeeID`, `FirstName`, `LastName`, `Department`, `HireDate`, `Salary` |

---

## 🔍 Queries & Output Analysis

The following sections explain the **17 queries** included in `PR__2 SQL.sql`. Each query has a corresponding screenshot. Keep the screenshot files in your GitHub repository so the images display correctly.

### 1. 🔗 SQL Joins

Joins combine information from the `Customers` and `Orders` tables using related columns.

<details>
<summary><strong>🔹 INNER JOIN</strong> — Matching records from both tables</summary>

- **What it does:** Returns records that have matching values in both tables.
- **Output:** Displays all 4 orders along with the customer's first and last names.

![INNER JOIN Output](1.png)

</details>

<details>
<summary><strong>🔹 LEFT JOIN</strong> — All customers and matching orders</summary>

- **What it does:** Returns all customers and their matching order records, where available.
- **Output:** Lists all customers (`John`, `Jane`, `Alice`) and their associated orders (`101`, `103`, `102`, `104`).

![LEFT JOIN Output](2.png)

</details>

<details>
<summary><strong>🔹 RIGHT JOIN</strong> — All orders and corresponding customers</summary>

- **What it does:** Returns all orders and matching customer information, where available.
- **Output:** Retrieves all orders (`101` to `104`) and maps them to their respective customers.

![RIGHT JOIN Output](3.png)

</details>

<details>
<summary><strong>🔹 FULL OUTER JOIN (simulated using UNION)</strong> — Combined records</summary>

- **What it does:** Combines the results of a `LEFT JOIN` and a `RIGHT JOIN` using `UNION` to show records from both sides without duplicates.
- **Output:** Displays the combined records from both tables.

![FULL OUTER JOIN Output](4.png)

</details>

### 2. 🧠 Subqueries

Subqueries are used to filter records dynamically with aggregate calculations such as `AVG()`.

<details>
<summary><strong>🔹 Above-Average Order Customers</strong></summary>

- **Logic:** Finds customers who placed orders greater than the average order amount (`$538.06`).
- **Output:** Returns **John Doe** (order: `$1,200.00`) and **Alice Johnson** (order: `$600.00`).

![Above-Average Orders Output](5.png)

</details>

<details>
<summary><strong>🔹 Above-Average Salary Employees</strong></summary>

- **Logic:** Identifies employees earning more than the company average salary (`$60,000.00`).
- **Output:** Returns **Bob Williams** from IT with a salary of `$75,000.00`.

![Above-Average Salary Output](6.png)

</details>

### 3. 📅 Date & Time Functions

These functions extract, calculate, and format date information from the `Orders` table.

<details>
<summary><strong>🔹 Days Since Order — <code>DATEDIFF()</code></strong></summary>

- **Logic:** Calculates the number of days between `OrderDate` and the current date using `CURDATE()`.
- **Output:** Shows `DaysSinceOrder` for orders `101` through `104`.

![Days Since Order Output](7.png)

</details>

<details>
<summary><strong>🔹 Extract Year & Month — <code>YEAR()</code> and <code>MONTH()</code></strong></summary>

- **Logic:** Extracts the year (`2023`) and numeric month (`7` for July, `8` for August) from `OrderDate`.
- **Output:** Displays the `OrderYear` and `OrderMonth` columns.

![Year and Month Output](8.png)

</details>

<details>
<summary><strong>🔹 Custom Date Formatting — <code>DATE_FORMAT()</code></strong></summary>

- **Logic:** Converts dates from `YYYY-MM-DD` into the readable `DD-Mon-YYYY` format (for example, `01-Jul-2023`).
- **Output:** Displays formatted dates in the `FormattedDate` column.

![Formatted Date Output](9.png)

</details>

### 4. 🔤 String Manipulation Functions

These queries demonstrate data cleaning and text formatting using the `Customers` table.

<details>
<summary><strong>🔹 Combine Strings — <code>CONCAT()</code></strong></summary>

- **Logic:** Combines `FirstName` and `LastName`, with a space between them, to create `FullName`.
- **Output:** Displays names such as `John Doe`, `Jane Smith`, and `Alice Johnson`.

![CONCAT FullName Output](10.png)

</details>

<details>
<summary><strong>🔹 Replace Substrings — <code>REPLACE()</code></strong></summary>

- **Logic:** Replaces occurrences of `'John'` with `'Jonathan'` in `FirstName`.
- **Output:** Shows `Jonathan` in the `ReplacedName` column for CustomerID `1`.

![REPLACE Name Output](11.png)

</details>

<details>
<summary><strong>🔹 Change Case — <code>UPPER()</code> and <code>LOWER()</code></strong></summary>

- **Logic:** Converts `FirstName` to uppercase (`UpperFirstName`) and `LastName` to lowercase (`LowerLastName`).
- **Output:** Displays values such as `JOHN doe`, `JANE smith`, and `ALICE johnson`.

![UPPER and LOWER Output](12.png)

</details>

<details>
<summary><strong>🔹 Remove Extra Spaces — <code>TRIM()</code></strong></summary>

- **Logic:** Removes leading and trailing spaces from email addresses (for example, `'  alice@email.com  '`).
- **Output:** Compares the `OriginalEmail` and cleaned `TrimmedEmail` values.

![TRIM Email Output](13.png)

</details>

### 5. 📈 Window Functions & Conditional Logic

These examples demonstrate analytical calculations and rule-based categories.

<details>
<summary><strong>🔹 Running Total — <code>SUM() OVER</code></strong></summary>

- **Logic:** Calculates cumulative order revenue in chronological order by `OrderDate` and `OrderID`.
- **Output:** Shows `RunningTotal` increasing from `150.50` to `2151.25`.

![Running Total Output](14.png)

</details>

<details>
<summary><strong>🔹 Order Ranking — <code>RANK() OVER</code></strong></summary>

- **Logic:** Ranks orders from highest to lowest `TotalAmount` using `ORDER BY TotalAmount DESC`.
- **Output:** Ranks Order `103` (`1200.00`) as **#1** and Order `101` (`150.50`) as **#4**.

![Order Rank Output](15.png)

</details>

<details>
<summary><strong>🔹 Discount Tiers — <code>CASE</code> on Orders</strong></summary>

- **Logic:** Applies `10% off` for orders greater than `$1,000`, `5% off` for orders greater than `$500`, and `No discount` otherwise.
- **Output:** Assigns `10% off` to Order `103` and `5% off` to Order `104`.

![Discount Tiers Output](16.png)

</details>

<details>
<summary><strong>🔹 Salary Categorization — <code>CASE</code> on Employees</strong></summary>

- **Logic:** Classifies salaries as `High` (`>= $70,000`), `Medium` (`>= $50,000`), or `Low`.
- **Output:** Categorizes Mark and Susan as `Medium`, and Bob as `High`.

![Salary Category Output](17.png)

</details>

---

## ⚙️ How to Run This Project

Follow these steps to execute the project in **MySQL Workbench**:

1. 🖥️ Open **MySQL Workbench** and connect to your MySQL server.
2. 📂 Open the `PR__2 SQL.sql` file in the SQL Editor.
3. ▶️ Execute the SQL script. You can use the lightning-bolt **Execute** button in Workbench.
4. 🔄 Refresh the **Schemas** panel to view the database and tables created by the script.
5. 📸 To view the screenshots on GitHub, keep `1.png` through `17.png` in the same folder as this `README.md` file, and make sure the image names match exactly.

> 💡 **Tip:** Run the SQL script from top to bottom so database and table creation happen before later queries are executed.

## 📁 Project Files

Make sure your repository contains the SQL script, this README, and all 17 output screenshots:

```text
DataTransformer-SQL-Project/
│
├── README.md
├── PR__2 SQL.sql
├── 1.png
├── 2.png
├── 3.png
├── ...
└── 17.png
```

---

## 🎯 Key Learning Outcomes

By completing this project, you can practise:

- Understanding relationships between database tables.
- Retrieving related data using different types of joins.
- Filtering data with subqueries and aggregate functions.
- Working with date and string functions for data transformation.
- Performing cumulative calculations and ranking with window functions.
- Categorising records using conditional `CASE` expressions.

---

## 👨‍💻 Author

<div align="center">

### **Yug Gabani**

💻 SQL & MySQL Project | 📊 Data Analysis Learner

*Thanks for visiting this project! Happy Learning and Keep Practising SQL. 🚀*

</div>

---

<div align="center">

⭐ **If you found this project useful, consider giving the repository a star!** ⭐

**Made with ❤️ by Yug Gabani**

</div>
