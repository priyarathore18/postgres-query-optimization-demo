-- Run BEFORE adding the index, and save the output.
EXPLAIN (ANALYZE, BUFFERS)
SELECT id, total, created_at
FROM orders
WHERE customer_id = 4242
  AND status = 'SHIPPED'
ORDER BY created_at DESC
LIMIT 20;
