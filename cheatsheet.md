# SQL Cheatsheet

Build this up over the 21 days. Add a pattern only after you've used it twice from memory.

## Window framing
```sql
SUM(amount) OVER (PARTITION BY customer_id ORDER BY order_date
                  ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total
```

## Anti-join
```sql
SELECT c.*
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
WHERE o.id IS NULL;
```

## Conditional aggregation (pivot)
```sql
SELECT
  region,
  SUM(CASE WHEN year = 2023 THEN revenue END) AS rev_2023,
  SUM(CASE WHEN year = 2024 THEN revenue END) AS rev_2024
FROM sales
GROUP BY region;
```

## Gap-and-island
```sql
WITH g AS (
  SELECT *,
    ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY day)
    - DENSE_RANK()   OVER (PARTITION BY user_id ORDER BY day) AS grp
  FROM activity
)
SELECT user_id, MIN(day) AS streak_start, MAX(day) AS streak_end, COUNT(*) AS streak_len
FROM g GROUP BY user_id, grp;
```

## Recursive CTE template
```sql
WITH RECURSIVE tree AS (
  SELECT id, parent_id, name, 1 AS depth
  FROM categories WHERE parent_id IS NULL
  UNION ALL
  SELECT c.id, c.parent_id, c.name, t.depth + 1
  FROM categories c JOIN tree t ON c.parent_id = t.id
)
SELECT * FROM tree;
```
