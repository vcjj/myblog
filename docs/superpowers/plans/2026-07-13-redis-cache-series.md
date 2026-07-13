# Redis Cache Blog Series Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Complete the blog's missing Redis cache architecture topics without duplicating the existing Redis internals, persistence, memory, high-availability, networking, and data-structure articles.

**Architecture:** Add three independent Markdown articles: cache adoption and selection, cache failure and consistency, and Redis concurrency plus production governance. Reuse existing articles through conceptual references and keep current product facts aligned with official Redis documentation.

**Tech Stack:** Astro content collections, Markdown, Java pseudocode, Redis official documentation.

## Global Constraints

- Write directly under `src/content/blog/`; do not create another worktree.
- Preserve all unrelated uncommitted files.
- Use `2026-07-13`, `draft: false`, and the existing frontmatter schema.
- Explain mechanism, trade-off, failure mode, engineering implementation, and interview answer.
- Do not repeat full explanations already present in existing Redis articles.
- Avoid outdated claims and qualify consistency guarantees by scope.

---

### Task 1: Cache Architecture and Selection

**Files:**
- Create: `src/content/blog/cache-architecture-redis-memcached.md`

- [ ] Write an article titled `缓存架构与选型：何时使用缓存、Redis 与 Memcached 如何选择`.
- [ ] Cover Cache-Aside read/write flow, hit ratio, TTL, local versus distributed cache, Redis/Memcached comparison, cache key/schema design, adoption checklist, and interview points.
- [ ] Explain that cache is a derived copy rather than the source of truth unless the business explicitly designs otherwise.
- [ ] Verify frontmatter and headings with `rg`, then run `git diff --check`.

### Task 2: Cache Failure and Consistency

**Files:**
- Create: `src/content/blog/cache-avalanche-penetration-breakdown-consistency.md`

- [ ] Write an article titled `缓存雪崩、穿透、击穿与数据库一致性：从故障到治理`.
- [ ] Distinguish avalanche, penetration, and hot-key breakdown in a comparison table.
- [ ] Cover TTL jitter, multi-level cache, rate limiting, circuit breaking, null caching, Bloom filters, single-flight/mutex rebuild, logical expiration, hot-key protection, and cache warming.
- [ ] Compare Cache-Aside delete-after-write, delayed double deletion, binlog/CDC invalidation, and write-through/write-behind, including race windows and eventual-consistency boundaries.
- [ ] Include a safe Java-like Cache-Aside example and an incident checklist.
- [ ] Verify strong claims and run `git diff --check`.

### Task 3: Redis Concurrency and Production Governance

**Files:**
- Create: `src/content/blog/redis-concurrency-production-governance.md`

- [ ] Write an article titled `Redis 并发控制与生产治理：原子操作、Lua、锁、Hot Key 与 Big Key`.
- [ ] Cover atomic commands, transactions and WATCH, Lua scripting, distributed-lock correctness boundaries, fencing tokens, hot keys, big keys, pipeline/batching, connection pools, timeouts, slow log, latency monitoring, capacity, security, backup, and drills.
- [ ] Clarify that single-threaded command execution does not make multi-command business logic atomic.
- [ ] Link conceptually to existing persistence, memory, networking, and HA articles rather than repeating them.
- [ ] Verify headings, absolute language, and `git diff --check`.

### Task 4: Batch Verification

**Files:**
- Verify: `src/content/blog/cache-architecture-redis-memcached.md`
- Verify: `src/content/blog/cache-avalanche-penetration-breakdown-consistency.md`
- Verify: `src/content/blog/redis-concurrency-production-governance.md`

- [ ] Confirm all three files contain required frontmatter, `## 面试回答要点`, `## 总结`, and official/reference links.
- [ ] Run `PATH=/Users/wangfc/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/bin:$PATH ./node_modules/.bin/astro build`.
- [ ] Confirm all three generated routes exist under `dist/blog/`.
- [ ] Report only this batch's files and verification result; do not stage unrelated files.
