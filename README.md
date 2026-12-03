# 📊 DataTransformer SQL Project

Welcome to the **DataTransformer** SQL project! 🚀 This repository contains SQL scripts demonstrating database creation, table relationships, data insertion, and various data transformation techniques using **MySQL**. It covers Joins, Subqueries, Date Manipulation, String Functions, Window Functions, and Conditional Logic (`CASE` statements).

---

## 🗂️ Database Schema (`DataTransformer`)

The database consists of three main tables:

1. **👤 `Customers`**: Stores customer details (`CustomerID`, `FirstName`, `LastName`, `Email`, `RegistrationDate`).
2. **🛒 `Orders`**: Stores order records linked to customers (`OrderID`, `CustomerID`, `OrderDate`, `TotalAmount`).
3. **💼 `Employees`**: Stores employee information and salaries (`EmployeeID`, `FirstName`, `LastName`, `Department`, `HireDate`, `Salary`).

---

## 🔍 Queries & Output Analysis

Below is a complete breakdown of all 17 queries executed in `PR__2 SQL.sql` along with their corresponding output screenshots:

### 🔗 1. SQL Joins
Combining data from the `Customers` and `Orders` tables using different join strategies:

* **INNER JOIN** (Matches records present in both tables)
  * **Output (`1.png`):** Displays all 4 orders along with the customer's first and last names.
  * ![INNER JOIN Output](1.png)

* **LEFT JOIN** (All customers and their matching orders)
  * **Output (`2.png`):** Lists all customers (`John`, `Jane`, `Alice`) and their associated orders (`101`, `103`, `102`, `104`).
  * ![LEFT JOIN Output](2.png)

* **RIGHT JOIN** (All orders and their corresponding customers)
  * **Output (`3.png`):** Retrieves all orders (`101` to `104`) and maps them to their respective customers.
  * ![RIGHT JOIN Output](3.png)

* **FULL OUTER JOIN (Simulated via `UNION`)**
  * **Output (`4.png`):** Combines `LEFT JOIN` and `RIGHT JOIN` to show all records from both tables without duplicates.
  * ![FULL OUTER JOIN Output](4.png)

---

### 🧠 2. Subqueries
Filtering records dynamically based on aggregate calculations (`AVG`):

* **Above-Average Order Customers**
  * **Logic:** Finds customers who placed orders greater than the average order amount (`$538.06`).
  * **Output (`5.png`):** Returns **John Doe** (Order `$1200.00`) and **Alice Johnson** (Order `$600.00`).
  * ![Above-Average Orders Output](5.png)

* **Above-Average Salary Employees**
  * **Logic:** Identifies employees earning more than the company average salary (`$60,000.00`).
  * **Output (`6.png`):** Returns **Bob Williams** from IT with a salary of `$75,000.00`.
  * ![Above-Average Salary Output](6.png)

---

### 📅 3. Date & Time Functions
Extracting and formatting date values from the `Orders` table:

* **Days Since Order (`DATEDIFF`)**
  * **Logic:** Calculates the total number of days elapsed between the `OrderDate` and the current date (`CURDATE()`).
  * **Output (`7.png`):** Shows `DaysSinceOrder` for orders `101` through `104`.
  * ![Days Since Order Output](7.png)

* **Extract Year & Month (`YEAR`, `MONTH`)**
  * **Logic:** Separates the year (`2023`) and numeric month (`7` for July, `8` for August) from `OrderDate`.
  * **Output (`8.png`):** Displays `OrderYear` and `OrderMonth` columns.
  * ![Year and Month Output](8.png)

* **Custom Date Formatting (`DATE_FORMAT`)**
  * **Logic:** Converts standard `YYYY-MM-DD` dates into a readable `DD-Mon-YYYY` format (e.g., `01-Jul-2023`).
  * **Output (`9.png`):** Displays the newly formatted dates under `FormattedDate`.
  * ![Formatted Date Output](9.png)

---

### 🔤 4. String Manipulation Functions
Data-cleaning and text-formatting queries executed on the `Customers` table:

* **Combine Strings (`CONCAT`)**
  * **Logic:** Merges `FirstName` and `LastName` with a space in between to form `FullName`.
  * **Output (`10.png`):** Displays `John Doe`, `Jane Smith`, and `Alice Johnson`.
  * ![CONCAT FullName Output](10.png)

* **Replace Substrings (`REPLACE`)**
  * **Logic:** Replaces occurrences of `'John'` with `'Jonathan'` in `FirstName`.
  * **Output (`11.png`):** Shows `Jonathan` in the `ReplacedName` column for CustomerID `1`.
  * ![REPLACE Name Output](11.png)

* **Change Case (`UPPER` & `LOWER`)**
  * **Logic:** Converts `FirstName` to uppercase (`UpperFirstName`) and `LastName` to lowercase (`LowerLastName`).
  * **Output (`12.png`):** Displays formatted names like `JOHN doe`, `JANE smith`, and `ALICE johnson`.
  * ![UPPER and LOWER Output](12.png)

* **Remove Extra Spaces (`TRIM`)**
  * **Logic:** Strips leading and trailing whitespace from email addresses (`'  alice@email.com  '`).
  * **Output (`13.png`):** Compares `OriginalEmail` against the cleaned `TrimmedEmail`.
  * ![TRIM Email Output](13.png)

---

### 📈 5. Window Functions & Conditional Logic (`CASE`)
Advanced analytical queries and rule-based categorization:

* **Running Total (`SUM() OVER`)**
  * **Logic:** Calculates cumulative order revenue ordered chronologically by `OrderDate` and `OrderID`.
  * **Output (`14.png`):** Shows `RunningTotal` growing from `150.50` up to `2151.25`.
  * ![Running Total Output](14.png)

* **Order Ranking (`RANK() OVER`)**
  * **Logic:** Ranks orders from highest `TotalAmount` to lowest (`ORDER BY TotalAmount DESC`).
  * **Output (`15.png`):** Ranks Order `103` (`1200.00`) as `#1` down to Order `101` (`150.50`) as `#4`.
  * ![Order Rank Output](15.png)

* **Discount Tiers (`CASE` on Orders)**
  * **Logic:** Applies `'10% off'` for orders `> $1000`, `'5% off'` for orders `> $500`, and `'No discount'` otherwise.
  * **Output (`16.png`):** Assigns `10% off` to Order `103` and `5% off` to Order `104`.
  * ![Discount Tiers Output](16.png)

* **Salary Categorization (`CASE` on Employees)**
  * **Logic:** Classifies employees into `'High'` (`>= $70,000`), `'Medium'` (`>= $50,000`), or `'Low'`.
  * **Output (`17.png`):** Categorizes Mark & Susan as `Medium` and Bob as `High`.
  * ![Salary Category Output](17.png)

---

## 🛠️ How to Run This Project

1. Open **MySQL Workbench** or any MySQL client.
2. Load and execute the `PR__2 SQL.sql` file.
3. Ensure all images (`1.png` - `17.png`) are kept in the same directory as this `README.md` file so they render properly on GitHub! ✨
