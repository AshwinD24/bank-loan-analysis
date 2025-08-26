-- CREATE DATABASE bank_loan_db;
-- USE bank_loan_db;


-- CREATE TABLE bank_loan (
--  Loan_ID VARCHAR(20) PRIMARY KEY,
--  Gender VARCHAR(10),
--  Married VARCHAR(5),
--  Dependents VARCHAR(5),
--  Education VARCHAR(20),
--  Self_Employed VARCHAR(5),
--  ApplicantIncome INT,
--  CoapplicantIncome INT,
--  LoanAmount INT,
--  Loan_Amount_Term INT,
--  Credit_History TINYINT,
--  Property_Area VARCHAR(20)
-- );

#1. Total applicants
#SELECT COUNT(*) AS total_applicants FROM bank_loan_clean;


#2 average loan amount
#SELECT AVG(LoanAmount) AS avg_loan FROM bank_loan_clean;

#3. Applicants by Gender
# SELECT Gender, COUNT(*) AS total FROM bank_loan_clean GROUP BY Gender;

-- #4. Average loan by Education
 -- SELECT Education, AVG(LoanAmount) AS avg_loan FROM bank_loan_clean GROUP BY Education;

-- #5. Loan distribution by Property Area
-- SELECT Property_Area, COUNT(*) AS total, AVG(LoanAmount) AS avg_loan
--  FROM bank_loan_clean
--  GROUP BY Property_Area;

-- #6. Income bands (Low/Mid/High) vs Loan
-- SELECT
--   CASE 
--     WHEN ApplicantIncome < 3000 THEN 'Low'
--     WHEN ApplicantIncome BETWEEN 3000 AND 6000 THEN 'Mid'
--     ELSE 'High'
--   END AS income_band,
--   COUNT(*) AS applicants,
--   AVG(LoanAmount) AS avg_loan
-- FROM bank_loan_clean
-- GROUP BY income_band;

-- #7. Married vs Unmarried average loan
-- SELECT Married, AVG(LoanAmount) AS avg_loan, COUNT(*) AS total
-- FROM bank_loan_clean
-- GROUP BY Married;

-- #8. Credit history segmentation
-- SELECT Credit_History, COUNT(*) AS applicants, AVG(LoanAmount) AS avg_loan
-- FROM bank_loan_clean
-- GROUP BY Credit_History;


