# 💊 Tata 1mg | SQL Data Analysis

## 📌 Project Overview

This project focuses on analysing a simulated Tata 1mg dataset
using MySQL to solve 8 real-world business problems across
pharmacy, healthcare diagnostics and customer services.

The objective is to transform raw transactional data into
meaningful business insights that support data-driven
decision-making and operational improvements.

## 🎯 Project Objectives

- Analyse monthly sales and revenue performance.
- Identify high-demand cities and customer purchasing patterns.
- Evaluate express delivery efficiency.
- Compare Year-over-Year (YoY) sales growth.
- Track seasonal demand for laboratory tests.
- Identify inventory shortages and lost sales opportunities.
- Evaluate employee performance.
- Calculate customer savings through generic medicines.

## 🛠️ Technologies Used

- MySQL
- MySQL Workbench
- SQL
- Relational Database Management System (RDBMS)
- Entity Relationship Diagram (ERD)

## 📂 Dataset Overview

The database contains 9 interconnected tables covering
business transactions from January 2025 to October 2026.

| Table Name | Records | Description |
|------------|--------:|-------------|
| cities | 15 | City and regional information |
| customers | 5,000 | Customer details |
| products | 116 | Product and medicine information |
| orders | 29,998 | Customer order details |
| order_items | 64,736 | Individual order items |
| lab_tests | 20 | Available laboratory tests |
| lab_bookings | 11,565 | Laboratory test bookings |
| phlebotomists | 63 | Sample collection employees |
| consultations | 6,000 | Doctor consultation records |

## 🔄 Project Workflow

1. Database Import and Setup
2. Database Schema Understanding
3. Table Relationship Analysis
4. Data Exploration
5. Business Problem Identification
6. SQL Query Development
7. Data Analysis and Interpretation
8. Business Insights and Recommendations

## 📊 Business Problems Solved

### Q1. Monthly Business Performance
Calculate total orders, delivered orders, total revenue
and Average Order Value (AOV) for October 2026.

### Q2. Top 10 Cities by Orders
Identify the top 10 cities based on order volume and
their percentage contribution to total orders.

### Q3. Express Delivery Performance
Calculate the percentage of express orders taking
more than 60 minutes for delivery in each city.

### Q4. Year-over-Year Sales Growth
Compare regional Fever & Cold medicine sales during
September–October 2025 and 2026.

### Q5. Tracking the Dengue Wave
Identify cities experiencing significant weekly growth
in Fever Panel test bookings.

### Q6. Inventory Shortage Analysis
Identify out-of-stock medicines, affected orders and
unavailable product quantities across cities.

### Q7. Employee Performance Analysis
Rank the top three phlebotomists in each city based
on successful sample collections, including ties.

### Q8. Customer Savings Analysis
Calculate generic medicine substitution rates and
total customer savings across product categories.

## 💻 SQL Concepts Implemented

- Data Filtering and Sorting
- Aggregate Functions
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Multiple Table Joins
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- DENSE_RANK()
- LAG()
- PARTITION BY
- Date and Time Functions
- Conditional Aggregation
- Percentage and Growth Calculations
- NULL Value Handling

## 📈 Key Business Insights

- Delhi recorded a 400% increase in Fever Panel bookings
  during week 38 of 2026.

- Delhi and Gurugram experienced repeated inventory
  shortages across three Fever & Cold products.

- A total of 144 unavailable units were identified across
  the six qualifying city-product combinations.

- Isha Khan recorded the highest number of successful
  sample collections in Delhi, with 248 collections.

- Generic medicine substitutions generated total customer
  savings of ₹7,77,909.30.

- Diabetes medicines contributed the highest customer
  savings of ₹2,75,291.91.

- Cardiac medicines recorded the highest generic
  substitution percentage of 18.63%.

## 💡 Business Recommendations

- Improve inventory planning for high-demand medicines.
- Optimise express delivery operations.
- Allocate additional laboratory staff during seasonal demand.
- Strengthen inventory management in high-demand cities.
- Recognise and reward high-performing employees.
- Promote affordable generic medicine alternatives.

## 📁 Project Files

| File | Description |
|------|-------------|
| tata1mg_db.sql | Database and dataset |
| Business Insights.sql | All 8 business queries |
| Tata1mg_Schema.png | Database relationship diagram |
| README.md | Project documentation |

## 📚 Key Learnings

- Understanding relational database architecture.
- Writing complex SQL queries for business analysis.
- Performing time-based and comparative analysis.
- Implementing advanced SQL window functions.
- Converting raw data into actionable business insights.
- Developing analytical thinking and problem-solving skills.

## 📝 Conclusion

This project demonstrates the practical application of SQL
in the healthcare and e-commerce industry. It showcases how
data analysis can help businesses improve operational
efficiency, optimise inventory, understand customer behaviour
and support strategic decision-making.

## 👨‍💻 Author

**Lokesh Bhave**

Aspiring Data Analyst | SQL | Python | Excel | Power BI
