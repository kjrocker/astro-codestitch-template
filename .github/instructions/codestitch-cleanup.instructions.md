---
applyTo: "**/*.astro"
---

# Picture Cleanup

Replace the `<picture>` tag and inner `<img>` tag with a `<Picture/>` component imported from `astro:assets`.
Extract the src string from remote URLs into variables in the frontmatter, and use these variables in the `<Picture/>` component.
