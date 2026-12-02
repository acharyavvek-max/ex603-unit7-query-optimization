# Unit 7 — Cadence Performance Sprint

## Student Information

- **Name:** Vivek Acharya
- **Course:** EX603 O1 — Data and Algorithms for Scalable Systems
- **Semester:** Fall 2026
- **Assignment:** Unit 7 — Query Optimization and Indexing Basics
- **Team:** Individual submission

## Project Overview

The objective of this assignment is to analyze and optimize SQL queries against the Cadence music streaming database containing approximately 3 million play records. PostgreSQL's `EXPLAIN (ANALYZE, BUFFERS)` is used to identify performance bottlenecks, evaluate index usage, and compare execution plans before and after optimization.

## Report A — Your Top Songs This Year

The original execution plan used a Parallel Sequential Scan on the plays table, examining approximately 3 million rows and rejecting 99.67% of them.

**Optimization:** Created a composite covering index on `(user_id, played_at)` with `track_id` as an included column to support filtering and joining.

**Before execution time:** 64.657 ms.

## Report B — Top Listeners This Month

The original query applied the `DATE()` function to the indexed `played_at` column, preventing an efficient index range lookup.

**Optimization:** Rewrote the WHERE clause using a half-open timestamp range to make the predicate SARGable and allow the planner to utilize the existing index.

**Before execution time:** 102.333 ms.

## Index Strategy

The following indexes are retained:

- `idx_plays_played_at`: Supports timestamp range filtering across all listeners.
- `idx_plays_user_played_at_cover`: Supports listener-specific filtering, timestamp ranges, and covering the track_id column.

## Schema Recommendation

A normalized schema is recommended for the new regional reporting feature to reduce storage requirements, write overhead, and index maintenance costs.

## Repository Structure

- `report_a/`
  - `before_plan.txt`
  - `fix.sql`
  - `after_plan.txt`
- `report_b/`
  - `before_plan.txt`
  - `fix.sql`
  - `after_plan.txt`
- `indexes.sql`
- `schema_recommendation.md`
- `README.md`

## Key Learnings

- Sequential scans are not always inefficient, but scanning millions of rows to retrieve a small subset can indicate a need for indexing.
- Composite indexes should be designed based on query filtering patterns.
- Applying functions to indexed columns can prevent efficient index range lookups.
- Execution plans, buffer usage, and estimated versus actual row counts provide valuable evidence for query optimization.
- Unnecessary and redundant indexes should be avoided to reduce storage and write overhead.