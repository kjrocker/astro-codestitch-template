# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Template for rapidly building static landing pages and blogs in Astro using pre-built templates from CodeStitch as starting points. Templates are pulled, converted to Astro components, then customized as needed.

## Core Commands

| Command | Action |
|---------|--------|
| `pnpm dev` | Start development server at localhost:4321 |
| `pnpm build` | Build production site to ./dist/ |
| `./setup.sh [stitchy-args]` | Pull and process templates from `template.json` |

## Template Workflow

1. **Define templates** in `template.json` (page name → CodeStitch URLs)
2. **Pull templates** with `./setup.sh [args]` which:
   - Runs `stitchy json` to fetch HTML templates
   - Converts HTML to Astro via `astro-html-helper`
   - Downloads images to `src/assets/images/`
   - Auto-formats with Prettier
3. **Customize** the generated Astro components as needed

VSCode task "astro-html-helper: current file" processes individual files.

## Key Architecture

- **Multi-language**: Astro i18n with locale sub-directories. See `src/i18n/CLAUDE.md` for translation system details.
- **Template-driven**: Pages start from external templates but can be fully customized
- **Asset pipeline**: Images auto-downloaded and optimized
- **Static generation**: Builds to locale-specific paths in `dist/`