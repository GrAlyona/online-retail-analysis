SELECT
    SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END)
        AS missing_customer_id,
    SUM(CASE WHEN Description IS NULL THEN 1 ELSE 0 END)
        AS missing_description,
    SUM(CASE WHEN Quantity <= 0 THEN 1 ELSE 0 END)
        AS nonpositive_quantity,
    SUM(CASE WHEN UnitPrice <= 0 THEN 1 ELSE 0 END)
        AS nonpositive_price
FROM Online_Retail;


SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID
FROM Online_Retail
WHERE Quantity <= 0
   OR UnitPrice <= 0
LIMIT 20;




SELECT
    CASE
        WHEN InvoiceNo LIKE 'C%' THEN 'C invoice'
        ELSE 'Regular invoice'
    END AS invoice_type,
    COUNT(*) AS total_rows,
    SUM(CASE
        WHEN Quantity < 0 THEN 1
        ELSE 0
    END) AS negative_quantity_rows,
    SUM(CASE
        WHEN Quantity = 0 THEN 1
        ELSE 0
    END) AS zero_quantity_rows
FROM Online_Retail
GROUP BY
    CASE
        WHEN InvoiceNo LIKE 'C%' THEN 'C invoice'
        ELSE 'Regular invoice'
    END;




SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID
FROM Online_Retail
WHERE Quantity < 0
  AND InvoiceNo NOT LIKE 'C%'
LIMIT 20;



SELECT
    COUNT(*) AS total_rows,
    SUM(CASE
        WHEN Quantity > 0
         AND UnitPrice > 0
         AND InvoiceNo NOT LIKE 'C%'
        THEN 1
        ELSE 0
    END) AS candidate_sales_rows,
    SUM(CASE
        WHEN Quantity <= 0
          OR UnitPrice <= 0
          OR InvoiceNo LIKE 'C%'
        THEN 1
        ELSE 0
    END) AS excluded_by_initial_filter
FROM Online_Retail;