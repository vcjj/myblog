<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/">
    <html lang="zh-CN">
      <head>
        <meta charset="UTF-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title><xsl:value-of select="/rss/channel/title"/> RSS</title>
        <style>
          :root {
            --bg: #fbfaf7;
            --surface: #ffffff;
            --text: #20211f;
            --muted: #62675f;
            --border: #deded7;
            --accent: #176b5f;
          }

          * {
            box-sizing: border-box;
          }

          body {
            margin: 0;
            background: var(--bg);
            color: var(--text);
            font-family: Inter, ui-sans-serif, system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
            line-height: 1.75;
          }

          main {
            width: min(100% - 2rem, 820px);
            margin: 0 auto;
            padding: 4rem 0;
          }

          .eyebrow {
            margin: 0 0 0.6rem;
            color: var(--accent);
            font-size: 0.82rem;
            font-weight: 800;
            text-transform: uppercase;
          }

          h1 {
            margin: 0;
            font-size: clamp(2.1rem, 7vw, 4rem);
            line-height: 1.08;
          }

          .description {
            margin: 1rem 0 0;
            color: var(--muted);
            font-size: 1.08rem;
          }

          .subscribe {
            margin: 1.4rem 0 2.4rem;
            border: 1px solid var(--border);
            border-radius: 8px;
            padding: 1rem;
            background: var(--surface);
            color: var(--muted);
          }

          .subscribe code {
            color: var(--text);
            overflow-wrap: anywhere;
          }

          article {
            border-top: 1px solid var(--border);
            padding: 1.2rem 0;
          }

          h2 {
            margin: 0;
            font-size: 1.25rem;
            line-height: 1.35;
          }

          a {
            color: var(--accent);
            text-decoration-thickness: 0.08em;
            text-underline-offset: 0.2em;
          }

          p {
            margin: 0.45rem 0 0;
            color: var(--muted);
          }

          time {
            display: block;
            margin-top: 0.45rem;
            color: var(--muted);
            font-size: 0.92rem;
          }
        </style>
      </head>
      <body>
        <main>
          <p class="eyebrow">RSS Feed</p>
          <h1><xsl:value-of select="/rss/channel/title"/></h1>
          <p class="description"><xsl:value-of select="/rss/channel/description"/></p>
          <div class="subscribe">
            这是标准 RSS 订阅源。复制当前地址到 RSS 阅读器即可订阅：
            <code><xsl:value-of select="/rss/channel/link"/>rss.xml</code>
          </div>

          <xsl:for-each select="/rss/channel/item">
            <article>
              <h2>
                <a>
                  <xsl:attribute name="href"><xsl:value-of select="link"/></xsl:attribute>
                  <xsl:value-of select="title"/>
                </a>
              </h2>
              <p><xsl:value-of select="description"/></p>
              <time><xsl:value-of select="pubDate"/></time>
            </article>
          </xsl:for-each>
        </main>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
