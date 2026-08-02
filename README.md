# Zepto-SQL-Data-Analysis
End-to-end SQL analysis of Zepto's retail data with data cleaning, EDA, advanced SQL, and business insights.

## 📌 Project Overview

This project analyzes a Zepto retail product dataset using **Microsoft SQL Server**. The project covers the complete analytics workflow, including data preparation, data cleaning, exploratory data analysis (EDA), and business analysis to generate meaningful insights from product pricing, discounts, inventory, and category distribution.

The primary objective of this project is to demonstrate practical SQL skills by solving real-world business problems using advanced SQL concepts.

---

# 🎯 Project Objectives

- Understand the dataset structure and quality.
- Import and prepare data for analysis.
- Perform data cleaning and validation.
- Conduct exploratory data analysis (EDA).
- Solve business-driven analytical questions.
- Demonstrate advanced SQL concepts on a real-world retail dataset.

---

# 🛠 Tools Used

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- Microsoft Excel
- GitHub
- 

---

# 📂 Dataset Information

- **Dataset:** Zepto Product Dataset
- **Source:** Kaggle
- **File Format:** Microsoft Excel (.xlsx)
- **Imported Into:** Microsoft SQL Server using the SQL Server Import Wizard
- **Rows:** 3,732
- **Columns:** 10

### Important Notes

- The original dataset stores **MRP** and **Selling Price** in **paise**, not Indian Rupees.
- Wherever required for reporting and business analysis, prices were converted into **Indian Rupees** by dividing the values by **100.0**.

---

# 🔄 Data Preparation

Before starting the analysis:

- Imported the dataset from an Excel (.xlsx) file into Microsoft SQL Server.
- Added a `product_id` column as the Primary Key after importing the dataset.
- Verified the imported data before beginning the analysis.

---

# 📊 Project Workflow

## Phase 1 – Dataset Understanding

1. How many rows are in the dataset?
2. What are the names and data types of all columns?
3. How many columns are present in the dataset?
4. Does every row have a unique `product_id`?
5. Are there any NULL values in any column?

---

## Phase 2 – Exploratory Data Analysis (EDA)

6. Are there duplicate product names? If yes, are they actually different products (for example, different weights)?
7. Are there any negative values in MRP, Selling Price, Weight, or Quantity?
8. Are there products where the selling price is greater than the MRP?
9. Are there products with discount percentages outside the expected range?
10. How many distinct categories are there?
11. How many products belong to each category?
12. Which category has the largest and the smallest product catalog?

---

## Phase 3 – Business Analysis

13. Which categories have the highest average selling price?
14. Which categories offer the highest average discount?
15. Which category contributes the highest total inventory value?
16. Which products have the largest price reduction?
17. Which categories have the widest price range?
18. Which categories have the highest percentage of out-of-stock products?
19. How many products in each category have no discount?
20. Rank all categories based on average selling price.
21. Find the Top 3 most expensive products within each category.
22. Find products priced above their category average.
23. Which products belong to the top 20% of prices within their category?
24. Classify products into Premium, Mid-range, and Budget segments.
25. Generate a Category-wise Performance Report.

---

# 🧹 Data Cleaning & Validation

The following validation checks were performed:

- Checked for NULL values.
- Verified the uniqueness of the primary key.
- Checked duplicate product names.
- Validated product pricing.
- Checked invalid discount percentages.
- Verified inventory-related values.
- Validated out-of-stock records.

### Duplicate Product Analysis

- No exact duplicate rows were found.
- One product name appeared under multiple categories:

| Product | Categories |
|----------|------------|
| Listerine Cool Mint Mouthwash - Mild Taste | Paan Corner, Personal Care |

**Observation:**

This requires business validation to determine whether the product has been intentionally classified into multiple categories or whether it represents a categorization inconsistency.

---

# 🛠 SQL Concepts Demonstrated

- SELECT
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- Aggregate Functions
- CASE Expressions
- Common Table Expressions (CTEs)
- Correlated Subqueries
- Window Functions
  - RANK()
  - DENSE_RANK()
  - NTILE()
- Conditional Aggregation

---

# 📈 Key Business Insights

# 📈 Key Business Insights

- **Fruits & Vegetables** has the **lowest average selling price (₹39)** and the **highest average discount (15%)**, making it the most affordable category in the dataset.

- **Biscuits** records the **highest out-of-stock rate (28.57%)**, highlighting the greatest inventory availability challenge among all product categories.

- **Cooking Essentials** and **Munchies** have the **largest product catalogs (514 products each)** while sharing the **same average discount (7%)**, indicating similar category size and pricing strategy.

- **Personal Care** and **Paan Corner** have the **highest average selling price (₹189)** while maintaining one of the **lowest out-of-stock rates (6.10%)**, suggesting premium-priced products in these categories remain consistently available.
---

# 🚀 Future Improvements

- Build an interactive Power BI dashboard.
- Create reusable SQL Views for business reporting.
- Extend the project using transactional sales datasets.
- Perform trend and time-series analysis.
- Optimize queries for larger retail datasets.

---

# 👨‍💻 Author

**Avudainayagam.A**

If you found this project interesting or have suggestions for improvement, feel free to connect or raise an issue in this repository.
