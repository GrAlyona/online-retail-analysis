WITH customer_rfm AS (
    SELECT
        CustomerID,
        CAST(
            julianday('2011-12-10') -
            julianday(MAX(InvoiceDate))
            AS INTEGER
        ) AS recency_days,
        COUNT(DISTINCT InvoiceNo) AS frequency,
        SUM(Quantity * UnitPrice) AS monetary
    FROM Online_Retail
    WHERE Quantity > 0
      AND UnitPrice > 0
      AND InvoiceNo NOT LIKE 'C%'
      AND CustomerID IS NOT NULL
    GROUP BY CustomerID
)
SELECT
    CustomerID,
    recency_days,
    frequency,
    ROUND(monetary, 2) AS monetary
FROM customer_rfm
ORDER BY monetary DESC
LIMIT 10;