-- Task 5(a): Daily compliance

SELECT
    order_date,
    COUNT(*) AS delivered_orders,
    ROUND(
        SUM(within_sla) * 100.0 / COUNT(*),
        2
    ) AS compliance_pct
FROM orders
WHERE status = 'Delivered'
GROUP BY order_date
ORDER BY order_date;


-- Task 5(b): First 7 days vs last 7 days

SELECT
    ROUND(
        SUM(
            CASE
                WHEN order_date BETWEEN '2026-10-05' AND '2026-10-11'
                THEN within_sla
                ELSE 0
            END
        ) * 100.0 /
        SUM(
            CASE
                WHEN order_date BETWEEN '2026-10-05' AND '2026-10-11'
                THEN 1
                ELSE 0
            END
        ),
        2
    ) AS first_7_days_pct,

    ROUND(
        SUM(
            CASE
                WHEN order_date BETWEEN '2026-10-26' AND '2026-11-01'
                THEN within_sla
                ELSE 0
            END
        ) * 100.0 /
        SUM(
            CASE
                WHEN order_date BETWEEN '2026-10-26' AND '2026-11-01'
                THEN 1
                ELSE 0
            END
        ),
        2
    ) AS last_7_days_pct

FROM orders
WHERE status = 'Delivered'
  AND order_date BETWEEN '2026-10-05' AND '2026-11-01';


