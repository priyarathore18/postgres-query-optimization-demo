INSERT INTO orders (customer_id, status, total, created_at)
SELECT
    (random() * 10000)::int,
    (ARRAY['NEW','PAID','SHIPPED','CANCELLED'])[1 + floor(random() * 4)::int],
    round((random() * 500)::numeric, 2),
    now() - (random() * 365 || ' days')::interval
FROM generate_series(1, 1000000);

ANALYZE orders;
