-- Email 1: Dishes nobody orders
SELECT item_id, name, restaurant_id
FROM menu_items
WHERE item_id NOT IN (
    SELECT item_id
    FROM order_items
    WHERE item_id IS NOT NULL
);

-- Email 2: Review reminders
SELECT order_id, customer_id
FROM orders
WHERE order_id NOT IN (
    SELECT order_id
    FROM reviews
    WHERE order_id IS NOT NULL
);

-- Email 3: Eat Points invitations
SELECT name, email
FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM loyalty_accounts
    WHERE customer_id IS NOT NULL
)
ORDER BY name;

-- Email 4: Orders per restaurant
SELECT restaurant_id, name AS restaurant,
    (
        SELECT COUNT(order_id)
        FROM orders
        WHERE orders.restaurant_id = restaurants.restaurant_id
    ) AS order_count
FROM restaurants
ORDER BY order_count DESC;

-- Email 5: Menu items per restaurant
SELECT restaurant_id, name AS restaurant,
    (
        SELECT COUNT(item_id)
        FROM menu_items
        WHERE menu_items.restaurant_id = restaurants.restaurant_id
    ) AS menu_item_count
FROM restaurants
ORDER BY menu_item_count ASC;

-- Email 6: Who referred whom?
SELECT name AS customer,
    (
        SELECT referrer.name
        FROM customers AS referrer
        WHERE referrer.customer_id = customers.referred_by
    ) AS referred_by
FROM customers
ORDER BY customer;

-- Email 7: Delivered orders per driver
SELECT driver_id, name AS driver,
    (
        SELECT COUNT(order_id)
        FROM orders
        WHERE orders.driver_id = drivers.driver_id
          AND status = 'delivered'
    ) AS delivered_count
FROM drivers
ORDER BY delivered_count ASC;

-- Email 8: Restaurants nobody has reviewed
SELECT restaurant_id, name AS restaurant, 0 AS review_count
FROM restaurants
WHERE restaurant_id NOT IN (
    SELECT restaurant_id
    FROM orders
    WHERE restaurant_id IS NOT NULL
      AND order_id IN (
          SELECT order_id
          FROM reviews
      )
)
ORDER BY name;

-- Email 9: Gold customers who have never used a reward
SELECT name, 0 AS rewards_used
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM loyalty_accounts
    WHERE tier = 'gold'
)
AND customer_id NOT IN (
    SELECT customer_id
    FROM orders
    WHERE customer_id IS NOT NULL
      AND order_id IN (
          SELECT order_id
          FROM reward_transactions
          WHERE reward_id IS NOT NULL
      )
)
ORDER BY name;