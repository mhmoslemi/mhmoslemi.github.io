---
layout: page
permalink: /publications/
title: Publications
description: <h6>For the complete list, please see my <b><a href='https://scholar.google.com/citations?user=vfufSS0AAAAJ&hl=en'>Google Scholar Profile</a></b>.</h6>
years: [Preprints, 2026, 2024, Thesis]
nav: true
nav_order: 2
_styles: >
  .container { max-width: 800px; }
---

<!-- _pages/publications.md -->
<div class="publications">

{%- for y in page.years %}

  <h2 class="year">{{y}}</h2>
  {% bibliography --group_by none -f {{ site.scholar.bibliography }} -q @*[year={{y}}]* %}
{% endfor %}

</div>
