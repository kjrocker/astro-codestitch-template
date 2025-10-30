# Extract Translation Keys Command

You are tasked with extracting hardcoded text from Astro components and replacing it with translation keys.

This command works **interactively**, processing one page at a time to avoid being overwhelmed.

## Translation System Overview

This project uses a simple i18n system located in `src/i18n/`:
- `content.json` - Contains all translations in format: `{ "en": {...}, "nl": {...} }`
- `index.ts` - Provides `useTranslations()` function
- Translation keys follow pattern like `"home.header.title"` (semantic naming based on page/section)

## File Detection and Grouping

**Step 1:** Use terminal commands to find ALL Astro files and group by page:

```bash
find src/pages/_* -name "*.astro" -type f | sort
```

**Step 2:** Group files by their parent directory (page):
- Files in `src/pages/_index/` → `home` page
- Files in `src/pages/_about/` → `about` page
- Files in `src/pages/_menu/` → `menu` page
- etc.

**Step 3:** Process pages one at a time (see workflow below).

## Interactive Extraction Workflow

Process ONE PAGE at a time. For each page:

### 1. Present the page to the user

For the current page (e.g., `_index`):

a) List all component files found:
```
Page: home (_index)
Components:
  - RightAligned.astro
  - LeftAligned_2.astro
  - Contained.astro
  - Dropdown.astro
  - LeftAligned.astro
  - A4Card.astro
  - A2Column.astro
```

b) **Ask the user to provide semantic section names** for the components on this page.

Example prompt:
```
I found 7 components for the home page. Please provide descriptive section names for the translation keys.
For example, if LeftAligned.astro contains the hero section, you might name it "hero".

Current components:
- RightAligned.astro → [section name]?
- LeftAligned_2.astro → [section name]?
- Contained.astro → [section name]?
- Dropdown.astro → [section name]?
- LeftAligned.astro → [section name]?
- A4Card.astro → [section name]?
- A2Column.astro → [section name]?

Please provide names as a simple mapping (e.g., "RightAligned → features, LeftAligned_2 → testimonials, ...")
```

c) **Wait for user response** with the section name mappings.

### 2. Process all files for this page

Once you have the section names from the user:

a) **Determine the semantic page name:**
   - `_index` → `home`
   - `_about` → `about`
   - `_menu` → `menu`
   - `_reservations` → `reservations`
   - `_contact` → `contact`

b) For each component file in this page:
   - Read the file and identify hardcoded text:
     - Text inside HTML tags that isn't already using `t()` or `t.map()`
     - Hardcoded strings in attributes like `alt`, `title`, `placeholder`
     - Ignore: URLs, class names, technical identifiers, numbers

c) **Create translation keys** using the pattern:
   - `{pageName}.{userProvidedSectionName}.{descriptor}`
   - Example: User says `LeftAligned.astro → hero`, you create `home.hero.title`, `home.hero.description`, etc.
   - Descriptors: `title`, `description`, `heading`, `subheading`, `text`, `buttonText`, `imageAlt`, etc.

d) **Keep naming conventions:**
   - Use camelCase for section names
   - Use dot notation to separate levels
   - Make descriptors clear and concise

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

### 4. Update the Astro files

For each file in the current page:

a) **Add imports** (if not already present):
```astro
---
import { useTranslations } from "@i18n";
const t = useTranslations(Astro.currentLocale);
---
```

b) **Replace text** with `{t("key.name")}`

### 5. Move to next page

After completing extraction for one page:
- Report how many keys were added for that page
- Show which files were updated
- Ask if the user wants to continue to the next page
- If yes, repeat from step 1 with the next page
- If no, stop and let the user run the command again later

**IMPORTANT:** Only process one page at a time. This keeps the task manageable and ensures quality section naming.

## Important Notes

- Use the `find` command to get the complete file list
- Group by page before starting
- Always ask for section names before processing a page
- Process all components for a page together (not one at a time)
- Only translate user-facing text, not technical content
- Preserve HTML structure and Astro expressions
- After updating `content.json`, the user will run `/translate-keys` to fill in other languages

## Example Transformation

**User provides mapping:** `LeftAligned.astro → hero`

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
  <h1>{t("home.hero.title")}</h1>
  <p>{t("home.hero.description")}</p>
</section>
```

**content.json updated:**
```json
{
  "en": {
    "home.hero.title": "Welcome to Our Restaurant",
    "home.hero.description": "Serving delicious food since 1995"
  },
  "nl": {}
}
```

## Execution Flow

1. Run `find src/pages/_* -name "*.astro" -type f | sort` to get all files
2. Group files by page directory
3. Start with the first page (or ask user which page to start with)
4. Show component list and ask user for section names
5. Wait for user response
6. Extract keys from all components in that page using the provided names
7. Update `content.json` and Astro files
8. Report results and ask about next page
9. Repeat for each page until done or user stops

This interactive approach ensures:
- Better, more meaningful section names
- Manageable chunks of work
- User control over the process
- Less overwhelming for both you and the user
