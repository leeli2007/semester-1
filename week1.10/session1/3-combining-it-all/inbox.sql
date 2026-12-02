-- Email 1:Average delivery fee
SELECT ROUND(AVG(delivery_fee),2) AS average_deliver_fee
FROM orders;

-- Email 2: Missing phone numbers
SELECT COUNT(*) AS without_phone
FROM customers
WHERE phone IS NULL;

-- Email 3: Cuisine type
SELECT cuisine,COUNT(*) AS cuisine_count
FROM restaurants
GROUP BY cuisine
ORDER BY cuisine_count DESC;

-- Email 4:  Orders without a driver
SELECT COUNT(*) AS without_driver
FROM orders
WHERE driver_id IS NULL;

-- Email 5: Restaurant had the most orders
SELECT restaurant_id, COUNT(*) AS order_count
FROM orders
GROUP BY restaurant_id
Order BY order_count DESC;

-- Email 6: Driver deliver most orders
SELECT driver_id,COUNT(*) AS order_count
FROM orders
WHERE driver_id IS NOT NULL
GROUP BY driver_id
ORDER BY order_count DESC;

-- Email 7: Star_ratings
SELECT rating,COUNT(*) AS star_rating
FROM reviews
GROUP BY rating
ORDER BY star_rating DESC;

-- Email 8: Popular cuisines more than 3 restaurants
SELECT cuisine,COUNT(*) AS restaurant_count
FROM restaurants
GROUP BY cuisine
HAVING restaurant_count>3
ORDER BY restaurant_count DESC;

-- Email 9: Restaurant without one menu item
SELECT restaurant_id,COUNT(*) AS items
FROM menu_items
GROUP BY restaurant_id
HAVING items<1;

SELECT restaurant_id,COUNT(*) AS item
FROM menu_items
GROUP BY restaurant_id
ORDER BY item ASC
LIMIT 1;

-- Email 10: Referrals more than one person
SELECT customer_id,referred_by,COUNT(*) AS customer_count
FROM customers
WHERE referred_by>1
ORDER BY referred_by DESC;

