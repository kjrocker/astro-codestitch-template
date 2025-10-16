#!/bin/bash

# Pull the templates in to create the pages directory
stitchy json "$@" -o src/pages 

# Apply custom HTML -> Astro Parser, downloading remote images
npx astro-html-helper -d src/pages --image-dir src/assets/images

# Format everything, obviously
pnpm exec prettier src/pages --write