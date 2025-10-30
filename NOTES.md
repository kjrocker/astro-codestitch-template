- There's a separate step for "take navigation/footer out, put it in the layout, and then apply the layout to everything"
- The navigation needs to be synced to the actual pages available
- Translation/extraction didn't extract from all pages/files (use find/ls to guarantee the correct list is generated?)
- Translation didn't use the CLI

# Process

- [] Select Navigation
  - [] Add to /components
  - [] Add support for props, isActive, etc.
- [] Select Footer
  - [] Add information from `config/site.json`