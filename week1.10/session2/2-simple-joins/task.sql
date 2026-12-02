-- How many loyalty account holders are there in each tier? Show the tier and the count.
SELECT tier,COUNT(*) AS tier_account
FROM loyalty_accounts
GROUP BY tier;

-- Show each order's ID next to the name of the restaurant it came from.
SELECT r.name,o.order_id 
FROM orders AS o JOIN restaurants AS r ON o.restaurant_id=r.restaurant_id
ORDER BY r.name;

-- Show each menu item's name next to its restaurant's name.
SELECT r.name AS restaurant_name,m.name AS menu_name
FROM menu_items AS m
JOIN restaurants AS r ON m.restaurant_id=r.restaurant_id
ORDER BY r.name;

-- Show each loyalty account's tier next to the customer's name.
SELECT c.name,lo.tier
FROM loyalty_accounts AS lo JOIN customers AS c ON lo.customer_id=c.customer_id
ORDER BY c.name;

-- List all orders from Italian restaurants, newest first.
SELECT o.*
FROM orders AS o JOIN restaurants AS r ON o.restaurant_id=r.restaurant_id
WHERE r.cuisine='Italian'
ORDER BY o.order_time DESC;

-- Show every reward transaction with the reward's name instead of its ID.
SELECT lt.order_id,r.name
FROM reward_transactions AS lt 
JOIN rewards AS r on lt.reward_id=r.reward_id;

-- How many menu items does each restaurant offer? Show the restaurant's name.
SELECT r.name,COUNT(*) AS menu_items
FROM menu_items AS mi
JOIN restaurants AS r ON mi.restaurant_id=r.restaurant_id
GROUP BY r.restaurant_id;

-- How many orders has each driver delivered? Show the driver's name, busiest first.
SELECT d.name,COUNT(o.order_id) AS order_count
FROM orders AS o 
JOIN drivers AS d ON o.driver_id=d.driver_id
GROUP BY d.driver_id
ORDER BY order_count DESC;

-- Which reward has been used the most? Show its name.
SELECT r.name,COUNT(*) AS times
FROM reward_transactions AS lt 
JOIN rewards AS r ON lt.reward_id=r.reward_id
GROUP BY r.reward_id
ORDER BY times DESC;

-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.
SELECT r.name, ROUND(AVG(rv.rating), 1) AS average_rating
FROM restaurants AS r
JOIN orders AS o ON o.restaurant_id = r.restaurant_id
JOIN reviews AS rv ON rv.order_id = o.order_id
GROUP BY r.restaurant_id
ORDER BY average_rating;
