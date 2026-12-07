-- To un-comment the later tasks remove /* and */.


-- 1
SELECT restaurant_id, r.name
FROM orders o
JOIN restaurants r
  ON o.restaurant_id = r.restaurant_id;


-- 2
/*
SELECT o.order_id, d.name
FROM orders o
JOIN drivers d
  ON o.customer_id = d.driver_id;
  */

SELECT o.order_id, d.name
FROM orders AS o
JOIN drivers AS d
  ON o.driver_id = d.driver_id;

-- 3
/*
SELECT o.order_id, c.name
FROM orders o
JOIN customers c;
*/

SELECT o.order_id, c.name
FROM orders AS o
JOIN customers AS c
  ON o.customer_id = c.customer_id;


-- 4
/*
SELECT o.order_id, m.name
FROM orders o
JOIN menu_items m
  ON o.order_id = m.item_id;
  */

SELECT o.order_id, m.name
FROM orders AS o
JOIN order_items AS oi
  ON o.order_id = oi.order_id
JOIN menu_items AS m
  ON oi.item_id = m.item_id;

-- 5
/*
SELECT r.name, COUNT(*)
FROM orders o
JOIN restaurants r
  ON o.restaurant_id = r.restaurant_id;
  */

SELECT r.name, COUNT(o.order_id) AS order_count
FROM orders AS o
JOIN restaurants AS r
  ON o.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_id, r.name
ORDER BY order_count DESC, r.name;

