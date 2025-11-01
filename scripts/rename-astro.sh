#!/bin/bash

# rename-astro.sh - Rename an Astro file and update all imports
# Usage: ./scripts/rename-astro.sh <old-path> <new-filename>
#
# Example: ./scripts/rename-astro.sh src/pages/_about/A3Card.astro FeatureCard
# Example: ./scripts/rename-astro.sh src/pages/_about/A3Card.astro FeatureCard.astro

set -e

if [ $# -ne 2 ]; then
    echo "Usage: $0 <old-path> <new-filename>"
    echo "Example: $0 src/pages/_about/A3Card.astro FeatureCard"
    exit 1
fi

OLD_PATH="$1"
NEW_NAME="$2"

# Validate that old file exists
if [ ! -f "$OLD_PATH" ]; then
    echo "Error: File '$OLD_PATH' does not exist"
    exit 1
fi

# Validate that old path is an .astro file
if [[ ! "$OLD_PATH" =~ \.astro$ ]]; then
    echo "Error: Old path must be an .astro file"
    exit 1
fi

# Extract directory from old path
OLD_DIR=$(dirname "$OLD_PATH")
OLD_FILENAME=$(basename "$OLD_PATH" .astro)

# Add .astro extension to new name if not present
if [[ ! "$NEW_NAME" =~ \.astro$ ]]; then
    NEW_NAME="${NEW_NAME}.astro"
fi

# Extract new filename without extension
NEW_FILENAME=$(basename "$NEW_NAME" .astro)

# Construct new path in same directory as old file
NEW_PATH="${OLD_DIR}/${NEW_NAME}"

# Validate that new file doesn't exist
if [ -f "$NEW_PATH" ]; then
    echo "Error: File '$NEW_PATH' already exists"
    exit 1
fi

echo "Renaming: $OLD_FILENAME -> $NEW_FILENAME"
echo "Old path: $OLD_PATH"
echo "New path: $NEW_PATH"
echo ""

# Find all files that import this component
echo "Searching for imports..."
IMPORT_FILES=$(grep -rl "from.*['\"].*${OLD_FILENAME}.astro['\"]" . --include="*.astro" 2>/dev/null || true)

if [ -n "$IMPORT_FILES" ]; then
    echo "Found imports in:"
    echo "$IMPORT_FILES" | sed 's/^/  - /'
    echo ""

    # Update each file
    echo "Updating imports..."
    while IFS= read -r file; do
        # We need to handle different import path styles:
        # 1. Relative imports from different directories
        # 2. Update both the path and the imported name

        # Create a temporary file for sed operations
        TMP_FILE="${file}.tmp"

        # Pattern to match: import Name from "path/to/OldFile.astro"
        # We need to update both the imported name and the path

        # First, update the file path in the import statement
        # This handles paths like "../_about/A3Card.astro" or "./_about/A3Card.astro"
        sed -E "s|(['\"])(.*/)?${OLD_FILENAME}\.astro(['\"])|\\1\\2${NEW_FILENAME}.astro\\3|g" "$file" > "$TMP_FILE"

        # Second, update the imported component name (only if it matches the old filename)
        # This handles: import A3Card from "..." -> import FeatureCard from "..."
        sed -E "s|^(import\s+)${OLD_FILENAME}(\s+from\s+['\"].*${NEW_FILENAME}\.astro['\"])|\\1${NEW_FILENAME}\\2|g" "$TMP_FILE" > "${TMP_FILE}.2"

        mv "${TMP_FILE}.2" "$file"
        rm -f "$TMP_FILE"

        echo "  Updated: $file"
    done <<< "$IMPORT_FILES"
else
    echo "No imports found."
fi

# Move the file
echo ""
echo "Moving file..."

# Use git mv if in a git repo, otherwise regular mv
if git rev-parse --git-dir > /dev/null 2>&1; then
    git mv "$OLD_PATH" "$NEW_PATH"
    echo "  Moved: $OLD_PATH -> $NEW_PATH (using git mv)"
else
    mv "$OLD_PATH" "$NEW_PATH"
    echo "  Moved: $OLD_PATH -> $NEW_PATH"
fi

echo ""
echo "Done! Renamed $OLD_FILENAME to $NEW_FILENAME"
echo ""
echo "Summary:"
echo "  - File moved: $OLD_PATH -> $NEW_PATH"
if [ -n "$IMPORT_FILES" ]; then
    echo "  - Updated $(echo "$IMPORT_FILES" | wc -l) import(s)"
else
    echo "  - No imports to update"
fi
