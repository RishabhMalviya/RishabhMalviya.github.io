# rishabhmalviya.github.io

Personal website, built with [Quarto](https://quarto.org/docs/download/).

```bash
quarto preview --profile drafts --render all   # local server with live reload, drafts visible
quarto render     # build into _site/
```

## Writing

- Markdown post: `posts/<slug>/index.md`
- Notebook post: `posts/<slug>/index.ipynb`, with a raw first cell holding the front matter
- Project: `projects/<slug>/index.md` (`order` sets its position)

Keep images next to the file that uses them. Front matter:

```yaml
---
title: "My post"
date: 2026-12-28
categories: [reinforcement-learning]
draft: true   # remove to publish
---
```

Notebooks are not re-executed on build: run them and save with outputs before committing. For Plotly charts to
show up, add this to the notebook before plotting:

```python
import plotly.io as pio
pio.renderers.default = "notebook_connected"
```

`posts/notebook-demo` is a draft showing this.

## CV

`cv/cv.pdf` is what the site shows. `cv/cv.yml` is its RenderCV source.

## Deployment

A push to `main` runs `.github/workflows/publish.yml`, which publishes to the `gh-pages` branch.
