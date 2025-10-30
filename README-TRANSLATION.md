# Translation Script

Automated translation tool for the i18n system using [translate-shell](https://github.com/soimort/translate-shell) and `jq`.

## Overview

The `translate-missing.sh` script automatically:
1. Identifies missing translation keys between a source and target language
2. Translates the missing keys using translate-shell (Google Translate API)
3. Adds the translations back to `content.json`
4. Sorts keys to match the source language order

## Requirements

- **jq**: JSON command-line processor
  - Install: `sudo apt install jq` (Debian/Ubuntu) or see [jq download](https://stedolan.github.io/jq/download/)
- **translate-shell**: Already included in the project root as `./trans`
  - Source: https://github.com/soimort/translate-shell

## Usage

```bash
./translate-missing.sh SOURCE_LANG TARGET_LANG [CONTENT_JSON_PATH]
```

### Examples

Translate missing English keys to Dutch:
```bash
./translate-missing.sh en nl
```

Translate missing English keys to French:
```bash
./translate-missing.sh en fr
```

Translate with custom content.json path:
```bash
./translate-missing.sh en de src/i18n/content.json
```

## How It Works

1. **Compare Keys**: The script compares all keys in the source language with the target language
2. **Identify Missing**: Uses `comm` to find keys present in source but not in target
3. **Translate**: For each missing key:
   - Extracts the source text
   - Calls `./trans` to translate the text
   - Adds the translation to the target language
4. **Sort & Save**: Reorders target language keys to match source language order and saves

## Features

- **Colored Output**: Visual feedback with color-coded status messages
- **Progress Tracking**: Shows current progress (e.g., `[5/14]`)
- **Error Handling**: Reports failed translations at the end
- **Rate Limiting**: Includes 0.5s delay between translations to avoid API limits
- **Key Ordering**: Maintains consistent key order across languages
- **Safe**: Creates temporary file and only overwrites on success

## Output Example

```
=== Translation Missing Keys ===
Source Language: en
Target Language: de
Content File: /home/kevin/Developer/former-fusion/src/i18n/content.json

Found 14 missing key(s)

[1/14] Translating key: reservations.banner.title
  Source (en): Our Complete Menu
  Target (de): Unser komplettes Menü
  ✓ Added to de

...

=== Summary ===
✓ Successfully translated: 14
All translations completed successfully!
```

## Translation Quality

The script uses Google Translate via translate-shell. While convenient for initial translations, you should:
- **Review translations** for accuracy and context
- **Adjust** any awkward phrasings
- **Consider cultural nuances** that machine translation might miss

For Lorem ipsum text, the translation may not be meaningful - consider replacing with actual content.

## Language Codes

Common language codes (ISO 639-1):
- `en` - English
- `nl` - Dutch
- `fr` - French
- `de` - German
- `es` - Spanish
- `it` - Italian
- `pt` - Portuguese
- `ja` - Japanese
- `zh` - Chinese

See [translate-shell documentation](https://github.com/soimort/translate-shell#languages) for full list.

## Troubleshooting

### "jq is not installed"
Install jq: https://stedolan.github.io/jq/download/

### "Translation failed"
- Check internet connection
- Google Translate may have rate limits - wait and retry
- Verify the language codes are valid

### "Source language not found"
The source language doesn't exist in content.json. Add it manually first.

## Manual Translation

For more control, you can manually translate specific phrases:

```bash
# Translate a single phrase
./trans en:nl "Welcome to our restaurant"

# Brief output (just the translation)
./trans -brief en:nl "Welcome to our restaurant"

# Multiple target languages
./trans en:nl+fr+de "Welcome"
```

## Integration with Workflow

Add to your development workflow:

```bash
# After adding new English keys
./translate-missing.sh en nl
./translate-missing.sh en fr
./translate-missing.sh en de

# Then review and commit
git add src/i18n/content.json
git commit -m "Add translations for new keys"
```
