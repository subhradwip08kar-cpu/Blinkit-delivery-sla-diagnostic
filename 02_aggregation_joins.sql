
---(a)

-- <=10 ---- 79.01%
SELECT
    ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2)
    AS overall_compliance_pct
FROM orders;

--<10 ---- 57.75%
SELECT
    ROUND(
      COUNT(*) * 100.0 /(SELECT COUNT(delivery_minutes) FROM orders),2
    ) AS strict_compliance_pct
FROM orders
WHERE delivery_minutes < 10;


---(b)

--Compliance by city
SELECT
    ds.city,
    ROUND(
        SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes),2
    ) AS compliance_pct
FROM orders AS o
INNER JOIN dark_stores AS ds
    ON o.store_id = ds.store_id
GROUP BY ds.city
ORDER BY compliance_pct DESC;

-- Compliance by cluster
SELECT
    ds.cluster,
    ROUND(
        SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes),2
    ) AS compliance_pct
FROM orders AS o
INNER JOIN dark_stores AS ds
    ON o.store_id = ds.store_id
GROUP BY ds.cluster
ORDER BY compliance_pct DESC;


---(c)
--Compiance by hour band
SELECT
    h.band,
    ROUND(
        SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes),2
    ) AS compliance_pct
FROM orders AS o
INNER JOIN hour_bands AS h
    ON STRFTIME('%H', o.order_ts) = h.hour_text
GROUP BY h.band
ORDER BY compliance_pct DESC;

---(d)
--Compiance by category
SELECT
    category,
    COUNT(*) AS delivered_orders,
    ROUND(
        SUM(within_sla) * 100.0 / COUNT(*),
        2
    ) AS compliance_pct
FROM orders
WHERE status = 'Delivered'
GROUP BY category
HAVING COUNT(*) > 1000
ORDER BY compliance_pct ASC;


---(e)
--Orders handled by all stores 
SELECT
    ds.store_name,
    ds.city,
    ds.cluster,
    COUNT(o.order_id) AS orders_handled
FROM dark_stores AS ds
LEFT JOIN orders AS o
    ON ds.store_id = o.store_id
GROUP BY
    ds.store_id,
    ds.store_name,
    ds.city,
    ds.cluster
ORDER BY orders_handled ASC;

