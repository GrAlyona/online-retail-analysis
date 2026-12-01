SELECT
    strftime('%w', InvoiceDate) AS weekday_num,
    CASE strftime('%w', InvoiceDate)
        WHEN '0' THEN 'Sunday'
        WHEN '1' THEN 'Monday'
        WHEN '2' THEN 'Tuesday'
        WHEN '3' THEN 'Wednesday'
        WHEN '4' THEN 'Thursday'
        WHEN '5' THEN 'Friday'
        WHEN '6' THEN 'Saturday'
    END AS weekday,
    COUNT(DISTINCT InvoiceNo) AS unique_orders,
    ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue
FROM Online_Retail
WHERE Quantity > 0
  AND UnitPrice > 0
  AND InvoiceNo NOT LIKE 'C%'
GROUP BY strftime('%w', InvoiceDate)
ORDER BY weekday_num;




SELECT
    strftime('%w', InvoiceDate) AS weekday_num,
    COUNT(*) AS total_rows,
    SUM(
        CASE
            WHEN Quantity > 0
             AND UnitPrice > 0
             AND InvoiceNo NOT LIKE 'C%'
            THEN 1
            ELSE 0
        END
    ) AS valid_sales_rows
FROM Online_Retail
GROUP BY strftime('%w', InvoiceDate)
ORDER BY weekday_num;