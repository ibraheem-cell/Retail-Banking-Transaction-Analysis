CREATE DATABASE RETAIL_BANKING_TRANSACTION_ANALYSIS;

USE RETAIL_BANKING_TRANSACTION_ANALYSIS;

-- 1. CUSTOMERS TABLE
CREATE TABLE customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    date_of_birth DATE,
    gender VARCHAR(20),
    city VARCHAR(50),
    state VARCHAR(30),
    customer_since DATE,
    kyc_status VARCHAR(20),
    segment VARCHAR(30),
    annual_income DECIMAL(12,2),
    credit_score INT,
    is_active VARCHAR(3)
);

-- 2. BRANCHES TABLE
CREATE TABLE branches (
    branch_id VARCHAR(10) PRIMARY KEY,
    branch_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(30),
    region VARCHAR(30),
    opening_date DATE,
    employee_count INT
);

-- 3. ACCOUNTS TABLE
CREATE TABLE accounts (
    account_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    branch_id VARCHAR(10),
    account_type VARCHAR(30),
    open_date VARCHAR(20),
    close_date VARCHAR(20),
    current_balance DECIMAL(15,2),
    interest_rate DECIMAL(5,2),
    overdraft_limit DECIMAL(12,2),
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);

-- 4. LOANS TABLE
CREATE TABLE loans (
    loan_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    branch_id VARCHAR(10),
    loan_type VARCHAR(30),
    principal_amount DECIMAL(15,2),
    interest_rate DECIMAL(5,2),
    tenure_months INT,
    disbursement_date DATE,
    maturity_date DATE,
    emi_amount DECIMAL(12,2),
    outstanding_balance DECIMAL(15,2),
    loan_status VARCHAR(30),
    purpose VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);

-- 5. LOAN_PAYMENTS TABLE
CREATE TABLE loan_payments (
    payment_id VARCHAR(20) PRIMARY KEY,
    loan_id VARCHAR(20),
    payment_date DATE,
    scheduled_amount DECIMAL(12,2),
    paid_amount DECIMAL(12,2),
    principal_paid DECIMAL(12,2),
    interest_paid DECIMAL(12,2),
    penalty DECIMAL(12,2),
    days_late INT,
    payment_method VARCHAR(30),
    status VARCHAR(20),
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);

-- 6. CARDS TABLE
CREATE TABLE cards (
    card_id VARCHAR(20) PRIMARY KEY,
    account_id VARCHAR(20),
    card_type VARCHAR(20),
    issue_date DATE,
    expiry_date DATE,
    credit_limit DECIMAL(12,2),
    outstanding_balance DECIMAL(12,2),
    reward_points INT,
    is_active VARCHAR(3),
    network VARCHAR(20),
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

-- 7. TRANSACTIONS TABLE
CREATE TABLE transactions (
    transaction_id VARCHAR(20) PRIMARY KEY,
    account_id VARCHAR(20),
    transaction_date DATE,
    transaction_time TIME,
    transaction_type VARCHAR(30),
    amount DECIMAL(15,2),
    channel VARCHAR(30),
    description VARCHAR(50),
    balance_after DECIMAL(15,2),
    status VARCHAR(20),
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

-- VERIFY ALL TABLES
SHOW TABLES;
SELECT * FROM CUSTOMERS;
SELECT * FROM BRANCHES;
SELECT * FROM ACCOUNTS;
SELECT * FROM LOANS;
SELECT * FROM LOAN_PAYMENTS;
select * from cards;
select * from transactions;

-- 11. what is the total no of customers?
select count(distinct customer_id) as no_of_customers from customers;

-- 12.what is the total number of accounts?
select count(account_id) as no_of_accounts from accounts;

-- 13.what is the different acccount type availabel?
select distinct account_type from accounts; 

-- 14.how many customers are currently active?
select count(customer_id) from customers where is_active ="yes";

-- 15.what are the different transaction types available?
select distinct transaction_type from transactions;

-- 16.what is the total amount of completed transactions?
select count(transaction_id) from transactions where status="completed";

-- 17.what are the differnent loan types avaialble?
select distinct loan_type from loans;

-- 18.what is the total number of loans?
select count(loan_id) from loans;

-- 19) what are the different card types available?
select distinct card_type from cards;

-- 20) what are the total outstanding loan balance?
select sum(outstanding_balance) asoutstanding_balance from loans;
  
-- 4.1.1 How are customers distributed across different customer segments?
select * from customers;
select segment,count(customer_id) as total_no_of_customers from customers group by segment;

-- 4.1.2 This displays all segments from highest to lowest customer count.
select segment,count(customer_id) as total_no_customers from customers group by segment order
by  total_no_customers desc limit 1; -- max

select segment,count(customer_id) as total_no_customers from customers group by segment order
by  total_no_customers limit 1; -- min
-- 4.1.3 Which age group represents the largest share of the customer base?
select case
when TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) < 25 then "under 25"
when TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) between 25 and 34 then "25-34"
when TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) between 35 and 44 then "35-44"
when TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) between 45 and 59 then "45-59"
when TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) > 60 then "60+"
end as age_group, round(count(annual_income),2) as avg_income
from customers
where date_of_birth is not null
group by age_group
order by age_group desc limit 1;

-- 4.1.4 Which age group represents the largest share of the customer base?
select case
when TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) < 25 then "under 25"
when TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) between 25 and 34 then "25-34"
when TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) between 35 and 44 then "35-44"
when TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) between 45 and 59 then "45-59"
when TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) > 60 then "60+"
end as age_group, round(avg(annual_income),2) as avg_income
from customers
where date_of_birth is not null
group by age_group
order by age_group desc limit 1;

-- 4.1.5 Which cities have the highest number of customers?
select * from customers;
select distinct city,count(customer_id) as no_of_customers from customers
group by city order by no_of_customers desc limit 5;

-- 4.1.6 Which cities have the highest percentage of inactive customers?
select  city,(count(customer_id)/(select count(customer_id) 
from customers c2 WHERE c2.city = customers.city)) *100  
as percentage from customers where is_Active="no" 
group by city order by percentage desc limit 5;

-- 4.1.7 How are customers distributed across different income groups?
select * from customers;
select 
case when annual_income<100000 then "lowest_income" 
when annual_income<200000 then "mid_income"
when annual_income>200000 then "high_income"
end as income_max ,count(customer_id) as no_of_customers from customers 
group by income_max;

-- 4.1.8 How do credit scores vary across income groups?
select 
case when annual_income<100000 then "lowest_income" 
when annual_income<200000 then "mid_income"
when annual_income>200000 then "high_income"
end as income_max,avg(credit_Score) as avg_credit_Score from customers
group by income_max order by avg_credit_score desc;

-- 4.1.9 What percentage of customers are active versus inactive?
select * from customers;
select is_active,count(customer_id) as no_of_customers,(count(*)/(select count(customer_id) from customers))*100  as per_count
from customers group by is_Active;

-- 4.1.10 Which customer segments have the highest inactivity rate?
select segment,(count(*)/(select count(*) from customers as c2 where c2.segment=customers.segment))*100  as per_inactive
from customers where is_Active="no" group by segment order by per_inactive desc;


-- 4.1.11 What is the average customer tenure with the bank?
select * from customers;
select avg(timestampdiff(year,customer_since,curdate())) as avg_customer from customers;

-- 4.1.12 Which customer segments have the longest average tenure?
select segment,avg(timestampdiff(year,customer_since,curdate())) as avg_customer 
from customers group by segment order by avg_customer desc;

update accounts set open_date = str_to_date(open_date,"%d-%m-%Y");

ALTER TABLE accounts
MODIFY COLUMN open_date DATE;

update accounts set CLOSE_date = str_to_date(CLOSE_date,"%d-%m-%Y");

ALTER TABLE accounts
MODIFY COLUMN CLOSE_date DATE;

-- 4.2.1) Which account type has the highest and lowest number of accounts?
SELECT * FROM ACCOUNTS;

(SELECT ACCOUNT_TYPE,COUNT(ACCOUNT_ID) AS TOTAL_NO_ACCOUNTS 
FROM ACCOUNTS GROUP BY ACCOUNT_TYPE ORDER BY TOTAL_NO_ACCOUNTS DESC LIMIT 1)UNION ALL
(SELECT ACCOUNT_TYPE,COUNT(ACCOUNT_ID) AS TOTAL_NO_ACCOUNTS 
FROM ACCOUNTS GROUP BY ACCOUNT_TYPE ORDER BY TOTAL_NO_ACCOUNTS LIMIT 1);

-- 4.2.2) Which account types have the highest average account balance?
SELECT ACCOUNT_TYPE,AVG(CURRENT_BALANCE) AS AVG_ACCOUNT_BALANCE FROM ACCOUNTS
GROUP BY ACCOUNT_TYPE ORDER BY AVG_ACCOUNT_BALANCE DESC LIMIT 1;

SELECT * FROM ACCOUNTS; 
-- 4.2.3) Which customers hold the highest number of accounts?
SELECT CUSTOMER_ID,COUNT(ACCOUNT_ID) AS NO_OF_ACCOUNTS FROM 
ACCOUNTS GROUP BY CUSTOMER_ID ORDER BY NO_OF_ACCOUNTS DESC;

-- 4.2.4) Which customers have the highest total balance across all their accounts?
SELECT CUSTOMER_ID,SUM(CURRENT_BALANCE) AS TOTAL_NO_BALANCE FROM ACCOUNTS 
GROUP BY
CUSTOMER_ID ORDER BY TOTAL_NO_BALANCE DESC LIMIT 1;

-- 4.2.5) What is the average account balance for each account type?
select * from accounts;
select account_type,avg(current_balance) as avg_balance from accounts
group by account_type order by avg_balance desc;

-- 4.2.5) Which accounts have balances below zero or equal to zero?
select account_id,current_balance from accounts where current_balance <=0;

-- 4.2.6) Which branches manage the highest number of accounts?
select * from accounts;
select * from branches;
select branch_id, count(account_id) as total_no_accounts from accounts
group by branch_id
order by total_no_accounts;



-- 4.2.7)  Which branches have the highest total and average account balances?
select branch_id,sum(current_balance) as total_balace,avg(current_balance) as avg_balance
from accounts group by branch_id order by total_balace desc limit 1;

select * from accounts;
-- 4.2.8) Which branches have the highest number of closed accounts?
select branch_id,count(status) as no_of_closed from accounts 
where status="closed" group by branch_id order by no_of_closed desc limit 1;

-- 4.2.9) Which account types have the highest and lowest average interest rates?
(select account_type,avg(interest_rate) as higest_interest from accounts group by
account_type order by higest_interest desc limit 1)union all
(select account_type,avg(interest_rate) as higest_interest from accounts group by
account_type order by higest_interest );

-- 4.2.10) Which branches offer the highest average interest rates for each account type?
select * from accounts;
with branh_id as (select account_type,branch_id,avg(interest_rate) as avg_interest_rate,
rank() over (partition by account_type order by  avg(interest_rate) desc) as rak 
 from accounts
group by account_type,branch_id)
select account_type,branch_id,avg_interest_rate from branh_id where rak=1;

-- 4.2.11) How many accounts are active, inactive, and closed?
select status,count(account_id) as no_of_accounts  from accounts group by status;

-- 4.2.12) Which branches have the highest account closure rates?
select count(status),branch_id from accounts where status="closed" group by status,branch_id;

-- 4.3.1) Which transaction types have the highest and lowest number of transactions?
(select transaction_type,count(transaction_type) as no_of_trans from transactions 
group by transaction_type order by no_of_trans desc limit 1)union all
(select transaction_type,count(transaction_type) as no_of_trans from transactions 
group by transaction_type order by no_of_trans limit 1);

-- 4.3.2) Which transaction types contribute the highest total transaction amount?
select * from transactions;
select transaction_type,sum(amount) as total_tra_amount from transactions 
group by transaction_type order by total_tra_amount desc limit 1 ;

-- 4.3.3) Which transaction types have the highest and lowest average transaction amounts?
(select transaction_type,avg(amount) as avg_trans_amount from transactions group by 
transaction_type order by avg_trans_amount desc limit 1) union all
(select transaction_type,avg(amount) as avg_trans_amount from transactions group by 
transaction_type order by avg_trans_amount limit 1);

-- 4.3.4) Which transaction channels are most frequently used by customers?
select channel,count(channel) mostly_used from transactions group by channel 
order by mostly_used desc limit 1;

-- 4.3.5) Which channels contribute the highest total transaction value?
select channel,sum(amount) as total_value from transactions group by channel 
order by total_value desc limit 1;

-- 4.3.6) Which transaction channels have the highest average transaction amount?
select channel,avg(amount) as avg_value from transactions group by channel 
order by avg_value desc limit 1; 

-- 4.3.7) What are the most common transaction descriptions?
select description,count(description) as no_of_des from transactions 
group by description order by no_of_des desc limit 2;

-- 4.3.8) How does transaction activity change month over month?
select * from transactions;
with monthly_activity as ( select date_format(transaction_date,"%y-%m") as month,
count(transaction_id) as total_transactions from transactions group by date_format(transaction_date,"%y-%m"))
select month,total_transactions,lag(total_transactions) over (order by month) as previous_month ,
total_transactions-lag(total_transactions) over (order by month ) as trasaction_cahnge from 
monthly_activity order by month desc;


-- 4.3.9 Which months have the highest and lowest transaction volumes?
(select monthname(transaction_date) as month, count(*) as total_count from transactions
group by month
order by total_count desc limit 1)
union all
(select monthname(transaction_date) as month, count(*) as total_count from transactions
group by month
order by total_count asc limit 1);

-- 4.3.10 Which accounts have the highest number of transactions?
select * from transactions;
select
account_id, count(transaction_id) as transactions_count
from transactions
group by account_id
order by transactions_count desc;

-- 4.3.11) Which accounts have the highest total debit and credit amounts?
select * from transactions;
(select account_id,count(transaction_type) as cou_credit  from transactions 
where transaction_type="credit" 
group by transaction_type,account_id order by cou_credit desc limit 1)union all
(select account_id,count(transaction_type) as cou_debit  from transactions 
where transaction_type="debit" 
group by transaction_type,account_id order by cou_debit desc limit 1);

-- 4.4.1
SELECT
    loan_type,
    COUNT(loan_id) AS total_loans,
    SUM(principal_amount) AS total_loan_amount,
    SUM(outstanding_balance) AS total_outstanding
FROM loans
GROUP BY loan_type
ORDER BY total_outstanding DESC;

-- 4.4.2
SELECT
    l.loan_type,
    COUNT(lp.payment_id) AS total_payments,
    SUM(CASE WHEN lp.days_late > 0 THEN 1 ELSE 0 END) AS late_payments,
    ROUND(AVG(lp.days_late), 2) AS avg_days_late
FROM loans l
JOIN loan_payments lp
    ON l.loan_id = lp.loan_id
GROUP BY l.loan_type
ORDER BY late_payments DESC;

-- 4.4.3
SELECT
    l.loan_type,
    COUNT(lp.payment_id) AS total_payments,
    SUM(lp.penalty) AS total_penalty,
    SUM(CASE WHEN lp.penalty > 0 THEN 1 ELSE 0 END) AS penalized_payments
FROM loans l
JOIN loan_payments lp
    ON l.loan_id = lp.loan_id
GROUP BY l.loan_type
ORDER BY total_penalty DESC;

-- 4.4.4
SELECT
    payment_method,
    COUNT(payment_id) AS total_payments,
    SUM(paid_amount) AS total_amount_paid,
    ROUND(AVG(paid_amount), 2) AS avg_payment_amount,
    SUM(CASE WHEN days_late = 0 THEN 1 ELSE 0 END) AS on_time_payments
FROM loan_payments
GROUP BY payment_method
ORDER BY total_payments DESC;

-- 4.5.1
SELECT
    card_type,
    COUNT(card_id) AS total_cards,
    SUM(CASE WHEN is_active = 'Yes' THEN 1 ELSE 0 END) AS active_cards,
    SUM(CASE WHEN is_active = 'No' THEN 1 ELSE 0 END) AS inactive_cards
FROM cards
GROUP BY card_type
ORDER BY total_cards DESC;

-- 4.5.2
SELECT
    card_type,
    COUNT(card_id) AS total_cards,
    SUM(credit_limit) AS total_credit_limit,
    SUM(outstanding_balance) AS total_outstanding,
    ROUND(AVG(outstanding_balance), 2) AS avg_outstanding
FROM cards
GROUP BY card_type
ORDER BY total_outstanding DESC;

-- 4.5.3
SELECT
    network,
    COUNT(card_id) AS total_cards,
    SUM(reward_points) AS total_reward_points,
    ROUND(AVG(reward_points), 2) AS avg_reward_points
FROM cards
GROUP BY network
ORDER BY total_reward_points DESC;

-- 4.5.4
WITH customer_products AS (
    SELECT
        c.customer_id,
        COUNT(DISTINCT a.account_id) AS total_accounts,
        COUNT(DISTINCT cd.card_id) AS total_cards,
        COUNT(DISTINCT l.loan_id) AS total_loans
    FROM customers c
    LEFT JOIN accounts a
        ON c.customer_id = a.customer_id
    LEFT JOIN cards cd
        ON a.account_id = cd.account_id
    LEFT JOIN loans l
        ON c.customer_id = l.customer_id
    GROUP BY c.customer_id
)
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN total_accounts > 0 THEN 1 ELSE 0 END) AS customers_with_accounts,
    SUM(CASE WHEN total_cards > 0 THEN 1 ELSE 0 END) AS customers_with_cards,
    SUM(CASE WHEN total_loans > 0 THEN 1 ELSE 0 END) AS customers_with_loans,
    SUM(CASE
        WHEN total_accounts > 0
         AND total_cards > 0
         AND total_loans > 0
        THEN 1 ELSE 0
    END) AS customers_using_all_products
FROM customer_products;

SELECT 'Customers' AS Table_Name, COUNT(*) AS Total_Rows FROM customers
UNION ALL
SELECT 'Branches', COUNT(*) FROM branches
UNION ALL
SELECT 'Accounts', COUNT(*) FROM accounts
UNION ALL
SELECT 'Transactions', COUNT(*) FROM transactions
UNION ALL
SELECT 'Loans', COUNT(*) FROM loans
UNION ALL
SELECT 'Loan Payments', COUNT(*) FROM loan_payments
UNION ALL
SELECT 'Cards', COUNT(*) FROM cards;

SELECT
    segment,
    COUNT(customer_id) AS total_customers
FROM customers
GROUP BY segment
ORDER BY total_customers DESC;

SELECT
    transaction_type,
    SUM(amount) AS total_transaction_amount
FROM transactions
GROUP BY transaction_type
ORDER BY total_transaction_amount DESC;




