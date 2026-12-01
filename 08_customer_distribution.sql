WITH customer_orders AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS unique_orders
    FROM Online_Retail
    WHERE Quantity > 0
      AND UnitPrice > 0
      AND InvoiceNo NOT LIKE 'C%'
      AND CustomerID IS NOT NULL
    GROUP BY CustomerID
)
SELECT
    CASE
        WHEN unique_orders = 1 THEN '1 order'
        WHEN unique_orders BETWEEN 2 AND 5 THEN '2-5 orders'
        WHEN unique_orders BETWEEN 6 AND 10 THEN '6-10 orders'
        ELSE 'More than 10 orders'
    END AS order_group,
    COUNT(*) AS customers
FROM customer_orders
GROUP BY
    CASE
        WHEN unique_orders = 1 THEN '1 order'
        WHEN unique_orders BETWEEN 2 AND 5 THEN '2-5 orders'
        WHEN unique_orders BETWEEN 6 AND 10 THEN '6-10 orders'
        ELSE 'More than 10 orders'
    END
ORDER BY MIN(unique_orders);


SELECT
    strftime('%Y-%m', InvoiceDate) AS sales_month,
    COUNT(DISTINCT CustomerID) AS unique_customers,
    COUNT(DISTINCT InvoiceNo) AS unique_orders,
    ROUND(SUM(Quantity * UnitPrice), 2) AS monthly_revenue
FROM Online_Retail
WHERE Quantity > 0
  AND UnitPrice > 0
  AND InvoiceNo NOT LIKE 'C%'
  AND CustomerID IS NOT NULL
GROUP BY strftime('%Y-%m', InvoiceDate)
ORDER BY sales_month;



WITH all_customers AS (
    SELECT DISTINCT CustomerID
    FROM Online_Retail
    WHERE CustomerID IS NOT NULL
),
sales_customers AS (
    SELECT DISTINCT CustomerID
    FROM Online_Retail
    WHERE Quantity > 0
      AND UnitPrice > 0
      AND InvoiceNo NOT LIKE 'C%'
      AND CustomerID IS NOT NULL
)
SELECT
    (SELECT COUNT(*) FROM all_customers) AS all_customers,
    (SELECT COUNT(*) FROM sales_customers) AS sales_customers,
    (
        SELECT COUNT(*)
        FROM all_customers a
        WHERE NOT EXISTS (
            SELECT 1
            FROM sales_customers s
            WHERE s.CustomerID = a.CustomerID
        )
    ) AS customers_without_valid_sales;