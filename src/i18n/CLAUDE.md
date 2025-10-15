# Internationalization System

This project uses a simple i18n system with three main tools:

## Translation Function (`t`)
For most text content. Keys are defined in `content.ts`.

```ts
const t = useTranslations(Astro.currentLocale);
const text = t("home.hero.header"); // "Test"
```

## Map Function (`t.map`)
For short text that relates to untranslated content (units, titles, etc).

```ts
const unit = t.map({ en: "kg", nl: "kg" });
const title = t.map({ en: "CEO", nl: "Directeur" });
```

## When Component
Last resort for direct HTML manipulation based on locale.

```astro
<When lang="en">English content</When>
<When lang="nl">Dutch content</When>
```

## Adding Content
Add new translations to `src/i18n/content.ts` in the `ui` object.