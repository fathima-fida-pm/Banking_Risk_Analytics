CREATE TABLE dim_customer (
    customer_key SERIAL PRIMARY KEY,
    customer_id INT UNIQUE,
    customer_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    occupation VARCHAR(50),
    annual_income NUMERIC(12,2),
    credit_score INT
);

CREATE TABLE dim_date (
    date_key SERIAL PRIMARY KEY,
    full_date DATE UNIQUE,
    day INT,
    month INT,
    quarter INT,
    year INT
);

CREATE TABLE dim_loan (
    loan_key SERIAL PRIMARY KEY,
    loan_id INT UNIQUE,
    loan_type VARCHAR(50),
    interest_rate NUMERIC(5,2),
    loan_term INT
);

CREATE TABLE dim_branch (
    branch_key SERIAL PRIMARY KEY,
    branch_id INT UNIQUE,
    branch_name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE fact_loan (
    loan_fact_key SERIAL PRIMARY KEY,
    customer_key INT REFERENCES dim_customer(customer_key),
    loan_key INT REFERENCES dim_loan(loan_key),
    branch_key INT REFERENCES dim_branch(branch_key),
    date_key INT REFERENCES dim_date(date_key),
    loan_amount NUMERIC(12,2),
    outstanding_amount NUMERIC(12,2),
    loan_status VARCHAR(30)
);

CREATE TABLE fact_payment (
    payment_key SERIAL PRIMARY KEY,
    customer_key INT REFERENCES dim_customer(customer_key),
    loan_key INT REFERENCES dim_loan(loan_key),
    date_key INT REFERENCES dim_date(date_key),
    payment_amount NUMERIC(12,2),
    due_amount NUMERIC(12,2),
    payment_status VARCHAR(30)
);

CREATE TABLE fact_transaction (
    transaction_key SERIAL PRIMARY KEY,
    customer_key INT REFERENCES dim_customer(customer_key),
    date_key INT REFERENCES dim_date(date_key),
    transaction_amount NUMERIC(12,2),
    transaction_type VARCHAR(30)
);

INSERT INTO dim_customer
(customer_id, customer_name, age, gender, occupation, annual_income, credit_score)
VALUES
(101, 'Rahul', 28, 'Male', 'Software Engineer', 750000, 780),
(102, 'Amina', 32, 'Female', 'Doctor', 950000, 820),
(103, 'Nikhil', 35, 'Male', 'Business', 1200000, 650),
(104, 'Sneha', 26, 'Female', 'Teacher', 450000, 720),
(105, 'Arjun', 40, 'Male', 'Manager', 1100000, 680),
(106, 'Fathima', 29, 'Female', 'Data Analyst', 650000, 790),
(107, 'Vishnu', 45, 'Male', 'Accountant', 800000, 620),
(108, 'Meera', 31, 'Female', 'Nurse', 500000, 750),
(109, 'Kiran', 38, 'Male', 'Entrepreneur', 1500000, 600),
(110, 'Anjali', 27, 'Female', 'Designer', 550000, 810);

INSERT INTO dim_date
(full_date, day, month, quarter, year)
VALUES
('2026-01-01', 1, 1, 1, 2026),
('2026-01-15', 15, 1, 1, 2026),
('2026-02-01', 1, 2, 1, 2026),
('2026-02-15', 15, 2, 1, 2026),
('2026-03-01', 1, 3, 1, 2026),
('2026-03-15', 15, 3, 1, 2026),
('2026-04-01', 1, 4, 2, 2026),
('2026-04-15', 15, 4, 2, 2026),
('2026-05-01', 1, 5, 2, 2026),
('2026-05-15', 15, 5, 2, 2026);

INSERT INTO dim_loan
(loan_id, loan_type, interest_rate, loan_term)
VALUES
(201, 'Home Loan', 8.50, 240),
(202, 'Personal Loan', 12.50, 60),
(203, 'Car Loan', 9.00, 84),
(204, 'Education Loan', 7.50, 120),
(205, 'Business Loan', 11.00, 120);

INSERT INTO dim_branch
(branch_id, branch_name, location)
VALUES
(301, 'Main Branch', 'Kozhikode'),
(302, 'City Branch', 'Malappuram'),
(303, 'Central Branch', 'Kochi');

INSERT INTO fact_loan
(customer_key, loan_key, branch_key, date_key,
 loan_amount, outstanding_amount, loan_status)
VALUES
(1, 1, 1, 1, 2000000, 1500000, 'Active'),
(2, 2, 2, 2, 500000, 200000, 'Active'),
(3, 5, 3, 3, 3000000, 2800000, 'Overdue'),
(4, 4, 1, 4, 800000, 400000, 'Active'),
(5, 1, 2, 5, 2500000, 1800000, 'Active'),
(6, 3, 3, 6, 700000, 300000, 'Active'),
(7, 2, 1, 7, 400000, 350000, 'Overdue'),
(8, 4, 2, 8, 600000, 200000, 'Closed'),
(9, 5, 3, 9, 4000000, 3500000, 'Overdue'),
(10, 3, 1, 10, 900000, 500000, 'Active'),
(1, 2, 2, 3, 300000, 150000, 'Active'),
(3, 1, 3, 5, 1500000, 1200000, 'Overdue');

INSERT INTO fact_payment
(customer_key, loan_key, date_key,
 payment_amount, due_amount, payment_status)
VALUES
(1, 1, 1, 25000, 25000, 'Paid'),
(2, 2, 2, 12000, 12000, 'Paid'),
(3, 5, 3, 0, 30000, 'Missed'),
(4, 4, 4, 10000, 10000, 'Paid'),
(5, 1, 5, 20000, 20000, 'Paid'),
(6, 3, 6, 15000, 15000, 'Paid'),
(7, 2, 7, 0, 10000, 'Missed'),
(8, 4, 8, 12000, 12000, 'Paid'),
(9, 5, 9, 0, 40000, 'Missed'),
(10, 3, 10, 18000, 18000, 'Paid'),
(1, 2, 2, 12000, 12000, 'Paid'),
(3, 5, 4, 0, 30000, 'Missed'),
(5, 1, 6, 20000, 20000, 'Paid'),
(7, 2, 8, 0, 10000, 'Missed'),
(9, 5, 10, 0, 40000, 'Missed');

INSERT INTO fact_transaction
(customer_key, date_key, transaction_amount, transaction_type)
VALUES
(1, 1, 50000, 'Deposit'),
(2, 2, 25000, 'Withdrawal'),
(3, 3, 100000, 'Deposit'),
(4, 4, 15000, 'Withdrawal'),
(5, 5, 75000, 'Deposit'),
(6, 6, 30000, 'Transfer'),
(7, 7, 10000, 'Withdrawal'),
(8, 8, 45000, 'Deposit'),
(9, 9, 200000, 'Transfer'),
(10, 10, 35000, 'Deposit'),
(1, 3, 20000, 'Withdrawal'),
(2, 4, 15000, 'Deposit'),
(3, 5, 50000, 'Withdrawal'),
(4, 6, 10000, 'Deposit'),
(5, 7, 60000, 'Transfer'),
(6, 8, 25000, 'Withdrawal'),
(7, 9, 12000, 'Deposit'),
(8, 10, 55000, 'Transfer'),
(9, 1, 80000, 'Withdrawal'),
(10, 2, 40000, 'Deposit');

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

SELECT * FROM dim_customer;
SELECT * FROM fact_loan;
SELECT * FROM fact_payment;

SELECT 'dim_customer' AS table_name, COUNT(*) AS total_records
FROM dim_customer
UNION ALL
SELECT 'dim_date', COUNT(*) FROM dim_date
UNION ALL
SELECT 'dim_loan', COUNT(*) FROM dim_loan
UNION ALL
SELECT 'dim_branch', COUNT(*) FROM dim_branch
UNION ALL
SELECT 'fact_loan', COUNT(*) FROM fact_loan
UNION ALL
SELECT 'fact_payment', COUNT(*) FROM fact_payment
UNION ALL
SELECT 'fact_transaction', COUNT(*) FROM fact_transaction;


QN.1: Find the top 5  customers with the highest loan amounts.

SELECT
   
    c.customer_id,
    c.customer_name,
    SUM(f.loan_amount) AS total_loan_amount
FROM fact_loan f
JOIN dim_customer c
    ON f.customer_key = c.customer_key
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY total_loan_amount DESC
LIMIT 5; 

QN.2: Identify customers who have overdue loans.

SELECT
    c.customer_id,
    c.customer_name,
    f.loan_amount,
    f.outstanding_amount,
    f.loan_status
FROM fact_loan f
JOIN dim_customer c
    ON f.customer_key = c.customer_key
WHERE f.loan_status = 'Overdue'
ORDER BY f.outstanding_amount DESC;

QN.3: Find the average outstanding loan amount for each branch.

SELECT
    b.branch_name,
    b.location,
    AVG(f.outstanding_amount) AS avg_outstanding_amount
FROM fact_loan f
JOIN dim_branch b
    ON f.branch_key = b.branch_key
GROUP BY
    b.branch_name,
    b.location
ORDER BY avg_outstanding_amount DESC;

QN.4: Calculate the total loan amount for each loan type.

SELECT
    l.loan_type,
    COUNT(f.loan_fact_key) AS total_loans,
    SUM(f.loan_amount) AS total_loan_amount
FROM fact_loan f
JOIN dim_loan l
    ON f.loan_key = l.loan_key
GROUP BY l.loan_type
ORDER BY total_loan_amount DESC;

QN.5: Find customers whose loan amount is above the average loan amount.

SELECT c.customer_id,
       c.customer_name,
	   SUM(f.loan_amount) AS total_amount
FROM dim_customer c
JOIN fact_loan f
   ON c.customer_key = f.customer_key
GROUP BY c.customer_id,
       c.customer_name
HAVING SUM(f.loan_amount) > (
         SELECT AVG(loan_amount)
		 FROM fact_loan
);

QN.6: Calculate the total payments received by each customer.

SELECT c.customer_id, 
       c.customer_name,
	   SUM(f.payment_amount) AS total_amount
FROM dim_customer c
JOIN fact_payment f
ON c.customer_key = f.customer_key
GROUP BY c.customer_id, 
       c.customer_name
ORDER BY total_amount DESC;

QN.7: Calculate the loan count and total loan amount for each branch.

SELECT b.branch_id,
       b.branch_name,
       COUNT(f.loan_amount) AS Total_loan,
	   SUM(f.loan_amount) AS total_amount
FROM fact_loan f
JOIN dim_branch b
 ON f.branch_key = b.branch_key
GROUP BY b.branch_id,
         b.branch_name ;
       
QN.8: Calculate the percentage of missed payments.

SELECT COUNT(*) AS Total_payments,
       COUNT(*) FILTER (
           WHERE payment_status = 'Missed'
	   ) AS missed_payments,
	   ROUND(
        COUNT(*) FILTER (
           WHERE payment_status = 'Missed'
	   )* 100.0 / NULLIF(COUNT(*),0),
	   2) AS payment_percentage
FROM fact_payment;

QN.9: Identify customers who have missed more than one payment.

SELECT c.customer_id,
       c.customer_name,
	   COUNT(f.payment_status) AS missed_payments
FROM dim_customer c
JOIN fact_payment f
  ON c.customer_key = f.customer_key
WHERE f.payment_status = 'Missed'
GROUP BY c.customer_id,
         c.customer_name
HAVING COUNT(*) > 1;

QN.10: Categorise customers into Low, Medium and High Risk.

WITH loan_summary AS (
    SELECT
        customer_key,
        SUM(outstanding_amount) AS total_outstanding
    FROM fact_loan
    GROUP BY customer_key
),
payment_summary AS (
    SELECT
        customer_key,
        COUNT(*) FILTER (
            WHERE payment_status = 'Missed'
        ) AS missed_payments
    FROM fact_payment
    GROUP BY customer_key
)
SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(l.total_outstanding, 0) AS total_outstanding,
    COALESCE(p.missed_payments, 0) AS missed_payments,

    CASE
        WHEN COALESCE(p.missed_payments, 0) = 0
            THEN 'Low Risk'
        WHEN p.missed_payments = 1
            THEN 'Medium Risk'
        ELSE 'High Risk'
    END AS risk_category
FROM dim_customer c
LEFT JOIN loan_summary l
    ON c.customer_key = l.customer_key
LEFT JOIN payment_summary p
    ON c.customer_key = p.customer_key
ORDER BY missed_payments DESC;

QN.11: Rank customers based on their total loan amount.

WITH customer_loan AS (
    SELECT c.customer_id,
	       c.customer_name,
		   SUM(f.loan_amount) AS Total_amount
    FROM dim_customer c
	JOIN fact_loan f
	ON c.customer_key = f.customer_key
	GROUP BY c.customer_id,
	        c.customer_name
)
SELECT customer_id,
	   customer_name,
	   Total_amount,
   RANK() OVER(
    ORDER BY customer_id ASC
   ) AS customer_rank
FROM customer_loan;

QN.12: Find the top 3 customers with the highest outstanding loan amounts in each branch.

WITH customer_loan AS (
   SELECT b.branch_name,
          c.customer_id,
          c.customer_name,
		  SUM(f.outstanding_amount) AS total_outstanding
   FROM dim_customer c
   JOIN fact_loan f
     ON c.customer_key = f.customer_key
   JOIN dim_branch b
        ON f.branch_key = b.branch_key
   GROUP BY b.branch_name,
            c.customer_id,
            c.customer_name
),
ranked_customer AS (
    SELECT *,
      DENSE_RANK() OVER(
         PARTITION BY branch_name
	     ORDER BY total_outstanding DESC
	  ) AS branch_rank
    FROM customer_loan
)
SELECT *
FROM ranked_customer
WHERE ranked_loan <= 3
ORDER BY branch_name, branch_rank;

QN.13: Compare current and previous payment amounts for each customer.

SELECT
    c.customer_name,
    d.full_date,
    p.payment_amount,
    LAG(p.payment_amount) OVER (
        PARTITION BY p.customer_key
        ORDER BY d.full_date, p.payment_key
    ) AS previous_payment,

    p.payment_amount -
    LAG(p.payment_amount) OVER (
        PARTITION BY p.customer_key
        ORDER BY d.full_date, p.payment_key
    ) AS payment_difference
FROM fact_payment p
JOIN dim_customer c
    ON p.customer_key = c.customer_key
JOIN dim_date d
    ON p.date_key = d.date_key
ORDER BY
    c.customer_name,
    d.full_date,
    p.payment_key;

QN.14: Identify duplicate transactions using ROW_NUMBER().

WITH transaction_duplicates AS (
    SELECT
        transaction_key,
        customer_key,
        date_key,
        transaction_amount,
        transaction_type,
        ROW_NUMBER() OVER (
            PARTITION BY
                customer_key,
                date_key,
                transaction_amount,
                transaction_type
            ORDER BY transaction_key
        ) AS row_num
    FROM fact_transaction
)

SELECT *
FROM transaction_duplicates
WHERE row_num > 1;

QN.15: Calculate month-over-month loan growth percentage.

WITH monthly_loans AS (
    SELECT
        d.year,
        d.month,
        SUM(f.loan_amount) AS monthly_loan_amount

    FROM fact_loan f

    JOIN dim_date d
        ON f.date_key = d.date_key

    GROUP BY
        d.year,
        d.month
),

previous_month AS (
    SELECT
        year,
        month,
        monthly_loan_amount,

        LAG(monthly_loan_amount) OVER (
            ORDER BY year, month
        ) AS previous_month_amount

    FROM monthly_loans
)

SELECT
    year,
    month,
    monthly_loan_amount,
    previous_month_amount,
    ROUND(
        (
            (monthly_loan_amount - previous_month_amount)
            / NULLIF(previous_month_amount, 0)
        ) * 100,
        2
    ) AS growth_percentage
FROM previous_month
ORDER BY year, month;



MATERIALIZED_VIEW :

CREATE MATERIALIZED VIEW mv_customer_risk_summary AS
WITH loan_summary AS (
    SELECT
        customer_key,
        SUM(loan_amount) AS total_loan_amount,
        SUM(outstanding_amount) AS total_outstanding
    FROM fact_loan
    GROUP BY customer_key
),

payment_summary AS (
    SELECT
        customer_key,
        SUM(payment_amount) AS total_payments,
        COUNT(*) FILTER (
            WHERE payment_status = 'Missed'
        ) AS missed_payments
    FROM fact_payment
    GROUP BY customer_key
)

SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(l.total_loan_amount, 0) AS total_loan_amount,
    COALESCE(l.total_outstanding, 0) AS total_outstanding,
    COALESCE(p.total_payments, 0) AS total_payments,
    COALESCE(p.missed_payments, 0) AS missed_payments,

    CASE
        WHEN COALESCE(p.missed_payments, 0) = 0
            THEN 'Low Risk'
        WHEN p.missed_payments = 1
            THEN 'Medium Risk'
        ELSE 'High Risk'
    END AS risk_category
FROM dim_customer c

LEFT JOIN loan_summary l
    ON c.customer_key = l.customer_key
LEFT JOIN payment_summary p
    ON c.customer_key = p.customer_key;


SELECT *
FROM mv_customer_risk_summary;

REFRESH MATERIALIZED VIEW mv_customer_risk_summary;

