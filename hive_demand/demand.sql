-- Typed out from the report screenshots; not the original script.

SELECT StockCode, SUM(Quantity) AS total_quantity
FROM online_retail
GROUP BY StockCode
ORDER BY total_quantity DESC
LIMIT 20;

CREATE TEMPORARY MACRO classify_demand(quantity BIGINT)
CASE
  WHEN quantity IS NULL THEN 'Unknown'
  WHEN quantity >= 10000 THEN 'High'
  WHEN quantity >= 2000 THEN 'Medium'
  ELSE 'Low'
END;
