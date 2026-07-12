# 王福成 Markdown 简历增量更新实施计划

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 将北京灵感空间技术经理经历、AI 内容生成、电商自动化和 Codex 全流程开发能力加入现有 Markdown 简历，并压缩早期经历。

**Architecture:** 继续采用单文件简历。工作经历按倒序排列，最近经历突出 5 人团队管理与 Java/Python 核心开发；项目按四条业务主线组织，不按七个仓库逐项堆叠；早期项目只保留代表性技术成果。

**Tech Stack:** Markdown、Git、ripgrep

## Global Constraints

- 求职方向为“技术经理 / 高级 Java 后端工程师”。
- 北京灵感空间任职时间为 2023 年至今，职位为技术经理，团队规模为 5 人。
- AI 内容生成平台时间为 2023–2026；电商自动化平台时间为 2025–2026。
- AI 创作工作台 H5 与灵机获客桌面端均为 2026 年独立项目。
- AInDImChatH5 和 LingintAuto 使用 Codex 完成从需求拆解到测试交付的全流程开发。
- 不虚构业务指标、用户规模、收入、效率百分比或无法证明的个人独占贡献。
- 输出文件为项目根目录下的 `resume-wang-fucheng.md`。

---

### Task 1: 更新最近工作经历与核心技能

**Files:**
- Modify: `resume-wang-fucheng.md`
- Reference: `docs/superpowers/specs/2026-07-13-resume-markdown-design.md`

**Interfaces:**
- Consumes: 用户确认的公司、职位、任职时间、团队规模和职责。
- Produces: 更新后的简历抬头、个人概述、核心技能和北京灵感空间工作经历。

- [ ] **Step 1: 更新职业定位和工作年限**

将定位改为“技术经理 / 高级 Java 后端工程师”，工作经验改为“2016 年至今，10 年以上”。

- [ ] **Step 2: 更新个人概述和核心技能**

加入 5 人团队管理、Java/Python 后端、AI 内容生成、电商自动化及 Codex AI 辅助研发能力；保留 JVM、微服务、MySQL、Redis、Kafka 和线上排障能力。

- [ ] **Step 3: 新增北京灵感空间工作经历**

写明 2023 年至今担任技术经理，负责需求评审、技术选型、任务拆解排期、代码评审、人员协作、上线保障、故障处理和跨部门沟通，同时承担 Java/Python 核心后端开发。

### Task 2: 新增 2023 年后的四个重点项目

**Files:**
- Modify: `resume-wang-fucheng.md`

**Interfaces:**
- Consumes: 七个本地仓库中的 README、依赖文件、模块结构和提交记录。
- Produces: 四个按业务主线组织的项目描述。

- [ ] **Step 1: 新增 AI 内容生成平台**

覆盖脚本、图片、视频、声音、素材、作品、账号投放及第三方平台集成，技术栈以 Java、Spring Boot、MySQL、Redis、Quartz、LangChain4j 和 OSS 为主。

- [ ] **Step 2: 新增电商自动化平台**

覆盖抖音电商、拼多多、1688 等平台的店铺、选品、商品发布、订单物流和自动化任务，体现 Spring Boot 与 Python/Flask 服务协同、分布式锁和任务调度。

- [ ] **Step 3: 新增 AI 创作工作台 H5**

写明 Vue 3、NestJS、BullMQ、Prisma、MySQL、Redis、OSS、多模型图片/视频生成和异步 Worker，并说明使用 Codex 完成全流程开发。

- [ ] **Step 4: 新增灵机获客桌面端**

写明 Electron、React、TypeScript、Playwright Core、SQLite、多平台账号隔离、安全频控、异常暂停、日志导出与安装包构建，并说明使用 Codex 完成全流程开发。

### Task 3: 压缩早期项目并验收

**Files:**
- Modify: `resume-wang-fucheng.md`

**Interfaces:**
- Consumes: 更新后的完整简历。
- Produces: 篇幅适中、事实一致、Markdown 语法有效的最终文件。

- [ ] **Step 1: 压缩 2022 年以前项目**

保留标签营销平台、海外 CRM、机器学习平台和数据标注平台四个代表项目；将机器学习平台架构调整并入机器学习平台，删除 OA 项目的独立项目章节，但保留对应工作经历。

- [ ] **Step 2: 核对新增经历和项目**

运行：

```bash
rg -n '北京灵感空间|技术经理|5 人|2023|2025|2026|AI 内容生成平台|电商自动化平台|AI 创作工作台 H5|灵机获客桌面端|Codex' resume-wang-fucheng.md
```

预期：所有新增关键信息均有匹配，时间与用户确认信息一致。

- [ ] **Step 3: 检查禁用表述和格式**

运行：

```bash
rg -n 'TBD|TODO|待补充|一键生成|完全无需人工|Ribbon.*熔断|ElasticSearch|Mysql|SpringBoot|SpringCloud' resume-wang-fucheng.md
git diff --check -- resume-wang-fucheng.md
```

预期：两条命令均无输出。

- [ ] **Step 4: 检查结构数量**

运行：

```bash
rg -c '^### .*｜.*工程师|^### 北京灵感空间.*技术经理' resume-wang-fucheng.md
rg -c '^### (AI 内容生成平台|电商自动化平台|AI 创作工作台 H5|灵机获客桌面端|基于标签的自动化客服营销平台|海外 CRM 客服操作平台|铁塔机器学习平台|数据标注平台)$' resume-wang-fucheng.md
```

预期：工作经历为 5 段，重点项目为 8 个。

- [ ] **Step 5: 提交交付文件**

```bash
git add resume-wang-fucheng.md docs/superpowers/plans/2026-07-13-resume-markdown.md
git commit -m "docs: update resume with AI and ecommerce experience"
```
