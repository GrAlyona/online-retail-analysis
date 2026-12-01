SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
FROM Online_Retail
WHERE StockCode = '23843'
ORDER BY InvoiceDate, InvoiceNo;