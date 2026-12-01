SELECT
    Country,
    ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue,
    COUNT(DISTINCT InvoiceNo) AS unique_orders,
    SUM(Quantity) AS units_sold
FROM Online_Retail
WHERE Quantity > 0
  AND UnitPrice > 0
  AND InvoiceNo NOT LIKE 'C%'
GROUP BY Country
ORDER BY total_revenue DESC;


SELECT
    Country,
    COUNT(DISTINCT InvoiceNo) AS unique_orders
FROM Online_Retail
WHERE Quantity > 0
  AND UnitPrice > 0
  AND InvoiceNo NOT LIKE 'C%'
GROUP BY Country
ORDER BY unique_orders DESC;


SELECT
    Country,
    ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue,
    COUNT(DISTINCT InvoiceNo) AS unique_orders,
    ROUND(
        SUM(Quantity * UnitPrice) * 1.0
        / COUNT(DISTINCT InvoiceNo),
        2
    ) AS avg_order_revenue
FROM Online_Retail
WHERE Quantity > 0
  AND UnitPrice > 0
  AND InvoiceNo NOT LIKE 'C%'
GROUP BY Country
ORDER BY avg_order_revenue DESC;



WITH country_sales AS (
    SELECT
        Country,
        SUM(Quantity * UnitPrice) AS country_revenue
    FROM Online_Retail
    WHERE Quantity > 0
      AND UnitPrice > 0
      AND InvoiceNo NOT LIKE 'C%'
    GROUP BY Country
)
SELECT
    Country,
    ROUND(country_revenue, 2) AS total_revenue,
    ROUND(
        country_revenue * 100.0
        / SUM(country_revenue) OVER (),
        2
    ) AS revenue_share_pct
FROM country_sales
ORDER BY revenue_share_pct DESC;