-- Validation Query:
-- Are there transactions occurring before signup dates?

SELECT
    COUNT(*) AS invalid_transactions
FROM transactions t
JOIN users u
ON t.user_id = u.user_id
WHERE t.txn_date < u.signup_date;

------------------------------------------------------------

-- a. How many users came from each acquisition channel?

SELECT
    acquisition_channel,
    COUNT(*) AS users
FROM users
GROUP BY acquisition_channel
ORDER BY users DESC;

------------------------------------------------------------

-- b. Which counties have the most users?

SELECT
    county,
    COUNT(*) AS users
FROM users
GROUP BY county
ORDER BY users DESC;

------------------------------------------------------------

-- c. Which products generate the most revenue?

SELECT
    product,
    COUNT(*) AS transactions,
    SUM(amount) AS total_revenue
FROM transactions
GROUP BY product
ORDER BY total_revenue DESC;

------------------------------------------------------------

-- d. Which acquisition channels generate the highest revenue?

SELECT
    u.acquisition_channel,
    SUM(t.amount) AS total_revenue
FROM users u
JOIN transactions t
ON u.user_id = t.user_id
GROUP BY u.acquisition_channel
ORDER BY total_revenue DESC;

------------------------------------------------------------

-- e. What is the average transaction value for each product?

SELECT
    product,
    ROUND(AVG(amount), 2) AS avg_transaction_value
FROM transactions
GROUP BY product
ORDER BY avg_transaction_value DESC;

------------------------------------------------------------

-- f. What are the monthly revenue trends?

SELECT
    strftime('%Y-%m', txn_date) AS month,
    COUNT(*) AS transactions,
    SUM(amount) AS revenue
FROM transactions
GROUP BY month
ORDER BY month;

------------------------------------------------------------

-- g. Customer segmentation using spend levels
-- Uses CTE and CASE WHEN

WITH customer_spend AS (

    SELECT
        user_id,
        SUM(amount) AS total_spend

    FROM transactions

    GROUP BY user_id
)

SELECT
    user_id,
    total_spend,

    CASE
        WHEN total_spend >= 10000 THEN 'High Value'
        WHEN total_spend >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment

FROM customer_spend;

------------------------------------------------------------

-- h. Month-over-month growth analysis
-
