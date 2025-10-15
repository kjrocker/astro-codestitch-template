#!/bin/bash

# Pull the templates in to create the pages directory
stitchy json $1 -o src/pages -l nl -l de

# Apply custom HTML -> Astro Parser, downloading remote images
npx astro-html-helper -d src/pages --image-dir src/assets/images

# Format everything, obviously
pnpm exec prettier src/pages --write