-- Typed out from the report screenshots; not the original script.

INSERT INTO telco_churn_clean
SELECT customerID, gender,
  CASE WHEN SeniorCitizen = 1 THEN TRUE ELSE FALSE END,
  CASE WHEN Partner = 'Yes' THEN TRUE ELSE FALSE END,
  CASE WHEN Dependents = 'Yes' THEN TRUE ELSE FALSE END,
  tenure,
  CASE WHEN PhoneService = 'Yes' THEN TRUE ELSE FALSE END,
  MultipleLines, InternetService, OnlineSecurity, OnlineBackup, DeviceProtection, TechSupport, StreamingTV, StreamingMovies, Contract,
  CASE WHEN PaperlessBilling = 'Yes' THEN TRUE ELSE FALSE END,
  PaymentMethod, MonthlyCharges,
  CASE WHEN TRIM(TotalCharges) = '' OR TotalCharges IS NULL THEN 0
       ELSE CAST(TRIM(TotalCharges) AS NUMERIC(10,2)) END,
  CASE WHEN Churn = 'Yes' THEN TRUE ELSE FALSE END,
  CURRENT_TIMESTAMP
FROM telco_churn_staging
WHERE customerID IS NOT NULL;
