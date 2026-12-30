---
name: database
description: "Design or change PostgreSQL, MongoDB, Drizzle schemas, queries, migrations, indexes and transactions."
---

# Database

- Prefer PostgreSQL for relational data and constraints; choose MongoDB for genuinely document-shaped access patterns, not simply to avoid modeling. Respect existing database choices.
- For new TypeScript SQL use Drizzle when compatible. Use snake_case persisted column/table/field names and camelCase TS properties; explicitly map them at persistence boundaries. Don't rename legacy schemas casually.
- Model required constraints, foreign keys, unique keys and indexes from real queries. Prefer explicit selected columns, parameterized queries, deterministic pagination; avoid N+1 and unbounded reads.
- Use transactions for operations requiring atomicity and concurrency-safe uniqueness; don't replace constraints with prechecks alone. Understand Mongo document-level atomicity and multi-document transaction needs.
- Generate and inspect migrations; preserve data. Favor expand/contract when compatibility or downtime constraints require it. Test on disposable data including upgrade paths; never run destructive migrations on real data without explicit authorization.
- Keep credentials out of source/logs. Validate external input at system boundaries; do not hide database failures. Verify actual query behavior, constraints, migration paths and index impact where feasible.
