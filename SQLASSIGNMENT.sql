USE xeno_assignment;
SELECT COUNT(*) AS total_records
FROM xeno_assignment.customers;
SELECT * 
FROM xeno_assignment.customers
LIMIT 5;
SELECT * FROM customers WHERE city = 'Delhi';
SELECT signup_date FROM customers LIMIT 10;
SELECT signup_date FROM customers LIMIT 20;
ALTER TABLE customers ADD COLUMN clean_signup_date DATE;
UPDATE customers
SET clean_signup_date =
CASE
    WHEN signup_date LIKE '%-%'
    THEN STR_TO_DATE(signup_date,'%d-%m-%Y')
    WHEN signup_date LIKE '%/%'
    THEN STR_TO_DATE(signup_date,'%d/%m/%Y')
END; 
SELECT signup_date,
       LENGTH(signup_date)
FROM customers
LIMIT 10;	
SET SQL_SAFE_UPDATES = 0;
SELECT * FROM customers WHERE city = 'Delhi';
SELECT COUNT(*) AS signup_count FROM customers WHERE clean_signup_date BETWEEN DATE_SUB('2025-04-16', INTERVAL 30 DAY) AND '2025-04-16';
SELECT DISTINCT city FROM customers;
SELECT city, COUNT(*) AS total_signups FROM customers GROUP BY city ORDER BY total_signups DESC LIMIT 3;
ALTER TABLE customers ADD COLUMN is_gmail VARCHAR(3); 
UPDATE customers
SET is_gmail =
CASE
    WHEN email LIKE '%@gmail.com' THEN 'Yes'
    ELSE 'No'
END;
SELECT email, is_gmail FROM customers LIMIT 10;
ALTER TABLE customers  ADD COLUMN first_name VARCHAR(50);
UPDATE customers SET first_name = SUBSTRING_INDEX(full_name, ' ', 1);
SELECT full_name, first_name FROM customers LIMIT 10;
ALTER TABLE customers ADD COLUMN signup_month VARCHAR(20);
UPDATE customers SET signup_month = MONTHNAME(clean_signup_date);
SELECT clean_signup_date, signup_month FROM customers LIMIT 10;
SELECT
    DAYNAME(clean_signup_date) AS day_of_week,
    COUNT(*) AS gmail_customers
FROM customers
WHERE is_gmail = 'Yes'
GROUP BY DAYNAME(clean_signup_date)
ORDER BY gmail_customers DESC;
CREATE TABLE vip_customers AS
SELECT *
FROM customers
WHERE city IN ('Delhi', 'Mumbai', 'Bangalore')
AND clean_signup_date BETWEEN DATE_SUB('2025-04-16', INTERVAL 60 DAY)
AND '2025-04-16';
SELECT COUNT(*) AS vip_count FROM vip_customers;
SELECT
    YEAR(clean_signup_date) AS year,
    MONTHNAME(clean_signup_date) AS month,
    COUNT(*) AS signup_count
FROM customers
WHERE clean_signup_date BETWEEN DATE_SUB('2025-04-16', INTERVAL 6 MONTH)
AND '2025-04-16'
GROUP BY YEAR(clean_signup_date),
         MONTH(clean_signup_date),
         MONTHNAME(clean_signup_date)
ORDER BY YEAR(clean_signup_date),
         MONTH(clean_signup_date);

SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city
HAVING COUNT(*) > 20;

SELECT
    clean_signup_date,
    COUNT(*) AS signup_count
FROM customers
GROUP BY clean_signup_date
ORDER BY signup_count DESC
LIMIT 1;

ALTER TABLE customers ADD COLUMN signup_day VARCHAR(20);
UPDATE customers SET signup_day = DAYNAME(clean_signup_date);
SELECT clean_signup_date, signup_day FROM customers LIMIT 10;
SELECT
    signup_day,
    COUNT(*) AS signup_count
FROM customers
GROUP BY signup_day
ORDER BY signup_count DESC
LIMIT 1;