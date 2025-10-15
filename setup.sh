#!/bin/bash

# Pull the templates in to create the pages directory
stitchy json $1 -o src/pages

# Apply custom HTML -> Astro Parser, downloading remote images
# node ../astro-html-helper/dist/cli.js -d src/pages --image-dir src/assets/images

pnpm exec prettier src/pages --write