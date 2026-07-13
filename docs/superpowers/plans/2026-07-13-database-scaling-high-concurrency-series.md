# Database Scaling and High-Concurrency Series Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add three engineering-oriented articles covering database sharding, read/write separation, and high-concurrency traffic governance.

**Architecture:** Keep storage scaling, replica-read consistency, and request-rate protection in separate articles. Reference existing MySQL index, transaction, lock, and tuning posts instead of repeating them.

**Tech Stack:** Astro Markdown, MySQL concepts, ShardingSphere concepts, Java pseudocode.

## Global Constraints

- Write directly to `src/content/blog/` and preserve unrelated files.
- Use current official terminology; remove unsupported fixed capacity thresholds.
- Each article includes principles, trade-offs, migration/failure handling, engineering checklist, interview points, summary, and references.

### Task 1: Sharding and Migration

- [ ] Create `src/content/blog/database-sharding-migration-id-generation.md`.
- [ ] Cover vertical/horizontal split, routing key, range/hash, cross-shard query/transaction, client/proxy middleware, online dual-write/CDC migration, reconciliation, rollback, dynamic expansion, and distributed IDs.

### Task 2: Read/Write Separation

- [ ] Create `src/content/blog/mysql-read-write-splitting-replication-lag.md`.
- [ ] Cover binlog replication, routing, read-after-write, replica lag, failure fallback, connection pools, monitoring, and when not to use replicas.

### Task 3: High-Concurrency and Rate Limiting

- [ ] Create `src/content/blog/high-concurrency-system-rate-limiting.md`.
- [ ] Cover layered architecture, capacity model, cache/MQ/database degradation, fixed/sliding window, leaky bucket, token bucket, concurrency limiting, distributed limiting, overload behavior, and observability.

### Task 4: Verification

- [ ] Run `git diff --check`, Astro check, Astro build, and verify all three routes.
