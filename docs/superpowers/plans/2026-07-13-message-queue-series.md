# Message Queue Blog Series Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Publish three original Chinese blog articles that turn the Advanced Java MQ interview topic into a systematic, engineering-oriented learning series.

**Architecture:** Split the topic by reader decision: first decide whether and which MQ to use, then design end-to-end delivery semantics, then operate and design the system under failure and load. Each Markdown file is independently readable and uses the same order/inventory case where useful, while cross-links connect the three articles without duplicating full explanations.

**Tech Stack:** Astro content collections, Markdown, Java-oriented pseudocode, official Kafka/RabbitMQ/RocketMQ/ActiveMQ documentation for time-sensitive product facts.

## Global Constraints

- Write for Java developers who already understand basic databases, networking, and threads.
- Balance systematic learning, engineering practice, and interview preparation.
- Explain why a solution works, what problem it solves, what it costs, and how to implement it.
- Do not copy the source site's prose; reorganize and independently explain the knowledge.
- Verify version-sensitive product behavior against official documentation.
- Distinguish general messaging principles from product-specific implementations.
- State the conditions behind claims such as “no message loss” and “exactly once.”
- Use Java examples without letting framework boilerplate hide the principles.
- Follow the existing Astro frontmatter schema: `title`, `description`, `date`, `tags`, `draft`.
- Use stable, restrained tags and preserve unrelated user changes.

---

## File Structure

- Create `src/content/blog/message-queue-foundations-selection.md`: MQ motivation, trade-offs, messaging models, and product selection.
- Create `src/content/blog/message-queue-reliability-idempotency-ordering.md`: availability and end-to-end delivery correctness.
- Create `src/content/blog/message-queue-backlog-governance-design.md`: production incidents, observability, capacity, and simplified MQ architecture.
- Modify no existing blog article in this batch; the repository currently has no dedicated MQ article.

### Task 1: MQ Foundations and Selection Article

**Files:**
- Create: `src/content/blog/message-queue-foundations-selection.md`

**Interfaces:**
- Consumes: Astro blog frontmatter schema from `src/content/config.ts`.
- Produces: A published article with anchor sections that later articles can link to conceptually; no code interface.

- [ ] **Step 1: Verify the source inventory and current product facts**

Read the Advanced Java pages for MQ motivation and the official overview/architecture pages for Kafka, RabbitMQ, RocketMQ, and ActiveMQ. Record only facts needed for this outline: delivery model, routing unit, ordering boundary, scaling model, ecosystem emphasis, and operational trade-offs.

Expected evidence: every version-sensitive comparison in the draft can be traced to an official product page; unsupported throughput numbers are excluded.

- [ ] **Step 2: Write frontmatter and the decision-first introduction**

Use exactly this metadata:

```yaml
---
title: "消息队列原理与选型：解耦、异步、削峰及主流 MQ 对比"
description: "从订单业务出发理解消息队列的解耦、异步和削峰价值，分析 MQ 引入的可用性、一致性与运维成本，并对比 Kafka、RocketMQ、RabbitMQ 和 ActiveMQ 的适用场景。"
date: 2026-07-13
tags: ["消息队列", "高并发", "分布式系统", "架构设计"]
draft: false
---
```

Open with a synchronous order flow whose latency and coupling grow as inventory, points, notification, and analytics services are added. State the decision rule: MQ is valuable when temporal decoupling is acceptable and the team is prepared to own asynchronous failure semantics.

- [ ] **Step 3: Write the core principle sections**

Add these sections in order:

```markdown
## 为什么使用消息队列
### 解耦：从调用依赖变成事件契约
### 异步：缩短主链路响应时间
### 削峰：用队列吸收瞬时流量
## MQ 不会免费解决问题
## 消息模型与核心角色
## 主流消息队列如何选
## 选型步骤与错误方式
## 工程落地清单
## 面试回答要点
## 总结
```

Required content:

- Include latency arithmetic for synchronous versus asynchronous order handling, explicitly labeling it as an illustrative example rather than a benchmark.
- Explain producer, broker, topic/queue, partition, consumer, consumer group, acknowledgement, and offset without assuming all products use identical terminology.
- Compare Kafka, RocketMQ, RabbitMQ, and ActiveMQ in a table covering architecture emphasis, routing/ordering unit, common strengths, constraints, and suitable workloads.
- Avoid declaring one product universally best; give scenario-based recommendations.
- Include an adoption checklist covering message contract, idempotency key, retry policy, dead-letter handling, capacity, monitoring, and fallback.

- [ ] **Step 4: Review article quality**

Run:

```bash
rg -n '^## |^### ' src/content/blog/message-queue-foundations-selection.md
rg -n '绝对|一定不丢|严格一次|万能|最好' src/content/blog/message-queue-foundations-selection.md
```

Expected: headings follow the planned flow; any absolute language is either removed or bounded by explicit conditions.

### Task 2: Reliability, Idempotency, and Ordering Article

**Files:**
- Create: `src/content/blog/message-queue-reliability-idempotency-ordering.md`

**Interfaces:**
- Consumes: terminology established by Task 1.
- Produces: An end-to-end correctness model covering producer, broker, and consumer failure boundaries.

- [ ] **Step 1: Verify reliability mechanisms against official documentation**

Check current official documentation for Kafka acknowledgements, replication and consumer offsets; RabbitMQ publisher confirms, consumer acknowledgements and quorum queues; RocketMQ retries, transactional messages and ordered messages. Keep the article principle-led and use product mechanisms only as examples.

Expected evidence: deprecated RabbitMQ mirrored classic queues are not presented as the recommended modern HA mechanism; Kafka offset storage is described using the internal consumer offsets topic rather than ZooKeeper.

- [ ] **Step 2: Write frontmatter and the end-to-end model**

Use exactly this metadata:

```yaml
---
title: "消息队列可靠性设计：不丢消息、幂等消费与顺序保证"
description: "从生产者、Broker 和消费者三个故障边界分析消息可靠性，梳理确认、持久化、副本、重试、幂等、事务消息和局部顺序的工程实现。"
date: 2026-07-13
tags: ["消息队列", "可靠性", "幂等性", "分布式系统"]
draft: false
---
```

Begin with the principle that broker availability, delivery guarantee, and business correctness are different layers. Define at-most-once, at-least-once, and effectively-once/end-to-end idempotent processing, and explain why retries create duplicates.

- [ ] **Step 3: Write the reliability sections**

Add these sections in order:

```markdown
## 先定义“可靠”的边界
## 消息可能在哪里丢失
### 生产者到 Broker
### Broker 内部存储与副本
### Broker 到消费者
## 高可用不等于消息绝不丢失
## 重复消费为什么必然需要考虑
## 消费幂等的实现方式
## 数据库与消息的一致性
## 顺序消息的边界
## 失败处理与死信策略
## 可靠性设计清单
## 面试回答要点
## 总结
```

Required content:

- Provide a failure-boundary table listing failure, symptom, protection mechanism, and residual risk.
- Show a Java-like consumer example using a stable `eventId`, a database unique constraint, business update, and processed-event record in one local transaction.
- Compare transactional outbox, broker transactional messages, and local transaction plus compensation.
- Explain why global ordering limits parallelism and why routing the same business key to one partition/queue provides local ordering.
- Describe retry classification: transient failures use bounded exponential backoff with jitter; permanent failures go to a dead-letter or manual-review path.
- Explain that acknowledgements occur only after the business transaction succeeds.

- [ ] **Step 4: Review correctness language and examples**

Run:

```bash
rg -n 'exactly.once|Exactly Once|严格一次|绝对不丢|永不重复' src/content/blog/message-queue-reliability-idempotency-ordering.md
rg -n 'eventId|唯一|事务|ack|顺序' src/content/blog/message-queue-reliability-idempotency-ordering.md
```

Expected: every strong guarantee is qualified by scope and conditions; the idempotency example contains a stable key, uniqueness enforcement, transaction boundary, and post-success acknowledgement.

### Task 3: Backlog Governance and MQ Design Article

**Files:**
- Create: `src/content/blog/message-queue-backlog-governance-design.md`

**Interfaces:**
- Consumes: product-selection constraints from Task 1 and delivery semantics from Task 2.
- Produces: A production runbook and a simplified MQ architecture explanation.

- [ ] **Step 1: Verify current operational concepts**

Check official Kafka, RabbitMQ, and RocketMQ documentation for retention, dead-letter handling, consumer lag/backlog metrics, partition or queue scaling constraints, and storage behavior. Do not prescribe product-specific commands that vary by version unless the command is verified for the current stable documentation.

Expected evidence: the incident response separates stopping backlog growth, restoring consumption capacity, replaying failed data, and preventing recurrence.

- [ ] **Step 2: Write frontmatter and incident opening**

Use exactly this metadata:

```yaml
---
title: "消息积压治理与 MQ 架构设计：从生产事故到简化消息队列"
description: "系统分析消息延迟、过期、死信和百万级积压的处理流程，并从协议、存储、索引、副本、消费进度和扩容机制出发设计一个简化消息队列。"
date: 2026-07-13
tags: ["消息队列", "系统设计", "故障治理", "高可用"]
draft: false
---
```

Open with a consumer slowdown causing lag to rise while producers continue at normal rate. Frame backlog as a rate-and-capacity problem: `backlog change = produce rate - consume rate`, and `drain time = backlog / (consume rate - produce rate)` when consumption exceeds production.

- [ ] **Step 3: Write the production-governance sections**

Add these sections in order:

```markdown
## 消息为什么会延迟和积压
## 先判断是哪一种故障
## 百万级积压的应急处理
## 消息过期、死信与数据恢复
## 容量规划与可观测性
## 如何设计一个简化版消息队列
### 功能边界与消息语义
### 协议与元数据
### 顺序写日志与索引
### 分区、副本与故障转移
### 消费进度、重试与死信
### 扩容、限流与背压
## 设计取舍
## 面试回答要点
## 总结
```

Required content:

- Include a triage table for producer surge, slow consumer, poison message, downstream outage, insufficient partitions/queues, broker disk pressure, and network problems.
- Present the emergency sequence: protect the business, stop or reduce incoming pressure, isolate poison messages, scale consumers within the parallelism ceiling, use temporary sharding/replay when needed, validate business state, then recover normal topology.
- Explain why adding consumers beyond the available partition/queue concurrency does not raise throughput.
- List minimum metrics: ingress rate, egress rate, lag/backlog, oldest-message age, processing latency, retry rate, dead-letter rate, disk usage, replication health, and acknowledgement failures.
- Design the simplified MQ around append-only logs, sparse indexes, partition routing, replicated leaders, durable consumer offsets, pull/push trade-offs, batching, zero-copy/page cache concepts, retention, and backpressure.
- State what the simplified design deliberately omits: multi-region consensus, complex transactions, schema registry, tiered storage, and full operational tooling.

- [ ] **Step 4: Review incident math and architecture completeness**

Run:

```bash
rg -n 'produce rate|consume rate|生产速率|消费速率|积压|最老消息|死信|副本|offset|背压' src/content/blog/message-queue-backlog-governance-design.md
rg -n '^## |^### ' src/content/blog/message-queue-backlog-governance-design.md
```

Expected: the drain-time formula is dimensionally correct, the incident flow is ordered, and the architecture covers write, store, replicate, consume, retry, retain, scale, and observe.

### Task 4: Cross-Article Consistency and Astro Build

**Files:**
- Modify: `src/content/blog/message-queue-foundations-selection.md`
- Modify: `src/content/blog/message-queue-reliability-idempotency-ordering.md`
- Modify: `src/content/blog/message-queue-backlog-governance-design.md`

**Interfaces:**
- Consumes: all three completed articles.
- Produces: a coherent, buildable MQ series with no conflicting terminology or duplicate long explanations.

- [ ] **Step 1: Check frontmatter and article inventory**

Run:

```bash
rg -n '^title:|^description:|^date:|^tags:|^draft:' src/content/blog/message-queue-*.md
```

Expected: each file has all five required fields, uses `2026-07-13`, and has `draft: false`.

- [ ] **Step 2: Review series consistency**

Check the three files for these exact decisions:

- “消息” is the default Chinese term; product-specific “record” or “delivery” terminology is explained when introduced.
- Delivery semantics distinguish broker guarantees from business effects.
- Product comparison lives primarily in the first article.
- Idempotency and ordering live primarily in the second article.
- Backlog response and MQ internals live primarily in the third article.
- Each article has one short `## 面试回答要点` section and one `## 总结` section.

Expected: overlapping concepts link or briefly recap instead of repeating full sections.

- [ ] **Step 3: Run formatting and build verification**

Run:

```bash
git diff --check -- src/content/blog/message-queue-foundations-selection.md src/content/blog/message-queue-reliability-idempotency-ordering.md src/content/blog/message-queue-backlog-governance-design.md
npm run build
```

Expected: `git diff --check` prints no errors; Astro build exits with status 0 and generates all three article routes.

- [ ] **Step 4: Report the batch**

Report the three created files, their focus, official sources used for current product facts, build result, and any intentionally deferred topics. Do not stage or commit unrelated existing files.
