# Internationalization System

This project uses a simple i18n system with three main tools:

## Translation Function (`t`)
For most text content. Keys are defined in `content.json`.

```ts
const t = useTranslations(Astro.currentLocale);
```

```astro
<h1>{t("home.hero.header")}</h1>
```

## Map Function (`t.map`)
For short text that relates to untranslated text (numbers, names) *and* has HTML.

```astro
<p>
  <span class="number">500</span>
  {t.map({en: "thousand", nl: "duizend"})}
</p>
```

## When Component
Last resort for direct HTML manipulation based on locale.

```astro
<When lang="en">English content</When>
<When lang="nl">Dutch content</When>
```

## Adding Content
Add new translations to `src/i18n/content.json`. This JSON file is consumed by `index.ts` with full type safety - you'll get autocomplete for all translation keys and type errors for invalid keys.