BANKING RISK ANALYTICS USING ADVANCED SQL

1. PROJECT DESCRIPTION

Banking Risk Analytics is a data analytics project developed using PostgreSQL and Advanced SQL concepts.

The project focuses on analysing banking data, including customer information, loan details, payment records, and financial transactions, to identify potential financial risks.

Banks face challenges such as missed payments, overdue loans, and increasing outstanding loan amounts. Analysing these activities helps financial institutions monitor loan performance, understand customer repayment behaviour, and make better business decisions.

This project uses a Star Schema data model and advanced SQL queries to generate meaningful business insights from banking data.

2. TECHNOLOGIES USED

Database: PostgreSQL

Database Management Tool: pgAdmin 4

Query Language: SQL

Data Modelling: Star Schema

Version Control: Git

Code Repository: GitHub

Advanced SQL Concepts Used

Joins

Aggregate Functions

Subqueries

Common Table Expressions (CTEs)

Window Functions

CASE Statements

RANK() and DENSE_RANK()

LAG() and LEAD()

Materialized Views

Data Analysis and Reporting

3. Database Structure

This project uses a Star Schema consisting of four dimension tables and three fact tables.

Dimension Tables

1. dim_customer

Stores customer information, including customer ID, name, age, gender, occupation, annual income, and credit score.

2. dim_date

Stores date-related information, including full date, day, month, quarter, and year. It supports time-based analysis.

3. dim_loan

Stores loan information, including loan ID, loan type, interest rate, and loan term.

4. dim_branch

Stores bank branch information, including branch ID, branch name, and location.

Fact Tables

5. fact_loan

Stores loan-related information, including loan amount, outstanding amount, and loan status.

6. fact_payment

Stores payment-related information, including payment amount, due amount, and payment status. It helps analyse customer repayment behaviour and missed payments.

7. fact_transaction

Stores customer transaction information, including transaction amount and transaction type.

Schema Diagram

The Star Schema connects the fact tables with their respective dimension tables through primary keys and foreign keys.



4. PROJECT OBJECTIVES

The main objective is to analyse banking data and identify potential financial risks using Advanced SQL.

Specific objectives:

Identify the top five customers with the highest loan amounts.

Analyse total loan amounts by loan type.

Calculate outstanding loan amounts by branch.

Identify customers with overdue loans.

Analyse total payments received from customers.

Calculate the percentage of missed payments.

Identify customers with multiple missed payments.

Categorise customers into Low, Medium, and High risk groups.

Rank customers based on their loan amounts using window functions.

Identify the top three customers by outstanding amount in each branch.

Compare current and previous payment amounts using LAG().

Identify potential duplicate transactions.

Analyse monthly loan disbursement growth.

Create a materialized view for customer risk analysis.

Generate business insights to support better banking decisions.

5. Key Business Insights

Based on the sample dataset, the following insights were identified or can be generated through the analytical queries:

1. Missed Payment Analysis

Out of 15 payment records, 5 payments were missed. The missed payment percentage is 33.33%.

2. Customer Loan Analysis

The analysis identifies the top five customers with the highest total loan amounts, helping understand customer loan exposure.

3. Loan Type Analysis

Loan amounts can be compared across different loan categories to identify which types contribute the most to the loan portfolio.

4. Outstanding Loan Analysis

Outstanding loan amounts can be analysed across branches to identify branches with higher unpaid loan balances.


5. Overdue Loan Analysis

Customers with overdue loans can be identified for further monitoring and follow-up.


6. Customer Risk Analysis

Customers can be categorised into Low, Medium, and High risk groups based on their missed payment history.


7. Monthly Loan Growth

Window functions such as LAG() help compare monthly loan disbursement amounts and identify growth or decline.


8. TRANSACTION ANALYSIS

Transaction records can be analysed to identify repeated transactions that may require further investigation.

Note: Risk categories in this project are based on illustrative rules and are not validated credit-risk predictions. The insights are based on a small sample dataset, not actual banking data.


6. How to Run the SQL Files

Follow these steps to run the project on your local system.

Prerequisites

Make sure you have installed:

PostgreSQL

pgAdmin 4

Step 1: Clone the GitHub Repository

Open your terminal and execute:

git clone YOUR_GITHUB_REPOSITORY_URL

Navigate into the project folder:

cd Banking_Risk_Analytics

Step 2: Create a Database

Open pgAdmin 4.

Create a new database named:

CREATE DATABASE banking_risk_db;

Connect to the newly created database.

Step 3: Create Tables

Open Query Tool in pgAdmin and execute the SQL script:

database/create_tables.sql

This creates all dimension and fact tables.

Step 4: Insert Sample Data

Execute:

database/insert_data.sql

This inserts the sample customer, loan, branch, date, payment, and transaction records.

Step 5: Run Analytical Queries

Execute the queries from:

queries/analytical_queries.sql

These queries generate banking risk insights using Advanced SQL concepts.

Step 6: Create the Materialized View

Execute the materialized view SQL included in the project scripts.

To refresh the materialized view, run:

REFRESH MATERIALIZED VIEW mv_customer_risk_summary;

Step 7: View the Results

Run the analytical queries in pgAdmin Query Tool and review the output to understand the banking risk patterns.


7. PROJECT DELIVERABLES

PostgreSQL database with seven tables.

Star Schema database design.

Sample banking dataset.

15 advanced analytical SQL queries.

Window function analysis.

Customer risk summary materialized view.

Project documentation.

GitHub repository.


8. CONCLUSION

This project demonstrates how Advanced SQL can be used to analyse banking data and identify potential financial risks.

By implementing a Star Schema and applying advanced SQL techniques, the project provides insights into customer loan exposure, missed payments, outstanding balances, and transaction patterns.

The project also demonstrates the importance of data modelling, analytical querying, and materialized views in building an effective data analytics solution.

Overall, Banking Risk Analytics shows how SQL-based data analysis can support financial institutions in monitoring loan performance, understanding repayment behaviour, and making more informed business decisions.

Project Domain: Banking and Financial Analytics

Project Type: Advanced SQL Analytics

Database: PostgreSQL