# Translation Command

You are tasked with extracting hardcoded text from Astro components, replacing it with translation keys, and auto-translating to all supported languages.

## Translation System Overview

This project uses a simple i18n system located in `src/i18n/`:
- `content.json` - Contains all translations in format: `{ "en": {...}, "nl": {...} }`
- `index.ts` - Provides `useTranslations()` function
- Translation keys follow pattern like `"home.header.title"` (semantic naming based on page/section)
- **Supported locales** are defined in `astro.config.mjs` under `i18n.locales` array

## Translation Workflow

Follow these steps in order:

### 1. Install translate-shell (if not present)

Check if `./trans` executable exists. If not, download it:
```bash
wget https://git.io/trans -O trans && chmod +x ./trans
```

### 2. Find Astro files with hardcoded text

Search all `.astro` files under `src/` for hardcoded text that needs translation. Look for:
- Text inside HTML tags that isn't already using `t()` or `t.map()`
- Hardcoded strings in attributes like `alt`, `title`, `placeholder`
- Ignore: URLs, class names, technical identifiers, numbers

### 3. Extract and replace text with translation keys

For each hardcoded text string found:

a) **Generate a semantic translation key** following the pattern:
   - Use file path as guide (e.g., `src/pages/index.astro` → `home.*`)
   - Use semantic names for common pages (index → home, about → about, etc.)
   - Include section context (e.g., `home.hero.title`, `about.team.description`)
   - Keep existing naming convention style

b) **Add to content.json** - initially add only to the first/source language section with the extracted text

c) **Replace in Astro file**:
   - Import `useTranslations` if not already imported: `import { useTranslations } from "@i18n";`
   - Add translation function: `const t = useTranslations(Astro.currentLocale);`
   - Replace hardcoded text with `{t("new.key.here")}`

### 4. Translate to other languages using translate-shell

Read `astro.config.mjs` to get all locales from the `i18n.locales` array.

For each new translation key, translate from the source language to all other target languages using translate-shell:

```bash
./trans -b source:target "text here"
```

Add each translation to the corresponding locale section in `content.json`.

### 5. Format and verify

a) Format the updated files with Prettier:
   ```bash
   pnpm exec prettier --write src/i18n/content.json
   ```

b) Verify TypeScript types are correct:
   ```bash
   pnpm exec tsc --noEmit
   ```

## Important Notes

- Use semantic key names based on page context, not literal file paths
- Only translate user-facing text, not technical content
- Preserve HTML structure and Astro expressions
- Keep translations brief and contextually appropriate
- If a string is very short and relates to untranslated content (numbers/names), consider using `t.map()` instead
- For HTML-heavy sections that differ greatly between languages, consider using `<When lang="...">` component

## Example Transformation

**Before (hardcoded):**
```astro
---
// src/pages/index.astro
---
<section>
  <h1>Welcome to Our Site</h1>
  <p>We provide excellent services</p>
</section>
```

**After (translated):**
```astro
---
// src/pages/index.astro
import { useTranslations } from "@i18n";
const t = useTranslations(Astro.currentLocale);
---
<section>
  <h1>{t("home.hero.title")}</h1>
  <p>{t("home.hero.description")}</p>
</section>
```

**content.json updated:**
```json
{
  "en": {
    "home.hero.title": "Welcome to Our Site",
    "home.hero.description": "We provide excellent services"
  },
  "nl": {
    "home.hero.title": "Welkom op Onze Site",
    "home.hero.description": "Wij bieden uitstekende diensten"
  }
}
```

## Execution

Now scan all `.astro` files under `src/`, extract hardcoded text, create translation keys, update `content.json`, and translate to all supported languages.
