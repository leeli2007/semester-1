-- 1.How many restaurants are there of each cuisine?
SELECT cuisine, COUNT(*) AS restaurant
FROM restaurants
GROUP BY cuisine
ORDER BY restaurant_count DESC, cuisine;

-- 2.How many menu items does each restaurant offer? Show restaurant_id and the count.
SELECT restaurant_id, COUNT(*) AS menu_item
FROM menu_items
GROUP BY restaurant_id
ORDER BY restaurant_id;

-- 3.What is the average menu item price at each restaurant?
SELECT restaurant_id, ROUND(AVG(price), 2) AS average_menu_item_price
FROM menu_items
GROUP BY restaurant_id
ORDER BY restaurant_id;

-- 4.Which restaurant offers the most menu items?
SELECT restaurant_id, COUNT(*) AS total
FROM menu_items
GROUP BY restaurant_id
ORDER BY total DESC
LIMIT 1;

-- 5.How many orders are there of each status?
SELECT status, COUNT(*) AS order_count
FROM orders
GROUP BY status
ORDER BY order_count DESC;

-- 6.How many orders has each driver delivered? Look at the first row of the results: what does a NULL driver_id
SELECT driver_id,COUNT(*) AS order_count
FROM orders
WHERE driver_id IS NOT NULL
GROUP BY driver_id;

-- 7.SELECT restaurant_id, COUNT(*), COUNT(driver_id) FROM orders GROUP BY restaurant_id; What does the difference between the two counts tell you on each row?
SELECT restaurant_id,
       COUNT(*) AS all_orders,
       COUNT(driver_id) AS orders_with_driver
FROM orders
GROUP BY restaurant_id
ORDER BY restaurant_id;

-- 8.A colleague wants the number of restaurants per cuisine, with the restaurant names. They run SELECT
-- cuisine, name, COUNT(*) FROM restaurants GROUP BY cuisine; It runs without an error, but the name
-- column is misleading. Why? How could you make this work the way they want?
SELECT cuisine,
       GROUP_CONCAT(name, ', ') AS restaurant_names,
       COUNT(*) AS restaurant_count
FROM restaurants
GROUP BY cuisine
ORDER BY cuisine;

-- 9.How many vegetarian items does each restaurant offer? Show the restaurants with the most first.
SELECT restaurant_id,COUNT(*) 
    AS vegetarian_item_count
FROM menu_items
WHERE is_vegetarian = 1
GROUP BY restaurant_id
ORDER BY vegetarian_item_count DESC, restaurant_id;

-- 10.The database diagram says an order has 0..1 reviews. Write a query which proves this.
SELECT order_id, COUNT(*) AS review_count
FROM reviews
GROUP BY order_id
ORDER BY review_count DESC
LIMIT 1;