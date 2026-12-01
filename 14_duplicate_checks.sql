SELECT
    InvoiceNo,
    StockCode,
    InvoiceDate,
    Quantity,
    UnitPrice,
    CustomerID,
    COUNT(*) AS duplicate_count
FROM Online_Retail
GROUP BY
    InvoiceNo,
    StockCode,
    InvoiceDate,
    Quantity,
    UnitPrice,
    CustomerID
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC
LIMIT 10;



WITH duplicate_groups AS (
    SELECT COUNT(*) AS copies
    FROM Online_Retail
    GROUP BY
        InvoiceNo,
        StockCode,
        Description,
        Quantity,
        InvoiceDate,
        UnitPrice,
        CustomerID,
        Country
    HAVING COUNT(*) > 1
)
SELECT
    (SELECT COUNT(*) FROM Online_Retail) AS total_rows,
    (SELECT SUM(copies) FROM duplicate_groups) AS rows_in_duplicate_groups,
    (SELECT SUM(copies - 1) FROM duplicate_groups) AS extra_duplicate_rows,
    (SELECT COUNT(*) FROM duplicate_groups) AS duplicate_groups;