---
title: "以 Codex 为核心搭建 AI 开发交付流水线"
description: "从架构设计、规范制定、UI 设计、前后端实现到测试审查，整理一套可落地的 AI 辅助开发交付流程。"
date: 2026-07-03
tags: ["Codex", "AI Coding", "架构设计", "工程实践"]
draft: false
---

过去一段时间，AI Coding 的讨论大多停留在“帮我写一个函数”或“根据设计稿还原页面”。这些能力确实能提效，但距离稳定交付还差一层工程组织。

更可落地的做法，是把 AI 放进完整研发链路：需求澄清、技术选型、架构设计、规范制定、UI 设计、前后端实现、测试、审查和上线。每一步都要有输入、输出和验收标准。Codex 在这条链路里承担工程中枢角色，其他工具补齐设计、规范、前端还原、视觉修正和质量检查。

![以 Codex 为核心的 AI 开发交付流水线](/images/blog/codex-ai-coding-best-practices/workflow.svg)

## 先定规则

在项目里引入 AI 之前，先定四条规则。

第一，目标边界要清楚。项目交付需要收敛，必须明确第一版做什么、不做什么、哪些功能后置。

第二，规范先于代码。没有接口、数据结构、错误处理和测试策略，AI 生成的代码很容易变成局部可用、整体混乱。

第三，人负责判断，AI 负责加速。架构取舍、产品边界、审美标准、数据安全和上线风险，仍然必须由人负责。

第四，每个阶段都要有可验收产物。不要用“差不多”作为完成标准，要用设计图、接口规范、构建结果、测试报告、代码审查记录来验收。

## 工具分层

工具不需要堆满，关键是职责清楚。下面按交付阶段说明各类工具的位置。

### Codex

Codex 可以放在工程中枢位置，用来读项目、拆任务、改代码、跑测试和做代码审查。OpenAI 官方对 Codex 的定位是云端软件工程智能体，可以在独立环境中处理编码任务；Codex CLI 也支持在本地终端中读取、修改和运行代码。

在实际项目中，Codex 主要承担三类工作：

- 规划：把需求拆成可执行任务，给出实现路径。
- 落地：按项目现有结构修改代码、补测试、跑构建。
- 审查：检查类型错误、边界条件、重复逻辑和潜在风险。

### Creative Production

Creative production 指品牌和视觉素材生产能力，常用于项目早期生成 logo、宣传图、封面图、产品示意图和社交分享图。

它不替代设计师，更多是补齐早期展示资产，让产品从一开始就有统一视觉方向。

### Better-T-Stack、Next.js 和 Hono

Better-T-Stack 可以作为现代全栈工程组合思路参考，通常围绕 monorepo、Next.js、Hono 等技术协同使用。

Next.js 用于构建 React 全栈应用，覆盖路由、渲染、数据获取和部署生态。Hono 是轻量 Web 框架，常用于 API 服务、边缘运行时和高性能接口场景。

这套组合更偏向中大型 Web 产品：前端、后端、共享类型、工具包放在同一个仓库中，减少跨仓库协作成本。

### Superpowers

Superpowers 可以按 Codex 的增强层来使用，而不是把它当成单一固定工具。它关注复杂任务推进，包括任务拆解、上下文保持、阶段推进和多轮检查。

它通常用于两个关键阶段：

- 架构阶段：帮助拆分复杂系统，形成模块和交付计划。
- 测试审查阶段：帮助做 checklist、风险枚举和回归验证。

### OpenSpec

OpenSpec 代表规范驱动开发能力。它先把“需求应该如何工作”写成明确规范，再让实现围绕规范展开。

规范可以包含：

- 业务规则。
- API 入参和返回结构。
- 数据模型。
- 状态流转。
- 错误码。
- 权限边界。
- 测试场景。

规范驱动能减少自由发挥，让后端、前端和测试围绕同一份行为约束工作。

### Open Design / Product Design

Open design 和 product design 对应 UI 与产品设计能力，用于把抽象需求转成页面结构、用户路径、组件层级和视觉风格。

小项目可以直接用 Codex + product design 生成第一版页面；要求更高的项目，则应该用更细的设计流程产出可还原的 UI 方案，再进入前端实现。

### Cursor + Claude

Cursor 是 AI 代码编辑器，用于围绕项目上下文做代码修改、重构和前端还原。Claude 在长上下文、复杂 UI 还原和代码解释上表现更稳。

在 UI 到前端还原阶段，Cursor + Claude 更适合做局部迭代：围绕已有代码库持续修改，而不是从零生成一批脱离上下文的代码。

### Taste Skill 和 Impeccable Skill

Taste skill 和 impeccable skill 对应前端质量与审美检查能力。

它们解决的是“能用但不好用”的问题：

- 间距是否稳定。
- 字号层级是否合理。
- 移动端是否拥挤。
- 按钮是否符合语义。
- 空状态和错误状态是否完整。
- 页面是否有廉价感或模板感。

这类能力不一定对应某个固定产品，但前端交付离不开这一步。页面第一版通常不难生成，难的是把细节打磨到稳定、克制、可长期维护。

## 九阶段交付流水线

下面是一条可落地的九阶段流水线。

## 1. 品牌和素材

输入是产品定位、目标用户、使用场景和品牌语气。输出是产品名称、logo、封面图、宣传图、站点 Open Graph 图、项目展示图等。

实施步骤：

1. 整理品牌关键词和视觉方向。
2. 使用 creative production 能力生成候选素材。
3. 挑选一套风格后固定颜色、字体、图形风格。
4. 把素材放入项目的 `public` 或设计资源目录。

验收标准：

- 素材风格统一。
- 能覆盖首页、分享卡片、文章封面、项目展示页。
- 不影响页面性能和可访问性。

## 2. 技术选型

技术选型要围绕交付目标，而不是围绕流行程度。

如果是内容站，Astro + Markdown + Vercel 可能比复杂全栈架构更合适。如果是 SaaS 或协作系统，monorepo + Next.js + Hono + 数据库 + 鉴权会更合理。

推荐操作过程：

```text
请从交付目标、团队规模、部署平台、长期维护成本四个角度，
比较 Astro 静态站、Next.js 全栈应用、Next.js + Hono API 分层三种方案。
输出推荐方案、放弃方案的原因、未来扩展路径。
```

验收标准：

- 技术选择能解释业务原因。
- 架构不过度设计。
- 部署链路清楚。
- 有未来扩展路径。

## 3. 整体架构

这一阶段使用 Codex + superpowers，把需求拆成系统架构。

产出应该包括：

- 系统上下文图。
- 模块边界。
- 页面路由。
- API 边界。
- 数据模型。
- 权限模型。
- 关键非功能需求。

推荐操作过程：

```text
基于以下产品需求，输出一版系统架构设计：
1. 模块划分
2. 数据流
3. API 边界
4. 前端页面结构
5. 第一版范围和后续扩展
6. 风险点和验证方式
```

架构阶段最重要的是收敛。候选方案可以很多，但进入实现前必须确定当前阶段的边界、依赖和风险。

## 4. 规范制定

规范制定使用 Codex + OpenSpec。目标是把需求变成可执行、可测试、可审查的约束。

建议至少制定这些规范：

- API 规范。
- 数据模型规范。
- 错误码规范。
- 权限规范。
- 日志和监控规范。
- 测试规范。
- 代码结构规范。

示例规范片段：

```yaml
feature: article-publishing
rules:
  - draft articles must not appear in public lists
  - published articles are sorted by date descending
  - tags are aggregated from published articles only
  - rss includes title, description, pubDate and link
acceptance:
  - build succeeds
  - rss.xml contains all published articles
  - /tags contains tag count
```

有了规范，后续实现就不再依赖临场判断，而是在明确边界内完成任务。

## 5. UI 设计

UI 设计阶段使用 Codex + open design / product design。

这一阶段先确定体验结构，再进入页面实现：

- 用户进入页面后首先看到什么。
- 主要操作是什么。
- 信息层级如何组织。
- 列表、详情、表单、空状态如何呈现。
- 移动端如何适配。

推荐操作过程：

```text
基于以下功能和用户场景，设计三个核心页面：
首页、列表页、详情页。
输出页面结构、组件层级、关键文案、空状态、移动端布局说明。
```

验收标准：

- 设计能解释业务目标。
- 页面结构清楚。
- 组件可复用。
- 状态完整。
- 移动端不只是简单压缩。

## 6. UI 到前端还原

内部工具或低复杂度页面可以直接根据设计实现前端。对视觉一致性要求较高的页面，建议使用 Cursor + Claude 做细致还原。

推荐操作过程：

```text
请根据当前项目组件结构，实现这三个页面。
要求：
1. 保持现有设计系统
2. 不新增重型 UI 依赖
3. 移动端优先
4. 所有图片有稳定尺寸
5. 空状态和错误状态完整
```

还原阶段要重点检查：

- DOM 结构是否清楚。
- CSS 是否可维护。
- 组件是否过度抽象。
- 文本是否溢出。
- 图片是否造成布局跳动。
- 页面是否满足可访问性基础要求。

## 7. 前端修正

前端修正是交付中容易被低估的一环。页面第一版通常能跑起来，但细看会出现间距不稳、层级混乱、移动端拥挤等问题。

这一阶段可以使用 Codex / Cursor + taste skill + impeccable skill。

修正 checklist：

- 字号层级是否克制。
- 间距是否统一。
- 卡片是否滥用。
- 页面是否只有单一色系。
- 移动端按钮和文本是否拥挤。
- 代码块、表格、长链接是否溢出。
- 空状态是否清楚但不啰嗦。

推荐操作过程：

```text
从高级前端审美和可用性角度审查当前页面。
重点检查移动端、文本溢出、间距节奏、颜色单调、按钮语义、空状态。
只修改影响体验的问题，不做无关重构。
```

## 8. 后端实现

后端实现阶段使用 Codex + OpenSpec / superpowers。

这一阶段必须先有接口和数据规范，再进入实现。后端代码不应该边猜业务边生成。

推荐操作过程：

```text
根据 OpenSpec 中的接口和业务规则，实现后端功能。
要求：
1. 入参校验完整
2. 错误码稳定
3. 权限检查前置
4. 数据库操作封装在服务层
5. 补充单元测试和集成测试
```

后端验收标准：

- 接口符合规范。
- 错误处理可预测。
- 权限边界明确。
- 测试覆盖核心路径和失败路径。
- 日志能帮助定位问题。

## 9. 测试和代码审查

最后使用 Codex + superpowers 做测试和代码审查。

这一阶段主要处理三件事：

- 运行测试、构建、类型检查。
- 按 checklist 审查代码。
- 根据失败结果定位并修复问题。

推荐审查 prompt：

```text
以代码审查者身份检查本次改动。
优先关注：
1. 真实 bug
2. 安全和权限风险
3. 数据一致性
4. 边界条件
5. 缺失测试
6. 可能的用户体验回退
请按严重程度排序输出。
```

最终验收至少包括：

- 类型检查通过。
- 构建通过。
- 单元测试通过。
- 核心用户路径手动验证。
- 代码审查无阻塞问题。
- 部署环境变量和回滚方案明确。

## 完整实践案例：AI 驱动的项目知识库

下面通过一个完整案例说明该流程如何落地。

假设要交付一个“项目知识库”系统，用于团队沉淀需求、技术方案、接口规范和上线记录。目标是让团队成员可以创建文档、按项目归档、搜索内容、查看变更记录，并支持管理员管理空间权限。

## 阶段 1：品牌和素材

先确定产品定位：

```text
产品名称：Project Atlas
定位：面向研发团队的项目知识库
关键词：清晰、可信、可追溯、工程化
视觉方向：低饱和色、文档感、结构化卡片
```

再使用 creative production 生成 logo、首页背景图和 Open Graph 图。最终把素材放入：

```text
public/brand/
public/og/
public/images/
```

## 阶段 2：技术选型

考虑到这是一个需要登录、权限、搜索和 API 的产品，不适合只用静态站。

推荐架构：

- Monorepo 管理前端、后端和共享类型。
- Next.js 负责 Web UI。
- Hono 负责 API 层。
- PostgreSQL 存储项目、文档、用户和权限。
- Drizzle 或 Prisma 管理数据库 schema。
- Vercel / Cloudflare / Docker 根据部署环境选择。

该方案的核心取舍是：前端和 API 分层，便于后续把 API 暴露给插件、CLI 或其他系统。

## 阶段 3：整体架构

模块设计可以这样组织：

```text
modules:
  auth:
    responsibilities: login, session, role
  workspace:
    responsibilities: project space and member management
  document:
    responsibilities: create, update, publish, archive
  search:
    responsibilities: full-text search and filters
  audit:
    responsibilities: change history and operation log
```

架构师需要重点审查两个问题：

- 文档权限是否跟 workspace 绑定。
- 搜索是否会泄露无权限文档。

这类问题不能留到实现阶段再处理，必须作为架构约束写入规范。

## 阶段 4：规范制定

先用 OpenSpec 定义核心行为：

```yaml
resource: document
rules:
  - only workspace members can read documents
  - only editors can create or update documents
  - archived documents are hidden from default list
  - search results must respect workspace permissions
api:
  - GET /api/workspaces/:id/documents
  - POST /api/workspaces/:id/documents
  - GET /api/documents/:id
  - PATCH /api/documents/:id
acceptance:
  - unauthorized users receive 403
  - archived documents are excluded by default
  - search never returns documents outside user's workspaces
```

这份规范会成为后端、前端和测试共同遵守的依据。

## 阶段 5：UI 设计

使用 open design / product design 设计核心页面：

- 工作台首页：展示最近项目、最近文档、待处理事项。
- 项目空间页：展示文档列表、分类、成员。
- 文档详情页：展示正文、目录、版本记录。
- 搜索页：支持项目、标签、作者筛选。
- 管理页：管理成员角色和空间设置。

设计验收时重点看信息密度。知识库不是营销页，应该是安静、清晰、可扫描的工具界面。

## 阶段 6：UI 还原到前端

使用 Cursor + Claude 根据设计实现组件：

```text
components/
  AppShell
  Sidebar
  DocumentList
  DocumentEditor
  SearchFilters
  MemberRoleSelect
```

还原过程中要求：

- 列表有空状态。
- 搜索有加载状态。
- 权限不足有明确提示。
- 长标题和长链接不会撑破布局。
- 移动端至少能完成阅读和搜索。

## 阶段 7：前端修正

使用 taste / impeccable 检查页面质量：

- 左侧导航是否过宽。
- 文档正文行宽是否适合阅读。
- 表格在移动端是否可滚动。
- 角色选择控件是否容易误操作。
- 删除、归档等危险操作是否需要确认。

这一轮修正的目标是去掉模板化痕迹，让系统更像一个真实可用的生产工具。

## 阶段 8：后端实现

根据 OpenSpec 实现 Hono API：

```text
api/
  routes/
    documents.ts
    workspaces.ts
    search.ts
  services/
    document-service.ts
    permission-service.ts
    search-service.ts
  db/
    schema.ts
```

关键实现要求：

- 所有文档查询必须经过 permission-service。
- 搜索服务必须先计算用户可访问 workspace。
- 写操作必须写入 audit log。
- API 返回统一错误格式。

## 阶段 9：测试和代码审查

最后执行测试和审查：

```text
npm run typecheck
npm run test
npm run build
```

重点测试场景：

- 非成员访问文档返回 403。
- 普通成员不能修改文档。
- 搜索不会返回无权限文档。
- 归档文档默认不出现在列表。
- 文档修改会产生审计记录。

代码审查重点：

- 是否有绕过权限服务的查询。
- 错误信息是否泄露敏感信息。
- 数据库事务是否覆盖关键写入。
- 前端是否正确处理 401 / 403 / 500。
- 构建产物是否符合部署要求。

完成以上九个阶段后，一个 AI 驱动的项目知识库才形成从想法到交付的闭环。

## 架构师的控制点

在这类交付模式里，架构师要控制的是这些点：

- 边界：第一版范围、后续扩展、不可做事项。
- 规范：接口、数据、权限、错误、日志、测试。
- 质量：构建、测试、审查、性能和可访问性。
- 风险：安全、权限、数据一致性、回滚方案。
- 沉淀：文档、决策记录、复盘和可复用模板。

Codex 能加速执行，但不能替代这些判断。

## 参考资料

- [OpenAI Codex](https://developers.openai.com/codex/)
- [OpenAI Codex best practices](https://developers.openai.com/codex/learn/best-practices/)
- [OpenAI image generation guide](https://platform.openai.com/docs/guides/image-generation)
- [Next.js documentation](https://nextjs.org/docs)
- [Hono documentation](https://hono.dev/docs/)
- [Cursor rules documentation](https://cursor.com/docs/context/rules)
- [Claude Code overview](https://docs.anthropic.com/en/docs/claude-code/overview)

## 小结

以 Codex 为核心的开发交付，不是把工具堆在一起，而是建立一条有输入、有输出、有验收的工程流水线。

品牌阶段解决表达问题，选型阶段解决技术路径问题，架构阶段解决边界问题，规范阶段解决一致性问题，UI 阶段解决体验问题，前后端阶段解决实现问题，测试审查阶段解决质量问题。

当这些环节串起来，AI Coding 才不只是提效手段，而是一种可以支撑完整交付的工程方法。
