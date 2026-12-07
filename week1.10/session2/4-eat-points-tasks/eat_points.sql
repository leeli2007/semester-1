-- 1. Rewards costing 300 points or fewer, cheapest first.
SELECT reward_id, name, points_cost, tier_required
FROM rewards
WHERE points_cost <= 300
ORDER BY points_cost ASC;

-- 2. Number of loyalty accounts created in November 2026.
SELECT COUNT(*) AS accounts_created
FROM loyalty_accounts
WHERE date_created >= '2026-11-01'
  AND date_created < '2026-12-01';

-- 3. Add the new reward.
INSERT INTO rewards (name, points_cost, tier_required)
SELECT 'Free garlic bread', 150, 'bronze'

-- 4. Check account 5 before and after changing its tier to silver.
SELECT account_id, customer_id, date_created, tier
FROM loyalty_accounts
WHERE account_id = 5;

UPDATE loyalty_accounts
SET tier = 'silver'
WHERE account_id = 5;

SELECT account_id, customer_id, date_created, tier
FROM loyalty_accounts
WHERE account_id = 5;

-- 5. Attempt the invalid tier update (uncomment to see the constraint error).
-- UPDATE loyalty_accounts SET tier = 'platinum' WHERE account_id = 6;
-- Result: SQLite rejects it with a CHECK constraint failure. The cause is
-- loyalty_accounts.tier CHECK (tier IN ('bronze', 'silver', 'gold')).

-- 6. Total points spent and average points per reward transaction.
SELECT SUM(points_cost) AS total_points_spent,
       ROUND(AVG(points_cost), 1) AS average_points
FROM reward_transactions;

-- 7. Tiers with more than 10 accounts.
SELECT tier, COUNT(*) AS account_count
FROM loyalty_accounts
GROUP BY tier
HAVING COUNT(*) > 10
ORDER BY account_count DESC;

-- 8. Names of all customers with a gold account.
SELECT c.name
FROM customers AS c
JOIN loyalty_accounts AS la
  ON c.customer_id = la.customer_id
WHERE la.tier = 'gold'
ORDER BY c.name;

-- 9. Usage count and total points spent for each reward, most popular first.
SELECT r.reward_id, r.name,
       COUNT(rt.reward_id) AS times_used,
       COALESCE(SUM(rt.points_cost), 0) AS total_points_spent
FROM rewards AS r
JOIN reward_transactions AS rt
  ON r.reward_id = rt.reward_id
GROUP BY r.reward_id, r.name
ORDER BY times_used DESC, total_points_spent DESC, r.name;

-- 10. Each reward transaction, reward name, and order time.
SELECT rt.order_id, rt.reward_id, r.name AS reward_name,
       o.order_time, rt.points_cost
FROM reward_transactions AS rt
JOIN rewards AS r
  ON rt.reward_id = r.reward_id
JOIN orders AS o
  ON rt.order_id = o.order_id
ORDER BY o.order_time, rt.order_id;

-- 11. Customers who have spent more than 500 points in total.
SELECT c.name, SUM(rt.points_cost) AS total_points_spent
FROM reward_transactions AS rt
JOIN orders AS o
  ON rt.order_id = o.order_id
JOIN customers AS c
  ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
HAVING SUM(rt.points_cost) > 500
ORDER BY total_points_spent DESC, c.name;

-- 12. Transactions where the account tier is below the reward's required tier.
-- CASE maps tiers to an ordinal value so they can be compared correctly.
SELECT rt.order_id, r.name AS reward_name,
       la.tier AS account_tier, r.tier_required,
       rt.points_cost
FROM reward_transactions AS rt
JOIN rewards AS r
  ON rt.reward_id = r.reward_id
JOIN orders AS o
  ON rt.order_id = o.order_id
JOIN loyalty_accounts AS la
  ON o.customer_id = la.customer_id

-- 13.1 Points earned per account: 50 for every order on/after account creation.
SELECT la.account_id, c.name,
       COUNT(o.order_id) * 50 AS points_earned
FROM loyalty_accounts AS la
JOIN customers AS c
  ON la.customer_id = c.customer_id
JOIN orders AS o
  ON o.customer_id = la.customer_id
 AND date(o.order_time) >= date(la.date_created)
GROUP BY la.account_id, c.name
ORDER BY la.account_id;

-- 13.2 Points spent per account.
SELECT la.account_id, c.name,
       COALESCE(SUM(rt.points_cost), 0) AS points_spent
FROM loyalty_accounts AS la
JOIN customers AS c
  ON la.customer_id = c.customer_id
LEFT JOIN orders AS o
  ON o.customer_id = la.customer_id
LEFT JOIN reward_transactions AS rt
  ON rt.order_id = o.order_id
GROUP BY la.account_id, c.name
ORDER BY la.account_id;

-- 13.3 Comparison examples from the supplied database:
-- Account 11, Harry Mahmood: earned 300, spent 750 (spent 450 more).
-- Account 14, Mohammed Zhang: earned 250, spent 1,400 (spent 1,150 more).
-- Account 1, Jade Zhang: earned 50, spent 200 (spent 150 more).
-- This shows the database records redemptions without tracking/enforcing a
-- running points balance. It should prevent a redemption exceeding the
-- account's available balance, ideally in a transaction/trigger or application
-- logic backed by a stored/derivable balance and suitable constraints.

-- 14.1 ERD change:
-- 14.2 New table
CREATE TABLE IF NOT EXISTS loyalty_tier_history (
  history_id INTEGER PRIMARY KEY,
  account_id INTEGER NOT NULL,
  tier TEXT NOT NULL CHECK (tier IN ('bronze', 'silver', 'gold')),
  changed_at TEXT NOT NULL,
  FOREIGN KEY (account_id) REFERENCES loyalty_accounts(account_id)
);
