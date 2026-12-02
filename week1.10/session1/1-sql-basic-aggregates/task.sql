-- 1. How many restaurants does Leeds Eats have?
SELECT COUNT(*) AS restaurant_count FROM restaurants;

-- 2. What is the most expensive menu item's price? And the cheapest?
SELECT MAX(price) AS expensive,
       MIN(price) AS cheap
FROM menu_items;

-- 3. What is the average rating of an order? Round it to 2 decimal places
-- and name the column sensibly.
SELECT ROUND(AVG(rating), 2) AS average_rating
FROM reviews;

-- 4. How many menu items are vegetarian?
SELECT COUNT(*) AS vegetarian_item
FROM menu_items
WHERE is_vegetarian=1;

-- 5. What is the total of all delivery fees Leeds Eats has charged?
SELECT ROUND(SUM(delivery_fee), 2) AS delivery_fees
FROM orders
WHERE status='placed';

-- 6. How many orders were placed in November 2026?
SELECT COUNT(*) AS november_2026_order_count
FROM orders
WHERE order_time >= '2026-11-01'
  AND order_time <  '2026-12-01';

-- 7. SELECT COUNT(*), COUNT(phone) FROM customers; Will the two
-- numbers be the same? What does the difference tell you?
SELECT COUNT(*) AS total,
       COUNT(phone) AS phone
FROM customers;

-- 8. Stretch: How many different cuisines are there? (Hint: DISTINCT)
SELECT COUNT(DISTINCT cuisine) AS distinct_cuisine
FROM restaurants;