# risk-intelligence-showcase
End-to-end credit risk intelligence analysis using SQL, Python and Excel; showcasing feature engineering, normalization and business reporting
This project showcases an end-to-end workflow for credit risk analysis, designed to highlight the skillset of a Risk Intelligence Analyst. Using a credit dataset, the pipeline demonstrates how raw financial data can be structured, transformed, and communicated for business decision-making
This dataset is synthetic and for educational purposes only  
It is not real customer data and should not be used for production or commercial decision-making.  

-- Select all high-risk loans
SELECT Age, Sex, Credit_amount, Duration, Risk_category
FROM german_sql
WHERE Risk_category = 'High Risk';

-- Average credit amount by age group
SELECT age_group, AVG(Credit_amount) AS avg_credit
FROM german_sql
GROUP BY age_group
ORDER BY avg_credit DESC;

