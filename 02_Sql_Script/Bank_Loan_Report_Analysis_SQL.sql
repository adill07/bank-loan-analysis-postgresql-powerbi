-- Creating Table 'bank_loan_data'
CREATE TABLE bank_loan_data (
	id INTEGER PRIMARY KEY,
	address_state VARCHAR(50),
	application_type VARCHAR(50),
	emp_length VARCHAR(20),
	emp_title VARCHAR(100),
	grade CHAR(10),
	home_ownership VARCHAR(50),
	issue_date DATE,
	last_credit_pull_date DATE,
	last_payment_date DATE,
	loan_status VARCHAR(50),
	next_payment_date DATE,
	member_id INTEGER,
	purpose VARCHAR(50),
	sub_grade VARCHAR(10),
	term VARCHAR(50),
	verification_status VARCHAR(50),
	annual_income NUMERIC(12,2),
	dti NUMERIC(5,4),
	installment NUMERIC(10,2),
	int_rate NUMERIC(6,4),
	loan_amount INTEGER,
	total_acc INTEGER,
	total_payment NUMERIC(12,2)
);


SELECT * FROM bank_loan_data;

-----------------------------------------------------------------------------------------------------------------------
-- KPI's
-----------------------------------------------------------------------------------------------------------------------

-- 1. Show top10 rows of the data
SELECT * 
FROM bank_loan_data
LIMIT 10;


-- 2. Count total loan applications
SELECT COUNT(id) AS total_loan_applications
FROM bank_loan_data;


-- 3. Month to date Total Loan applications
SELECT COUNT(id) AS mtd_total_loan_application
FROM bank_loan_data
WHERE EXTRACT (MONTH FROM issue_date) = 12
AND EXTRACT (YEAR FROM issue_date)= 2021;


-- 4. Previous month to date loan applications
SELECT COUNT(id) AS pmtd_total_loan_application
FROM bank_loan_data
WHERE EXTRACT (MONTH FROM issue_date) = 11
AND EXTRACT (YEAR FROM issue_date)= 2021;


-- 5. Total funded amount
SELECT SUM(loan_amount) AS total_funded_amount
FROM bank_loan_data;


-- 6. Month to date Total funded amount
SELECT SUM(loan_amount) AS total_funded_amount
FROM bank_loan_data
WHERE EXTRACT(MONTH FROM issue_date) = 12
AND EXTRACT (YEAR FROM issue_date) = 2021;


-- 7. Previous Month to date Total funded amount
SELECT SUM(loan_amount) AS pmtd_total_amount_funded
FROM bank_loan_data
WHERE EXTRACT (MONTH FROM issue_date) = 11
AND EXTRACT (YEAR FROM issue_date) = 2021;


-- 8. Total Amount Received
SELECT SUM(total_payment) AS total_payment_recieved
FROM bank_loan_data;


-- 9. Month to date Total amount received
SELECT SUM(total_payment) AS mtd_total_amount_received
FROM bank_loan_data
WHERE EXTRACT(MONTH FROM issue_date) = 12
AND EXTRACT(YEAR FROM issue_date) = 2021;


-- 10. Previous Month to date Total amount received
SELECT SUM(total_payment) AS pmtd_total_amount_received
FROM bank_loan_data
WHERE EXTRACT(MONTH FROM issue_date) = 11
AND EXTRACT(YEAR FROM issue_date) = 2021;


-- 11. Average interest rate
SELECT ROUND(AVG(int_rate) * 100, 2) AS avg_interest_rate
FROM bank_loan_data;


-- 12. Month to date Average interest rate
SELECT ROUND(AVG(int_rate) * 100, 2) AS mtd_avg_interest_rate
FROM bank_loan_data
WHERE EXTRACT(MONTH FROM issue_date) = 12
AND EXTRACT (YEAR FROM issue_date) = 2021;


-- 13. Previous Month to date Average interest rate
SELECT ROUND(AVG(int_rate) * 100, 2) AS pmtd_avg_interest_rate
FROM bank_loan_data
WHERE EXTRACT(MONTH FROM issue_date) = 11
AND EXTRACT (YEAR FROM issue_date) = 2021;


-- 14. Average DTI ratio of the borrowers
SELECT ROUND(AVG(dti) * 100, 2) AS avg_dti
FROM bank_loan_data;


-- 15. Month to date Debt To Income ratio of the borrowers
SELECT ROUND(AVG(dti) * 100, 2) AS mtd_avg_dti
FROM bank_loan_data
WHERE EXTRACT (MONTH FROM issue_date) = 12
AND EXTRACT (YEAR FROM issue_date) = 2021;


-- 16. Previous Month to date Debt Income Ratio of the borrowers
SELECT ROUND(AVG(dti) * 100, 2) AS pmtd_avg_dti
FROM bank_loan_data
WHERE EXTRACT (MONTH FROM issue_date) = 11
AND EXTRACT (YEAR FROM issue_date) = 2021;


-----------------------------------------------------------------------------------------------------------------------
-- Good Loan Issued
-----------------------------------------------------------------------------------------------------------------------

-- 17. Good loan application percentage
SELECT
	(COUNT(CASE WHEN loan_status = 'Fully Paid' OR loan_status = 'Current' THEN id END) * 100)
 	/
	 COUNT(id) AS good_loan_percentage
FROM bank_loan_data;

-- 18. Number of Good Loan Applications
SELECT COUNT(id) AS num_of_good_loans
FROM bank_loan_data
WHERE loan_status = 'Fully Paid' 
OR loan_status = 'Current';


--  19. Good Loan Funded Amount
SELECT SUM(loan_amount) AS good_loan_funded_amt
FROM bank_loan_data
WHERE loan_status = 'Fully Paid' 
OR loan_status = 'Current';


-- 20. Good Loan Total Received Amount
SELECT SUM(total_payment) AS good_loan_received_amt
FROM bank_loan_data
WHERE loan_status = 'Fully Paid' 
OR loan_status = 'Current';


-----------------------------------------------------------------------------------------------------------------------
-- Bad Loan Issued
-----------------------------------------------------------------------------------------------------------------------

-- 21. Bad loan application percentage
SELECT
	(COUNT(CASE WHEN loan_status = 'Charged Off' THEN id END) * 100)
 	/
	 COUNT(id) AS bad_loan_percentage
FROM bank_loan_data;


-- 22. Number of Bad Loan Applications
SELECT COUNT(id) AS num_of_bad_loans
FROM bank_loan_data
WHERE loan_status = 'Charged Off';


--  23. Bad Loan Funded Amount
SELECT SUM(loan_amount) AS bad_loan_funded_amt
FROM bank_loan_data
WHERE loan_status = 'Charged Off';


-- 24. Bad Loan Total Received Amount
SELECT SUM(total_payment) AS bad_loan_received_amt
FROM bank_loan_data
WHERE loan_status = 'Charged Off';


-----------------------------------------------------------------------------------------------------------------------
-- Loan Status Summary
-----------------------------------------------------------------------------------------------------------------------

-- 25. For each loan status, what is the loan count, total amount received, total funded amount, average interest rate, and average DTI?
SELECT
	loan_status,
	COUNT(id) AS Total_Loan_Applications,
	SUM(total_payment) AS Total_Amt_Received,
	SUM(loan_amount) AS Total_Funded_Amt,
	ROUND(AVG(int_rate * 100), 2) AS Int_Rate,
	ROUND(AVG(dti * 100), 2) AS DTI
FROM bank_loan_data
GROUP BY loan_status;


-----------------------------------------------------------------------------------------------------------------------
-- Monthly Overview
-----------------------------------------------------------------------------------------------------------------------

-- 26. For each month, what are the total loan applications, total funded amount and total amount received?
SELECT EXTRACT(MONTH FROM issue_date) AS Month_Number,
	to_char(issue_date, 'Month') AS Month_Name,
	COUNT(id) AS Total_Loan_Applications,
	SUM(total_payment) AS mtd_total_amt_received,
	SUM(loan_amount) AS mtd_total_amt_funded
FROM bank_loan_data
GROUP BY Month_Number, Month_Name
ORDER BY Month_Number;


-----------------------------------------------------------------------------------------------------------------------
-- State Overview
-----------------------------------------------------------------------------------------------------------------------

-- 27. For each state, how many loan applications were received, and what are the total funded and total received amounts?
SELECT address_state,
	COUNT(id) AS Total_Loan_applications,
	SUM(loan_amount) as total_funded_amt,
	SUM(total_payment) AS total_recieved_amt
FROM bank_loan_data
GROUP BY address_state
ORDER BY COUNT(id) DESC;


-----------------------------------------------------------------------------------------------------------------------
-- Term Overview
-----------------------------------------------------------------------------------------------------------------------

-- 28. By loan term, what are the total applications, funded amount, and collected amount?
SELECT term,
	COUNT(id) AS total_loan_applications,
	SUM(loan_amount) AS total_funded_amt,
	SUM(total_payment) AS total_recieved_amt
FROM bank_loan_data
GROUP BY term
ORDER BY term DESC;


-----------------------------------------------------------------------------------------------------------------------
-- Employee Length Overview
-----------------------------------------------------------------------------------------------------------------------

-- 29. For each employee length category, how many loan applications were submitted and what are the total funded and collected amounts?
SELECT emp_length,
	COUNT(id) AS total_loan_applications,
	SUM(loan_amount) AS total_funded_amt,
	SUM(total_payment) AS Total_Recieved_Amount
FROM bank_loan_data
GROUP BY emp_length
ORDER BY COUNT(id) DESC;


-----------------------------------------------------------------------------------------------------------------------
-- Loan Purpose Analysis
-----------------------------------------------------------------------------------------------------------------------

-- 30. For each loan purpose, what are the total applications, funded amount, and collected amount?
SELECT purpose,
	COUNT(id) AS total_loan_applications,
	SUM(loan_amount) AS total_funded_amt,
	SUM(total_payment) AS total_recieved_amt
FROM bank_loan_data
GROUP BY purpose
ORDER BY COUNT(id) DESC;


-----------------------------------------------------------------------------------------------------------------------
-- Home Ownership Analysis
-----------------------------------------------------------------------------------------------------------------------

-- 31. How do loan applications, funded amounts, and received amounts vary across home ownership categories?
SELECT home_ownership,
	COUNT(id) AS total_loan_applications,
	SUM(loan_amount) AS total_funded_amt,
	SUM(total_payment) AS total_recieved_amt
FROM bank_loan_data
GROUP BY home_ownership
ORDER BY COUNT(id) DESC;

