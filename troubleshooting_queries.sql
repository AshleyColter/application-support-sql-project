-- Ticket 1: Find unusually high order amounts
SELECT *
FROM orders
WHERE amount > 1000;

-- Ticket 2: Find orders with missing customers
SELECT o.*, c.customer_name, c.region
FROM orders o
LEFT JOIN customers c
  ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- Ticket 3: Find negative order amounts
SELECT *
FROM orders
WHERE amount < 0;

-- Ticket 4: Find zero-amount pending orders
SELECT *
FROM orders
WHERE amount = 0
  AND status = 'Pending';