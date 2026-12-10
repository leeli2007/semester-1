-- 1. Drivers who have never delivered an order
SELECT
    o.order_id,
    d.name  
FROM drivers AS d
LEFT JOIN orders AS o
    ON d.driver_id = o.driver_id
WHERE o.order_id IS NULL;

-- 2. Menu items that have never been ordered
SELECT
    m.item_id,
    m.name,
    m.restaurant_id,
    oi.order_id
FROM menu_items AS m
LEFT JOIN order_items AS oi
    ON m.item_id = oi.item_id
WHERE oi.order_id IS NULL;

-- 3. Orders that have no review
SELECT
    o.order_id,
    o.customer_id,
    r.review_id
FROM orders AS o
LEFT JOIN reviews AS r
    ON o.order_id = r.order_id
WHERE r.review_id IS NULL;

-- 4. Customers who don't have a loyalty account
SELECT
    c.customer_id,
    c.name,
    la.account_id
FROM customers AS c
LEFT JOIN loyalty_accounts AS la
    ON c.customer_id = la.customer_id
WHERE la.account_id IS NULL;


