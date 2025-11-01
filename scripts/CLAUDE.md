# Scripts

Utility scripts for common development tasks.

## rename-astro.sh

Rename Astro component files and automatically update all import statements.

```bash
./scripts/rename-astro.sh <old-path> <new-filename>
```

**Examples:**
```bash
./scripts/rename-astro.sh src/pages/_about/A3Card.astro FeatureCard
./scripts/rename-astro.sh src/components/Hero.astro MainHero.astro
```

- Keeps file in same directory
- Updates all imports across the codebase
- Uses `git mv` to preserve history
- `.astro` extension optional

## replace-string.sh

Find and replace strings across all files in `src/`.

```bash
./scripts/replace-string.sh <old-string> <new-string> [--dry-run]
```

**Examples:**
```bash
./scripts/replace-string.sh "hero.title" "homepage.hero.title"
./scripts/replace-string.sh "old-key" "new-key" --dry-run
```

- Searches all files in `src/` directory
- Use `--dry-run` to preview changes
- Useful for updating translation keys

## translate-missing.sh

Identify and translate missing i18n keys using translate-shell.

```bash
./scripts/translate-missing.sh <source-lang> <target-lang>
```

**Examples:**
```bash
./scripts/translate-missing.sh en nl
./scripts/translate-missing.sh en fr
```

- Compares source and target language keys
- Auto-translates missing keys
- Maintains key order matching source language
- Requires `jq` and `trans` (translate-shell)
