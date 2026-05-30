import { getCollection } from "astro:content";

export type BlogPost = Awaited<ReturnType<typeof getPublishedPosts>>[number];

export async function getPublishedPosts() {
  const posts = await getCollection("blog", ({ data }) => !data.draft);

  return posts.sort((a, b) => b.data.date.getTime() - a.data.date.getTime());
}

export function getAllTags(posts: BlogPost[]) {
  const tagCounts = new Map<string, number>();

  for (const post of posts) {
    for (const tag of post.data.tags) {
      tagCounts.set(tag, (tagCounts.get(tag) ?? 0) + 1);
    }
  }

  return [...tagCounts.entries()]
    .map(([name, count]) => ({ name, count, href: `/tags/${encodeURIComponent(name)}` }))
    .sort((a, b) => a.name.localeCompare(b.name, "zh-CN"));
}

export function formatDate(date: Date) {
  return new Intl.DateTimeFormat("zh-CN", {
    year: "numeric",
    month: "long",
    day: "numeric"
  }).format(date);
}

export function getReadingTime(body = "") {
  const chineseChars = body.match(/[\u4e00-\u9fa5]/g)?.length ?? 0;
  const words = body.replace(/[\u4e00-\u9fa5]/g, "").match(/\b[\w'-]+\b/g)?.length ?? 0;
  const minutes = Math.max(1, Math.ceil((chineseChars / 350) + (words / 220)));

  return `${minutes} 分钟阅读`;
}
