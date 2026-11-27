# 🏦 Retail Banking Transaction Analysis using MySQL

A SQL-based data analytics project focused on analyzing retail banking data to understand customer behavior, account performance, transaction activities, loan management, and credit card usage.

## 📌 Project Overview

This project focuses on analyzing retail banking data using MySQL to identify meaningful business insights and understand banking operations.

The project uses a relational database containing customer information, branches, accounts, transactions, loans, loan payments, and credit cards.

By applying SQL queries and analytical techniques, this project explores customer segments, transaction trends, account balances, loan repayment behavior, and credit card usage to support data-driven business decisions.

## 🎯 Project Objectives

- Understand customer segments and behavior.
- Analyze customer account distribution and balances.
- Identify transaction trends and frequently used channels.
- Evaluate loan performance and outstanding balances.
- Analyze loan repayment behavior and late payments.
- Evaluate credit card usage and outstanding balances.
- Identify high-performing branches.
- Generate meaningful business recommendations.

## 🛠️ Tools & Technologies

- **MySQL** – Database management and SQL analysis.
- **MySQL Workbench** – Writing and executing SQL queries.
- **GitHub** – Project documentation and version control.

## 🗄️ Database Overview

The project uses a relational database consisting of **7 tables** connected through Primary Keys and Foreign Keys.

| Table Name | Number of Records |
|---|---:|
| Customers | 500 |
| Branches | 40 |
| Accounts | 700 |
| Transactions | 5,000 |
| Loans | 300 |
| Loan Payments | 2,000 |
| Cards | 600 |
| **Total** | **9,140** |

### Database Tables

1. **Customers:** Stores customer details such as name, date of birth, gender, location, income, credit score, and customer segment.
2. **Branches:** Stores branch information, including branch name, city, state, region, and employee count.
3. **Accounts:** Contains account types, opening dates, current balances, interest rates, and account status.
4. **Transactions:** Stores transaction details, including transaction type, date, amount, channel, and status.
5. **Loans:** Contains loan details such as loan type, principal amount, interest rate, EMI, and outstanding balance.
6. **Loan Payments:** Stores payment details, including paid amount, payment date, penalty, days late, and payment method.
7. **Cards:** Contains card details such as card type, credit limit, outstanding balance, reward points, and network.

## 🔗 Database Relationships

The database follows a relational database structure.

- Primary Keys uniquely identify records in each table.
- Foreign Keys establish relationships between related tables.
- One-to-Many relationships connect customers, accounts, transactions, loans, and other banking entities.

## 📊 Key Business Questions

The project explores the following business questions:

### 👥 Customer Analysis
- Which city has the highest number of active customers?
- Which customer segment has the highest number of customers?
- Which customer segment has the highest average credit score?

### 🏢 Branch Analysis
- Which region has the highest number of bank branches?
- Which branches have better business performance?

### 💳 Account Analysis
- What is the average balance of each account type?
- Which account types are most popular?
- How do account balances vary across branches?

### 💰 Transaction Analysis
- Which month has the highest transaction activity?
- Which transaction type generates the highest transaction amount?
- Which transaction channels are frequently used?

### 🏦 Loan Analysis
- Which customers have the highest loan amounts?
- Which loan categories have higher outstanding balances?
- How many loan payments are delayed?

### 💵 Loan Payment Analysis
- Which payment method is most commonly used?
- What is the total penalty amount?
- How does customer repayment behavior vary?

### 💳 Credit Card Analysis
- Which card network has the highest reward points?
- What is the distribution of active and inactive cards?
- How do outstanding balances vary across card types?

## 💻 SQL Concepts Used

The following SQL concepts were practiced throughout the project:

- Database Creation
- Table Creation
- Primary Key and Foreign Key Constraints
- INSERT and UPDATE Statements
- SELECT Statements
- WHERE and HAVING Clauses
- GROUP BY and ORDER BY
- Aggregate Functions (COUNT, SUM, AVG, MIN, MAX)
- INNER JOIN, LEFT JOIN, RIGHT JOIN
- CASE Statements
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions (RANK, DENSE_RANK, LAG, LEAD)
- Date Functions

## 🔍 Sample SQL Analysis

### 1. Customer Distribution by Segment

Identifies the number of customers in each customer segment.

```sql
SELECT
    segment,
    COUNT(customer_id) AS total_customers
FROM customers
GROUP BY segment
ORDER BY total_customers DESC;
```

**Insight:** The Student segment recorded the highest customer count with 100 customers.

### 2. Transaction Analysis by Type

Calculates the total transaction amount for each transaction type.

```sql
SELECT
    transaction_type,
    SUM(amount) AS total_transaction_amount
FROM transactions
GROUP BY transaction_type
ORDER BY total_transaction_amount DESC;
```

**Insight:** Interest transactions recorded the highest total transaction amount.

### 3. Credit Card Analysis

Analyzes the distribution of active and inactive cards by card type.

```sql
SELECT
    card_type,
    COUNT(card_id) AS total_cards,
    SUM(is_active = 'Yes') AS active_cards,
    SUM(is_active = 'No') AS inactive_cards
FROM cards
GROUP BY card_type
ORDER BY total_cards DESC;
```

**Insight:** Out of 600 cards, 37 were active and 563 were inactive.

## 📈 Overall Key Findings

### Customer Insights
- Identified major customer segments.
- Analyzed customer income and credit scores.

### Account Insights
- Identified popular account types.
- Compared account balances across branches.

### Transaction Insights
- Analyzed debit and credit transactions.
- Identified monthly transaction trends.

### Loan Insights
- Identified high-value loan categories.
- Analyzed late payments and penalties.

### Card Insights
- Compared active and inactive cards.
- Analyzed credit card balances.

## 💡 Business Recommendations

Based on the analysis, the following recommendations can help improve banking operations:

- Improve customer engagement to increase active customers.
- Encourage customers to use banking services regularly.
- Promote suitable account and card services.
- Monitor loan repayments to reduce late payments.
- Improve transaction services for a better customer experience.
- Focus on branches with lower business performance.

## 📚 Learning Experience

Through this project, I gained practical experience in:

- SQL querying and database management.
- Relational database design.
- Working with Primary Keys and Foreign Keys.
- Performing complex JOIN operations.
- Using GROUP BY and aggregate functions.
- Practicing CASE statements, CTEs, and subqueries.
- Applying window functions such as RANK and LAG.
- Developing analytical and problem-solving skills.

## 🏁 Conclusion

The Retail Banking Transaction Analysis project demonstrates how MySQL can be used to analyze banking data and generate meaningful business insights.

By analyzing customers, accounts, transactions, branches, loans, loan payments, and cards, the project provides a better understanding of banking operations and financial activities.

This project strengthened my practical SQL knowledge and improved my ability to transform raw data into useful business insights.

## 👨‍💻 Author

**Mohammad Ibraheem**

Aspiring Data Analyst | SQL | Python | Excel | Power BI

- GitHub: [ibraheem-cell](https://github.com/ibraheem-cell)

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback!

#SQL #MySQL #DataAnalytics #RetailBanking #SQLProject
