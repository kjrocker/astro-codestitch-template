#!/bin/bash

# replace-string.sh - Find and replace strings in the src directory
# Usage: ./scripts/replace-string.sh <old-string> <new-string> [--dry-run]
#
# Examples:
#   ./scripts/replace-string.sh "hero.title" "homepage.hero.title"
#   ./scripts/replace-string.sh "old-key" "new-key" --dry-run

set -e

# Default values
DRY_RUN=false

# Parse arguments
if [ $# -lt 2 ]; then
    echo "Usage: $0 <old-string> <new-string> [--dry-run]"
    echo ""
    echo "Options:"
    echo "  --dry-run    Show what would be changed without modifying files"
    echo ""
    echo "Examples:"
    echo "  $0 \"hero.title\" \"homepage.hero.title\""
    echo "  $0 \"old-key\" \"new-key\" --dry-run"
    exit 1
fi

OLD_STRING="$1"
NEW_STRING="$2"

# Check for dry-run flag
if [ $# -eq 3 ] && [ "$3" = "--dry-run" ]; then
    DRY_RUN=true
fi

# Validate strings are different
if [ "$OLD_STRING" = "$NEW_STRING" ]; then
    echo "Error: Old and new strings are identical"
    exit 1
fi

# Check if src directory exists
if [ ! -d "src" ]; then
    echo "Error: src directory not found"
    exit 1
fi

echo "=========================================="
echo "String Replacement Tool"
echo "=========================================="
echo "Old string: '$OLD_STRING'"
echo "New string: '$NEW_STRING'"
echo "Search path: src/"
if [ "$DRY_RUN" = true ]; then
    echo "Mode: DRY RUN (no files will be modified)"
else
    echo "Mode: LIVE (files will be modified)"
fi
echo "=========================================="
echo ""

# Find all matching files in src directory
echo "Searching for occurrences in src/..."

MATCHING_FILES=$(grep -rl "$OLD_STRING" src/ 2>/dev/null || true)

if [ -z "$MATCHING_FILES" ]; then
    echo "No occurrences found."
    exit 0
fi

# Count files and occurrences
FILE_COUNT=$(echo "$MATCHING_FILES" | wc -l)
OCCURRENCE_COUNT=$(grep -r "$OLD_STRING" src/ 2>/dev/null | wc -l)

echo "Found $OCCURRENCE_COUNT occurrence(s) in $FILE_COUNT file(s):"
echo ""

# Show files with matches
while IFS= read -r file; do
    count=$(grep -c "$OLD_STRING" "$file" 2>/dev/null || true)
    echo "  $file ($count match(es))"
done <<< "$MATCHING_FILES"

echo ""

# Perform replacements
if [ "$DRY_RUN" = true ]; then
    echo "Dry run - no files modified"
else
    echo "Replacing..."

    while IFS= read -r file; do
        # Use sed to replace in-place
        # Different sed syntax for macOS vs Linux
        if [[ "$OSTYPE" == "darwin"* ]]; then
            # macOS
            sed -i '' "s|$OLD_STRING|$NEW_STRING|g" "$file"
        else
            # Linux
            sed -i "s|$OLD_STRING|$NEW_STRING|g" "$file"
        fi

        echo "  Updated: $file"
    done <<< "$MATCHING_FILES"

    echo ""
    echo "Done! Updated $FILE_COUNT file(s) with $OCCURRENCE_COUNT replacement(s)"
fi
