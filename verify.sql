-- Database Verification

-- 1. Check total number of orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- 2. Check total number of dark stores
SELECT COUNT(*) AS total_dark_stores
FROM dark_stores;

-- 3. Check total number of hour bands
SELECT COUNT(*) AS total_hour_bands
FROM hour_bands;

-- 4. Count orders by status
SELECT
    status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY status
ORDER BY status;


/*
Verification Results:
1. Total orders: 6000
2. Total dark stores: 13
3. Total hour bands: 17
4. (a)Delivered orders: 5616
   (b)Cancelled orders: 384
*/
