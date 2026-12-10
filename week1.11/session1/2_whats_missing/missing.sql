-- Email 1: Dishes nobody orders
SELECT
    mi.item_id,
    mi.name AS menu_item,
    mi.restaurant_id
FROM menu_items AS mi
LEFT JOIN order_items AS oi
    ON oi.item_id = mi.item_id
WHERE oi.item_id IS NULL
ORDER BY mi.restaurant_id;

-- Email 2: Review reminders
SELECT
    o.order_id,
    o.customer_id
FROM orders AS o
LEFT JOIN reviews AS r
    ON r.order_id = o.order_id
WHERE r.review_id IS NULL;

-- Email 3: Eat Points invitations
SELECT
    c.name,
    c.email
FROM customers AS c
LEFT JOIN loyalty_accounts AS la
    ON la.customer_id = c.customer_id
WHERE la.account_id IS NULL
ORDER BY c.name;

-- Email 4: Orders per restaurant
SELECT
    r.restaurant_id,
    r.name AS restaurant,
    COUNT(o.order_id) AS order_count
FROM restaurants AS r
LEFT JOIN orders AS o
    ON o.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_id
ORDER BY order_count DESC;

-- Email 5: Menu items per restaurant
SELECT
    r.restaurant_id,
    r.name AS restaurant,
    COUNT(mi.item_id) AS menu_item_count
FROM restaurants AS r
LEFT JOIN menu_items AS mi
    ON mi.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_id
ORDER BY menu_item_count ASC;

-- Email 6: Who referred whom?
SELECT
    c.name AS customer,
    referrer.name AS referred_by
FROM customers AS c
LEFT JOIN customers AS referrer
    ON c.referred_by = referrer.customer_id
ORDER BY c.name;

-- Email 7: Delivered orders per driver
SELECT
    d.driver_id,
    d.name AS driver,
    COUNT(o.order_id) AS delivered_count
FROM drivers AS d
LEFT JOIN orders AS o
    ON o.driver_id = d.driver_id
   AND o.status = 'delivered'
GROUP BY d.driver_id
ORDER BY delivered_count ASC;

-- Email 8: Restaurants nobody has reviewed
SELECT
    r.restaurant_id,
    r.name AS restaurant,
    COUNT(rv.review_id) AS review_count
FROM restaurants AS r
LEFT JOIN orders AS o
    ON o.restaurant_id = r.restaurant_id
LEFT JOIN reviews AS rv
    ON rv.order_id = o.order_id
GROUP BY r.restaurant_id
HAVING review_count = 0
ORDER BY r.name;

-- Email 9: Gold customers who have never used a reward
SELECT
    c.name,
    COUNT(rt.reward_id) AS rewards_used
FROM customers AS c
JOIN loyalty_accounts AS la
    ON la.customer_id = c.customer_id
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id
LEFT JOIN reward_transactions AS rt
    ON rt.order_id = o.order_id
WHERE la.tier = 'gold'
GROUP BY c.customer_id
HAVING COUNT(rt.reward_id) = 0
ORDER BY c.name;