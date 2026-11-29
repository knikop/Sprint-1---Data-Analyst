-- Duplicate order lines on the business key (catches near-duplicates, not just exact ones)
SELECT order_id, item_seq, COUNT(*) AS copies, COUNT(DISTINCT unit_price) AS distinct_prices
FROM laurier_raw.order_items
GROUP BY 1, 2 HAVING COUNT(*) > 1
ORDER BY distinct_prices DESC, copies DESC;

-- Orders with no payment row, by status
WITH o AS (SELECT DISTINCT * FROM laurier_raw.orders)
SELECT o.order_status, COUNT(*) AS orders_without_payment
FROM o LEFT JOIN (SELECT DISTINCT order_id FROM laurier_raw.payments) p USING (order_id)
WHERE p.order_id IS NULL
GROUP BY 1 ORDER BY 2 DESC;

-- Cancellation rate by approval delay
WITH o AS (SELECT DISTINCT * FROM laurier_raw.orders)
SELECT CASE WHEN order_approved_ts IS NULL THEN '9 not approved'
            WHEN order_approved_ts - order_purchase_ts <= INTERVAL '12 hours' THEN '1 <= 12 h'
            WHEN order_approved_ts - order_purchase_ts <= INTERVAL '24 hours' THEN '2 12-24 h'
            WHEN order_approved_ts - order_purchase_ts <= INTERVAL '48 hours' THEN '3 24-48 h'
            ELSE '4 > 48 h' END AS approval_bucket,
       COUNT(*) AS orders,
       ROUND(AVG((order_status IN ('canceled', 'unavailable'))::int), 3) AS cancel_rate
FROM o GROUP BY 1 ORDER BY 1;

-- City spelling variants
SELECT LOWER(TRIM(TRANSLATE(city, 'éèêëÉÈÊ', 'eeeeEEE'))) AS city_key,
       COUNT(DISTINCT city) AS spellings,
       STRING_AGG(DISTINCT '"' || city || '"', ', ') AS variants,
       COUNT(*) AS customers
FROM laurier_raw.customers
GROUP BY 1 HAVING COUNT(DISTINCT city) > 1
ORDER BY customers DESC;

-- Placeholder and impossible values
SELECT SUM((unit_price >= 99999)::int) AS price_placeholders,
       SUM((quantity = 0)::int)        AS zero_quantity,
       SUM((freight_value < 0)::int)   AS negative_freight
FROM laurier_raw.order_items;
