---
applyTo: "src/pages/_*/*.astro"
---

# Refactor `<picture>` and `<img>` to Astro Components

1. **Preserve the original frontmatter**  
   Always keep the original frontmatter (including comments) at the top of the file.

2. **Assign remote image URLs to variables**  
   For each remote image or icon, assign its URL to a variable at the top of the file. Example:

   ```astro
   const building16 = "https://example.com/building16.jpg";
   const angleArrow = "https://example.com/angle-arrow.svg";
   ```

3. **Replace the `<picture>` block**  
   Change the original `<picture>` element and its contents to use the Astro `<Picture />` component:

   - Set `src` to your image variable (e.g., `building16`).
   - **If the image is a raster image (JPG, PNG, etc.), add `formats={["webp"]}`. Do not add this for SVGs.**
   - Set `alt` as before.
   - Use `pictureAttributes={{ class: "cs-picture" }}` to keep the class.
   - Preserve any pre-existing style classes.
   - **Preserve any `width` and `height` attributes** from the original `<img>` as props on `<Picture />`.

4. **Replace the `<img>` icon**  
   Change the `<img>` tag for the icon to the Astro `<Image />` component:
   - Set `src` to your icon variable (e.g., `angleArrow`).
   - Set `alt` as before.
   - **Preserve any `width` and `height` attributes** from the original `<img>` as props on `<Image />`.
   - **Do not add `formats` for SVGs.**

**Example:**

```astro
---
// <Original File Frontmatter>
import { Picture } from "astro:assets";
const building16 = "https://example.com/building16.jpg";
const angleArrow = "https://example.com/angle-arrow.svg";
---

<Picture
  class="<pre-existing img class, if present>"
  src={building16}
  formats={["webp"]}
  alt="<original alt text>"
  pictureAttributes={{ class: "<pre-existing picture class, if present>" }}
  width={1800}
  height={860}
/>

<Image class="<pre-existing class name, if present>" src={angleArrow} alt="<original alt text>" width={24} height={24} />
```

**Tip:**  
Make sure to import `Picture` and `Image` from `astro:assets` at the top of your file.
