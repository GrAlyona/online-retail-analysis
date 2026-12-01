SELECT
    strftime('%Y', InvoiceDate) AS sales_year,
    strftime('%m', InvoiceDate) AS sales_month,
    SUM(Quantity * UnitPrice) AS monthly_revenue,
    COUNT(DISTINCT InvoiceNo) AS unique_orders
FROM Online_Retail
WHERE Quantity > 0
  AND UnitPrice > 0
  AND InvoiceNo NOT LIKE 'C%'
GROUP BY
    strftime('%Y', InvoiceDate),
    strftime('%m', InvoiceDate)
ORDER BY
    sales_year,
    sales_month;



WITH monthly_sales AS (
    SELECT
        strftime('%Y-%m', InvoiceDate) AS sales_month,
        SUM(Quantity * UnitPrice) AS monthly_revenue
    FROM Online_Retail
    WHERE Quantity > 0
      AND UnitPrice > 0
      AND InvoiceNo NOT LIKE 'C%'
    GROUP BY strftime('%Y-%m', InvoiceDate)
)
SELECT
    sales_month,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    ROUND(
        LAG(monthly_revenue) OVER (ORDER BY sales_month),
        2
    ) AS previous_month_revenue,
    ROUND(
        (
            monthly_revenue
            - LAG(monthly_revenue) OVER (ORDER BY sales_month)
        ) * 100.0
        / LAG(monthly_revenue) OVER (ORDER BY sales_month),
        2
    ) AS revenue_change_pct
FROM monthly_sales
ORDER BY sales_month;


WITH monthly_sales AS (
    SELECT
        strftime('%Y-%m', InvoiceDate) AS sales_month,
        SUM(Quantity * UnitPrice) AS monthly_revenue,
        COUNT(DISTINCT InvoiceNo) AS unique_orders
    FROM Online_Retail
    WHERE Quantity > 0
      AND UnitPrice > 0
      AND InvoiceNo NOT LIKE 'C%'
    GROUP BY strftime('%Y-%m', InvoiceDate)
)
SELECT
    sales_month,
    ROUND(monthly_revenue, 2) AS monthly_revenue,
    unique_orders,
    ROUND(
        monthly_revenue / unique_orders,
        2
    ) AS avg_revenue_per_order
FROM monthly_sales
ORDER BY sales_month;

