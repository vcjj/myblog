# 王的技术札记

一个基于 Astro + Markdown 的个人技术博客。

## 功能

- Markdown 内容集合
- 首页、文章列表、文章详情、标签、归档
- RSS、站点地图、基础 SEO 和 Open Graph
- 代码高亮、阅读时间、上一篇/下一篇
- 过滤 `draft: true` 草稿文章

## 开发

```bash
npm install
npm run dev
```

访问 `http://localhost:4321`。

## 构建

```bash
npm run build
npm run preview
```

## 写文章

在 `src/content/blog/` 下新增 Markdown 文件：

```md
---
title: "文章标题"
description: "文章摘要"
date: 2026-05-28
tags: ["Astro", "写作"]
draft: false
---

正文内容。
```

## 主题标签

主题标签不用单独建表或配置文件，系统会从所有已发布文章的 `tags` 字段自动聚合：

- `/tags` 展示全部标签和文章数量。
- `/tags/某个标签` 展示该标签下的文章。
- `draft: true` 的文章不会进入标签统计。

建议保持标签数量克制，例如 `Astro`、`工程实践`、`知识管理` 这类稳定主题。

## RSS

RSS 地址是 `/rss.xml`。它同样读取所有 `draft: false` 的文章，并输出标题、摘要、发布时间和文章链接。

浏览器直接打开 RSS 时可能只显示 XML 文本，或看起来像空白页；用 Feedly、Inoreader、NetNewsWire 等 RSS 阅读器订阅会更直观。

## 部署

项目默认输出静态站点，Vercel 和 Netlify 可以直接使用：

- 构建命令：`npm run build`
- 输出目录：`dist`

上线前请把 `astro.config.mjs` 和 `src/lib/site.ts` 里的 `https://example.com` 改成你的真实域名。
