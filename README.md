# SQL Portfolio Study Plan — 21 Days

A focused, 21-day plan to build job-ready SQL skills and produce a portfolio-quality analytical project pushed to GitHub.

- Daily commitment: ~3 hours/day
- Target: Confidently solve medium/hard analytics SQL problems and ship a documented capstone
- Total budget: ~63 hours (~35 hrs structured learning + ~15 hrs problem sets + ~13 hrs capstone)

---

## How to use this plan

- Do Day 0 setup before Day 1.
- Follow the day-by-day schedule. If a problem-set accuracy drops below ~70%, add a review day on the weakest topic before moving on.
- At the end of each day, write 3 bullets in `notes.md` (what I learned, what's fuzzy, what's next), then commit your `.sql` files and notes.

## Day 0 — Setup (do this before Day 1)

1. Install PostgreSQL 16 (Windows installer) and pgAdmin 4. Confirm `psql` runs from PowerShell.
2. Install DBeaver (free, cross-DB GUI) — useful when datasets aren't Postgres.
3. Create accounts on the practice platforms used in this plan: Mode Analytics, SQLBolt, LeetCode, StrataScratch, DataLemur.
4. Load three reference datasets locally:
   - Chinook (digital media store) — small, perfect for joins
   - Northwind (you already have `Northwind.accdb` in `../PowerBI/`) — re-export to Postgres or use the public Postgres port
   - DVD Rental (Pagila) — built for Postgres, great for window functions
5. Bookmark: PostgreSQL docs, Mode SQL tutorial, SQLBolt, LeetCode SQL 50.
6. Create a public GitHub repo named `sql-portfolio` (or similar) and push this README plus an empty folder skeleton.

---

## Phase 1 — Foundations (Days 1–3, 9 hrs)
Goal: be fluent in single-table queries and basic joins.

Day 1 — Core syntax
- SQLBolt lessons 1–6 (SELECT, WHERE, ORDER BY, LIMIT) (1 hr)
- Mode SQL Tutorial: Basic SQL section (1 hr 30 min)
- Hands-on: 10 queries against Chinook covering filtering, sorting, distinct, basic aliases (30 min)

Day 2 — Joins
- SQLBolt 7–9 (multi-table joins, OUTER JOIN, NULLs) (1 hr)
- Mode: INNER JOIN, LEFT/RIGHT JOIN, FULL JOIN with diagrams (1 hr)
- Hands-on: 10 join queries against Chinook including a 3-table join and a self-referencing employee join (1 hr)

Day 3 — Aggregation
- SQLBolt 10–12 (aggregates, HAVING, ordering) (1 hr)
- Mode: aggregate functions, GROUP BY, HAVING (1 hr)
- Hands-on: top-N customers by revenue, monthly invoice totals, customers above mean spend (1 hr)

---

## Phase 2 — Intermediate (Days 4–7, 12 hrs)
Goal: comfortable with subqueries, CTEs, window functions, and conditional logic.

Day 4 — Subqueries and CTEs
- Mode: subqueries, correlated subqueries, WITH clauses (1 hr 30 min)
- PostgreSQL docs: WITH queries (Common Table Expressions) (30 min)
- Practice: rewrite 5 nested-subquery queries using CTEs and compare readability (1 hr)

Day 5 — CASE and conditional aggregation
- Mode: CASE expressions (1 hr)
- Pattern drill: pivot rows to columns with `SUM(CASE WHEN ...)` (1 hr)
- Hands-on: build a customer cohort table from raw invoices (1 hr)

Day 6 — Window functions, part 1
- Mode: window functions intro (1 hr 30 min)
- Topics: `ROW_NUMBER`, `RANK`, `DENSE_RANK`, `NTILE`, `OVER (PARTITION BY ... ORDER BY ...)`
- Hands-on: rank top 3 tracks per genre; assign deciles to customers by lifetime value (1 hr 30 min)

Day 7 — Window functions, part 2
- Topics: `LAG`, `LEAD`, running totals, moving averages, framing (`ROWS BETWEEN`) (1 hr 30 min)
- Hands-on: month-over-month revenue growth, 3-month rolling average, gap-and-island problem (1 hr 30 min)

---

## Phase 3 — Advanced patterns (Days 8–12, 15 hrs)
Goal: handle messy date/string work, recursion, and reason about query plans.

Day 8 — Dates and time series
- PostgreSQL date/time functions: `DATE_TRUNC`, `AGE`, `EXTRACT`, intervals (1 hr)
- Build a calendar table with `generate_series` (30 min)
- Hands-on: fill missing days in a sales time series via LEFT JOIN to calendar (1 hr 30 min)

Day 9 — Strings and regex
- PostgreSQL string functions: `SPLIT_PART`, `REGEXP_MATCHES`, `LIKE` vs. `ILIKE`, `SIMILAR TO` (1 hr 30 min)
- Hands-on: parse messy free-text address column into city/state/zip (1 hr 30 min)

Day 10 — Recursive CTEs
- PostgreSQL docs: recursive WITH (1 hr)
- Hands-on: walk an employee–manager hierarchy; generate a date series; flatten a parent–child category tree (2 hrs)

Day 11 — Set operations and advanced joins
- `UNION` vs. `UNION ALL`, `INTERSECT`, `EXCEPT` (45 min)
- Anti-joins (`NOT EXISTS` vs. `LEFT JOIN ... IS NULL`), semi-joins (45 min)
- Hands-on: find customers who bought X but not Y; deduplicate with `ROW_NUMBER()` (1 hr 30 min)

Day 12 — Performance and EXPLAIN
- Read: Use the Index, Luke (chapters 1–3) (1 hr 30 min)
- Practice: `EXPLAIN ANALYZE` on 5 queries from Days 6–11; identify seq scans and add indexes (1 hr 30 min)

---

## Phase 4 — Problem-set gauntlet (Days 13–17, 15 hrs)
Goal: build interview reflexes on real graded problems.

Day 13 — LeetCode SQL 50: Easy (3 hrs)
- Target: complete all Easy problems. Time-cap at 15 min/problem; peek at solution after that and re-do from scratch the next day.

Day 14 — LeetCode SQL 50: Medium, part 1 (3 hrs)
- Aim for 8–10 medium problems. Focus on join + aggregation patterns.

Day 15 — LeetCode SQL 50: Medium, part 2 + Hard (3 hrs)
- Finish the remaining mediums and attempt 3 hards. Window functions show up heavily here.

Day 16 — StrataScratch (3 hrs)
- 8–10 medium problems from Amazon, Airbnb, Meta question banks
- Write a 1-line "key insight" comment at the top of each solution

Day 17 — DataLemur + spaced repetition (3 hrs)
- 6 medium/hard problems on DataLemur (Ace the SQL Interview)
- Re-solve any Days 13–16 problems that took >20 min the first time

---

## Phase 5 — Capstone: portfolio analysis project (Days 18–20, 9 hrs)
Goal: a polished SQL project on a real dataset that you can link from your resume and LinkedIn.

Suggested datasets (pick one):
- Utah BLS QCEW employment data (pairs with your Power BI capstone — bonus: you can reuse cleaned tables)
- IMDb non-commercial datasets (rich for joins and window functions)
- NYC TLC trip records (great for time series and geo)

Day 18 — Scope and load
- Write 5 questions the project answers (e.g., "which counties had the highest 5-yr CAGR in aerospace employment?")
- Load raw CSVs into Postgres with `\copy`; document schema in `capstone/README.md`
- Sketch a star schema on paper (1 hr) (3 hrs total)

Day 19 — Build the analysis
- Write 8–12 analytical queries answering your questions, organized as numbered `.sql` files
- Use CTEs liberally for readability; add comments explaining non-obvious filters
- Validate at least 2 totals against an external published source (3 hrs)

Day 20 — Document and publish
- Write a strong `capstone/README.md`: business question, data source, methodology, key findings, limitations
- Export 2–3 result tables as CSVs; render at least one chart (Excel, Power BI, or matplotlib)
- Push everything to GitHub. Draft a 2-paragraph LinkedIn post linking the repo (3 hrs)

---

## Phase 6 — Interview polish (Day 21, 3 hrs)

Day 21
- Re-solve the 5 problems that took longest in Phase 4 — without notes (1 hr 30 min)
- Skim "SQL Antipatterns" (Karwin) — chapters on naive trees, ambiguous groups, EAV (45 min)
- Write a 1-page cheatsheet (`cheatsheet.md`) of patterns you reach for most: window framing, anti-joins, gap-and-island, conditional aggregation, recursive CTE template (45 min)

---

## Daily ritual

- Start each session by re-reading yesterday's `notes.md` (5 min)
- End each session with 3 bullets in `notes.md`: what I learned, what's still fuzzy, what's next (5 min)
- Commit and push `.sql` files and notes to your `sql-portfolio` repo at the end of each day

Repo layout

- `sql-portfolio/`
  - `day-01/`
    - `queries.sql`
    - `notes.md`
  - `day-02/`
    - `...`
  - `capstone/`
    - `README.md`
    - `schema.sql`
    - `01_load.sql`
    - `02_questions.sql`
    - `data/`
  - `cheatsheet.md`

---

## Reference URLs

- SQLBolt: https://sqlbolt.com/
- Mode SQL Tutorial: https://mode.com/sql-tutorial/
- PostgreSQL official docs: https://www.postgresql.org/docs/current/
- LeetCode SQL 50: https://leetcode.com/studyplan/top-sql-50/
- StrataScratch: https://www.stratascratch.com/
- DataLemur: https://datalemur.com/
- Use the Index, Luke: https://use-the-index-luke.com/
- Chinook sample DB: https://github.com/lerocha/chinook-database
- Pagila (Postgres DVD rental): https://github.com/devrimgunduz/pagila
- BLS QCEW data: https://www.bls.gov/cew/downloadable-data-files.htm
- IMDb datasets: https://developer.imdb.com/non-commercial-datasets/
- NYC TLC trip data: https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page

---

## Final notes

- Consistency beats intensity: 3 focused hours daily compounds faster than weekend marathons.
- Treat the capstone as a portfolio piece — a good README is worth more than another 50 LeetCode problems.
- If a topic feels shaky, add a review day rather than pushing forward; SQL is cumulative.
