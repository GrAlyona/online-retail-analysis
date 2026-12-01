SELECT
    COUNT(*) AS total_rows,
    SUM(CASE
        WHEN InvoiceNo LIKE 'C%' THEN 1
        ELSE 0
    END) AS cancellation_rows,
    COUNT(DISTINCT CASE
        WHEN InvoiceNo LIKE 'C%' THEN InvoiceNo
    END) AS cancellation_invoices
FROM Online_Retail;


SELECT
    SUM(Quantity * UnitPrice) AS total_revenue,
    SUM(Quantity) AS units_sold,
    COUNT(DISTINCT InvoiceNo) AS unique_orders
FROM Online_Retail
WHERE Quantity > 0
  AND UnitPrice > 0
  AND InvoiceNo NOT LIKE 'C%';