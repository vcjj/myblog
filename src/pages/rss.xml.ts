import rss from "@astrojs/rss";
import { getPublishedPosts } from "@lib/posts";
import { site } from "@lib/site";

export async function GET() {
  const posts = await getPublishedPosts();

  return rss({
    title: site.name,
    description: site.description,
    site: site.url,
    stylesheet: "/rss-styles.xsl",
    items: posts.map((post) => ({
      title: post.data.title,
      description: post.data.description,
      pubDate: post.data.date,
      link: `/blog/${post.id}`
    }))
  });
}
