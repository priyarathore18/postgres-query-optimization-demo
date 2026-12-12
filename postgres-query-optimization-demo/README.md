# PostgreSQL Query Optimization Demo

A hands-on example of finding and fixing a slow query: a 1,000,000-row `orders` table, an `EXPLAIN ANALYZE` before and after, and the index that fixes it.

## Setup
```bash
docker run --name pgdemo -e POSTGRES_PASSWORD=postgres -p 5432:5432 -d postgres:16
psql -h localhost -U postgres -f sql/01_schema.sql
psql -h localhost -U postgres -f sql/02_seed.sql
```

## Steps
1. Run `sql/03_slow_query.sql` and note the plan and execution time.
2. Run `sql/04_add_index.sql`.
3. Run `sql/03_slow_query.sql` again and compare.

## Results (fill these in from your own run)
| | Plan type | Execution time |
|---|---|---|
| Before index | [e.g. Seq Scan] | [your ms] |
| After index | [e.g. Index Scan] | [your ms] |

## What's happening
Without an index, PostgreSQL scans the whole table to find one customer's shipped orders, then sorts them. The composite index on `(customer_id, status, created_at DESC)` lets it jump straight to the matching rows already in the right order, so it reads a few rows instead of a million.

## Notes
- Column order in a composite index matters: equality filters first, then the sort column.
- Always check plans with `EXPLAIN (ANALYZE, BUFFERS)` on realistic data volumes.
