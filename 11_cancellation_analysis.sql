SELECT
    StockCode,
    Description,
    COUNT(DISTINCT InvoiceNo) AS cancellation_invoices,
    COUNT(*) AS cancellation_rows,
    SUM(ABS(Quantity)) AS cancelled_units
FROM Online_Retail
WHERE InvoiceNo LIKE 'C%'
  AND Quantity < 0
  AND Description IS NOT NULL
GROUP BY StockCode, Description
ORDER BY cancelled_units DESC
LIMIT 10;


SELECT
    strftime('%Y-%m', InvoiceDate) AS cancellation_month,
    COUNT(DISTINCT InvoiceNo) AS cancellation_invoices,
    COUNT(*) AS cancellation_rows,
    SUM(ABS(Quantity)) AS cancelled_units
FROM Online_Retail
WHERE InvoiceNo LIKE 'C%'
  AND Quantity < 0
GROUP BY strftime('%Y-%m', InvoiceDate)
ORDER BY cancellation_month;