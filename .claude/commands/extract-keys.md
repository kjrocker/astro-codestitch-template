# Extract Translation Keys Command

You are tasked with extracting hardcoded text from Astro components and replacing it with translation keys.

## Translation System Overview

This project uses a simple i18n system located in `src/i18n/`:
- `content.json` - Contains all translations in format: `{ "en": {...}, "nl": {...} }`
- `index.ts` - Provides `useTranslations()` function
- Translation keys follow pattern like `"home.header.title"` (semantic naming based on page/section)

## File Detection

**IMPORTANT:** You must use terminal commands to find ALL Astro files. Use this exact command:

```bash
find src/pages/_* -name "*.astro" -type f
```

This finds all `.astro` files inside directories prefixed with `_` under `src/pages/` (like `_index/`, `_about/`, `_menu/`, etc.).

## Extraction Workflow

For EACH file found by the command above:

### 1. Identify hardcoded text

Read the file and look for:
- Text inside HTML tags that isn't already using `t()` or `t.map()`
- Hardcoded strings in attributes like `alt`, `title`, `placeholder`
- Ignore: URLs, class names, technical identifiers, numbers

### 2. Generate semantic translation keys

For each hardcoded text string:

a) **Determine the semantic page name:**
   - `_index` → `home`
   - `_about` → `about`
   - `_menu` → `menu`
   - `_reservations` → `reservations`
   - `_contact` → `contact`

b) **Create the key pattern:**
   - Start with page name: `home.*`, `about.*`, etc.
   - Add component/section context from the file content (e.g., `hero`, `services`, `aboutUs`, `whyChooseUs`)
   - Add semantic descriptor: `title`, `description`, `heading`, `text`, `buttonText`, etc.
   - Example: `home.hero.title`, `about.services.description`

c) **Keep existing naming convention:**
   - Use camelCase for middle sections
   - Use dot notation to separate levels
   - Make keys descriptive but concise

### 3. Update content.json

Add ONLY to the first language section (the source language) in `content.json`:

```json
{
  "en": {
    "existing.keys": "...",
    "new.key.name": "Extracted text here"
  },
  "nl": {
    "existing.keys": "..."
  }
}
```

Do NOT add to other language sections yet - that's handled by the `/translate-keys` command.

### 4. Update the Astro file

Replace hardcoded text with translation keys:

a) **Add imports** (if not already present):
```astro
---
import { useTranslations } from "@i18n";
const t = useTranslations(Astro.currentLocale);
---
```

b) **Replace text** with `{t("key.name")}`

### 5. Process ALL files

Repeat steps 1-4 for EVERY file returned by the find command.

## Important Notes

- Use the `find` command to get the complete file list
- Process ALL files found
- Use semantic key names based on page context and file name
- Only translate user-facing text, not technical content
- Preserve HTML structure and Astro expressions
- After updating `content.json`, the user will run `/translate-keys` to fill in other languages

## Example Transformation

**File:** `src/pages/_index/LeftAligned.astro`

**Before:**
```astro
<section>
  <h1>Welcome to Our Restaurant</h1>
  <p>Serving delicious food since 1995</p>
</section>
```

**After:**
```astro
---
import { useTranslations } from "@i18n";
const t = useTranslations(Astro.currentLocale);
---
<section>
  <h1>{t("home.leftAligned.title")}</h1>
  <p>{t("home.leftAligned.description")}</p>
</section>
```

**content.json updated:**
```json
{
  "en": {
    "home.leftAligned.title": "Welcome to Our Restaurant",
    "home.leftAligned.description": "Serving delicious food since 1995"
  },
  "nl": {}
}
```

## Execution

1. Run `find src/pages/_* -name "*.astro" -type f` to get ALL files
2. For each file, extract hardcoded text and create translation keys
3. Update `content.json` with source language text only
4. Update each Astro file to use `t()` function
5. Report which files were processed and how many keys were added
