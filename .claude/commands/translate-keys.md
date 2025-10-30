# Translate Keys Command

You are tasked with translating all missing translation keys in `content.json` using the translate-shell CLI.

## Translation System Overview

This project uses `src/i18n/content.json` which contains translations in the format:
```json
{
  "en": { "key": "English text" },
  "nl": { "key": "Dutch text" }
}
```

Supported locales are defined in `astro.config.mjs` under the `i18n.locales` array.

## Translation Workflow

### 1. Install translate-shell (if not present)

Check if the `./trans` executable exists in the project root:

```bash
test -f ./trans && echo "exists" || echo "not found"
```

If not found, download it:

```bash
wget https://git.io/trans -O trans && chmod +x ./trans
```

### 2. Identify source and target languages

Read `astro.config.mjs` to extract the locales array. Identify:
- Source language: Look at which language section in `content.json` has the most complete keys
- Target languages: All other locales from `astro.config.mjs`

### 3. Find missing translations

For each locale in the target languages:
- Compare keys in source language section vs target language section
- Identify any keys that exist in source but are missing in target

### 4. Translate each missing key

For EACH missing key in EACH target language:

a) Get the source text from `content.json`

b) Translate using translate-shell with brief mode:
```bash
./trans -b source_lang:target_lang "text to translate"
```

**IMPORTANT:** You MUST use the `./trans` command. Always use the CLI tool.

Examples:
```bash
./trans -b en:nl "Welcome to our restaurant"
./trans -b en:de "Book a table"
./trans -b en:fr "Contact us"
```

c) Add the translated text to the target language section in `content.json`

### 5. Verify completeness

After translating all keys:
- Ensure all locales have the exact same keys
- Ensure no keys are missing in any language section

### 6. Format the file

Run Prettier to format the updated JSON:

```bash
pnpm exec prettier --write src/i18n/content.json
```

## Important Notes

- **ALWAYS use `./trans` command**
- Process ALL target languages defined in `astro.config.mjs`
- Translate ALL missing keys - don't skip any
- Use brief mode (`-b` flag) for clean output
- The translate-shell tool handles special characters and context automatically

## Example

**Before (content.json):**
```json
{
  "en": {
    "home.hero.title": "Welcome",
    "home.hero.subtitle": "Great food awaits"
  },
  "nl": {
    "home.hero.title": "Welkom"
  }
}
```

**Commands to run:**
```bash
./trans -b en:nl "Great food awaits"
```

**After (content.json):**
```json
{
  "en": {
    "home.hero.title": "Welcome",
    "home.hero.subtitle": "Great food awaits"
  },
  "nl": {
    "home.hero.title": "Welkom",
    "home.hero.subtitle": "Geweldig eten wacht"
  }
}
```

## Execution

1. Ensure `./trans` is installed
2. Read `astro.config.mjs` to get all locales
3. Find all missing keys in each target language
4. For each missing key, run `./trans -b source:target "text"`
5. Add translations to `content.json`
6. Format with Prettier
7. Report how many keys were translated for each language
