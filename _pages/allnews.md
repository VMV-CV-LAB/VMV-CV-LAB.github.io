---
title: "计算机视觉前沿交叉实验室 - News"
layout: textlay
excerpt: "计算机视觉前沿交叉实验室 at UCSF."
sitemap: false
permalink: /allnews.html
---

# 实验室动态

<ul class="news-list">
{% for article in site.data.news %}
<li><time>{{ article.date }}</time><span>{{ article.headline | strip | news_highlight }}</span></li>
{% endfor %}
</ul>
