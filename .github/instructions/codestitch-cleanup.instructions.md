---
applyTo: "src/pages/_*/*.astro"
---

# Pictures

Replace the `<picture>` tag and inner `<img>` tag with a `<Picture/>` component imported from `astro:assets`.

Extract the src string from remote URLs into variables in the frontmatter, and use these variables in the `<Picture/>` component. Extend the existing frontmatter if present.

Preserve applied classes and alt text, remove static heights/widths.

## Example

Given the following code:

```html
<picture class="cs-picture">
  <source
    media="(max-width: 600px)"
    srcset="https://example.com/building.jpg"
  />
  <source
    media="(min-width: 601px)"
    srcset="https://example.com/building.jpg"
  />
  <img
    loading="lazy"
    decoding="async"
    src="https://example.com/building.jpg"
    alt="building"
    width="413"
    height="429"
  />
</picture>
```

Refactor to the following code:

```astro
---
/* Pre-Existing Frontmatter goes here. */
import { Picture } from 'astro:assets';
const building = 'https://example.com/building.jpg';
---
<Picture
  src={imageSrc}
  class="cs-picture"
  alt="building"
/>
```

# Images

Replace HTML `img` tags with `Image` from `astro:assets`. Remove static heights and widths.

Extract the src string from remote URLs into variables in the frontmatter, and use these variables in the `<Image/>` component. Extend the existing frontmatter if present.
