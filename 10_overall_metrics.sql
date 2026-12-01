SELECT
    ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue,
    SUM(Quantity) AS units_sold,
    COUNT(DISTINCT InvoiceNo) AS unique_orders,
    COUNT(DISTINCT CustomerID) AS unique_customers,
    ROUND(
        SUM(Quantity * UnitPrice) * 1.0
        / COUNT(DISTINCT InvoiceNo),
        2
    ) AS avg_order_revenue
FROM Online_Retail
WHERE Quantity > 0
  AND UnitPrice > 0
  AND InvoiceNo NOT LIKE 'C%';




   WITH customer_orders AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS order_count
    FROM Online_Retail
    WHERE Quantity > 0
      AND UnitPrice > 0
      AND InvoiceNo NOT LIKE 'C%'
      AND CustomerID IS NOT NULL
    GROUP BY CustomerID
)
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END)
        AS repeat_customers,
    ROUND(
        SUM(CASE WHEN order_count > 1 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS repeat_customer_pct
FROM customer_orders;



 SELECT
    ROUND(SUM(
        CASE
            WHEN Quantity > 0
             AND UnitPrice > 0
             AND InvoiceNo NOT LIKE 'C%'
            THEN Quantity * UnitPrice
            ELSE 0
        END
    ), 2) AS gross_sales_revenue,

    ROUND(SUM(
        CASE
            WHEN InvoiceNo LIKE 'C%'
             AND Quantity < 0
             AND UnitPrice > 0
            THEN ABS(Quantity * UnitPrice)
            ELSE 0
        END
    ), 2) AS cancellation_amount,

    ROUND(SUM(
        CASE
            WHEN Quantity > 0
             AND UnitPrice > 0
             AND InvoiceNo NOT LIKE 'C%'
            THEN Quantity * UnitPrice
            WHEN InvoiceNo LIKE 'C%'
             AND Quantity < 0
             AND UnitPrice > 0
            THEN Quantity * UnitPrice
            ELSE 0
        END
    ), 2) AS revenue_after_cancellations
FROM Online_Retail;