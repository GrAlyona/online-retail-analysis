SELECT
    COUNT(*) AS total_rows,
    MIN(InvoiceDate) AS first_date,
    MAX(InvoiceDate) AS last_date,
    COUNT(DISTINCT InvoiceNo) AS unique_invoices,
    COUNT(DISTINCT CustomerID) AS unique_customers
FROM Online_Retail;