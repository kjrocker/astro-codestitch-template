- There's a separate step for "take navigation/footer out, put it in the layout, and then apply the layout to everything"
- The navigation needs to be synced to the actual pages available
- Translation/extraction didn't extract from all pages/files (use find/ls to guarantee the correct list is generated?)
- Translation didn't use the CLI

# Process

- [] Add information to `config/site.json`
- [] Select Navigation
  - [] Add to /components
  - [] Add support for props, isActive, etc.
- [] Select Footer
- [] Filling out the copy
  - [] Guided AI for English
  - [] Give components meaningful names with `./scripts/rename-astro.sh`
  - [] Extract english content into translation keys
  - [] Machine-translate those keys with `./scripts/translate.sh`

