#!/usr/bin/env bash

# translate-missing.sh
# Identifies missing translation keys between source and target language
# and translates them using translate-shell (trans)
#
# Usage: ./translate-missing.sh SOURCE_LANG TARGET_LANG [CONTENT_JSON_PATH]
# Example: ./translate-missing.sh en nl
# Example: ./translate-missing.sh en fr src/i18n/content.json

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Default paths
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONTENT_JSON="${3:-$SCRIPT_DIR/src/i18n/content.json}"
TRANS_SCRIPT="$SCRIPT_DIR/trans"

# Validate arguments
if [ $# -lt 2 ]; then
    echo -e "${RED}Error: Missing required arguments${NC}"
    echo "Usage: $0 SOURCE_LANG TARGET_LANG [CONTENT_JSON_PATH]"
    echo "Example: $0 en nl"
    echo "Example: $0 en fr src/i18n/content.json"
    exit 1
fi

SOURCE_LANG="$1"
TARGET_LANG="$2"

# Validate files exist
if [ ! -f "$CONTENT_JSON" ]; then
    echo -e "${RED}Error: Content JSON file not found: $CONTENT_JSON${NC}"
    exit 1
fi

if [ ! -f "$TRANS_SCRIPT" ]; then
    echo -e "${RED}Error: Translation script not found: $TRANS_SCRIPT${NC}"
    echo "Make sure 'trans' is in the project root or install translate-shell"
    exit 1
fi

if ! command -v jq &> /dev/null; then
    echo -e "${RED}Error: jq is not installed${NC}"
    echo "Please install jq: https://stedolan.github.io/jq/download/"
    exit 1
fi

# Validate languages exist in JSON
if ! jq -e ".$SOURCE_LANG" "$CONTENT_JSON" > /dev/null 2>&1; then
    echo -e "${RED}Error: Source language '$SOURCE_LANG' not found in $CONTENT_JSON${NC}"
    exit 1
fi

if ! jq -e ".$TARGET_LANG" "$CONTENT_JSON" > /dev/null 2>&1; then
    echo -e "${YELLOW}Warning: Target language '$TARGET_LANG' not found in $CONTENT_JSON${NC}"
    echo -e "${BLUE}Creating new language entry for '$TARGET_LANG'${NC}"
fi

echo -e "${BLUE}=== Translation Missing Keys ===${NC}"
echo -e "${BLUE}Source Language: ${GREEN}$SOURCE_LANG${NC}"
echo -e "${BLUE}Target Language: ${GREEN}$TARGET_LANG${NC}"
echo -e "${BLUE}Content File: ${GREEN}$CONTENT_JSON${NC}"
echo ""

# Create temporary file for the updated JSON
TEMP_JSON=$(mktemp)
trap "rm -f $TEMP_JSON" EXIT

# Copy original content to temp file
cp "$CONTENT_JSON" "$TEMP_JSON"

# Get all keys from source language (preserving original order)
SOURCE_KEYS=$(jq -r ".$SOURCE_LANG | to_entries | .[].key" "$CONTENT_JSON")

# Get all keys from target language (empty array if language doesn't exist)
TARGET_KEYS=$(jq -r "if .$TARGET_LANG then .$TARGET_LANG | keys[] else empty end" "$CONTENT_JSON")

# Find missing keys
MISSING_KEYS=$(comm -23 <(echo "$SOURCE_KEYS" | sort) <(echo "$TARGET_KEYS" | sort))

# Count missing keys
if [ -z "$MISSING_KEYS" ]; then
    MISSING_COUNT=0
else
    MISSING_COUNT=$(echo "$MISSING_KEYS" | grep -c '^' || echo "0")
fi

if [ "$MISSING_COUNT" -eq 0 ]; then
    echo -e "${GREEN}✓ No missing keys found. All translations are up to date!${NC}"
    echo -e "${BLUE}Re-ordering existing keys to match source language...${NC}"

    # Still reorder the keys even if nothing is missing
    SOURCE_KEY_ORDER=$(jq -r ".$SOURCE_LANG | to_entries | .[].key" "$CONTENT_JSON")
    SORTED_TARGET=$(jq -n '{}'  )

    while IFS= read -r key; do
        if [ -z "$key" ]; then
            continue
        fi

        if jq -e ".$TARGET_LANG[\"$key\"]" "$TEMP_JSON" > /dev/null 2>&1; then
            VALUE=$(jq ".$TARGET_LANG[\"$key\"]" "$TEMP_JSON")
            SORTED_TARGET=$(echo "$SORTED_TARGET" | jq --arg k "$key" --argjson v "$VALUE" '. + {($k): $v}')
        fi
    done <<< "$SOURCE_KEY_ORDER"

    jq --argjson sorted "$SORTED_TARGET" ".$TARGET_LANG = \$sorted" "$TEMP_JSON" > "$TEMP_JSON.tmp" && mv "$TEMP_JSON.tmp" "$TEMP_JSON"
    cp "$TEMP_JSON" "$CONTENT_JSON"

    echo -e "${GREEN}✓ Keys reordered successfully!${NC}"
    exit 0
fi

echo -e "${YELLOW}Found $MISSING_COUNT missing key(s)${NC}"
echo ""

# Initialize target language object if it doesn't exist
if ! jq -e ".$TARGET_LANG" "$TEMP_JSON" > /dev/null 2>&1; then
    jq ".$TARGET_LANG = {}" "$TEMP_JSON" > "$TEMP_JSON.tmp" && mv "$TEMP_JSON.tmp" "$TEMP_JSON"
fi

# Translate each missing key
COUNTER=0
FAILED_KEYS=()

while IFS= read -r key; do
    if [ -z "$key" ]; then
        continue
    fi

    COUNTER=$((COUNTER + 1))

    # Get source text
    SOURCE_TEXT=$(jq -r ".$SOURCE_LANG[\"$key\"]" "$CONTENT_JSON")

    echo -e "${BLUE}[$COUNTER/$MISSING_COUNT]${NC} Translating key: ${YELLOW}$key${NC}"
    echo -e "  Source ($SOURCE_LANG): ${GREEN}$SOURCE_TEXT${NC}"

    # Translate the text
    # Using -brief for concise output, -no-ansi to avoid color codes
    TRANSLATED_TEXT=$("$TRANS_SCRIPT" -brief -no-ansi "$SOURCE_LANG:$TARGET_LANG" "$SOURCE_TEXT" 2>/dev/null || echo "")

    if [ -z "$TRANSLATED_TEXT" ]; then
        echo -e "  ${RED}✗ Translation failed${NC}"
        FAILED_KEYS+=("$key")
    else
        echo -e "  Target ($TARGET_LANG): ${GREEN}$TRANSLATED_TEXT${NC}"

        # Add the translation to the JSON
        # Escape the translated text for JSON
        ESCAPED_TEXT=$(echo "$TRANSLATED_TEXT" | jq -Rs .)
        jq ".$TARGET_LANG[\"$key\"] = $ESCAPED_TEXT" "$TEMP_JSON" > "$TEMP_JSON.tmp" && mv "$TEMP_JSON.tmp" "$TEMP_JSON"

        echo -e "  ${GREEN}✓ Added to $TARGET_LANG${NC}"

        # Small delay to avoid rate limiting
        sleep 0.5
    fi

    echo ""
done <<< "$MISSING_KEYS"

# Sort the keys in the target language to match the source order
echo -e "${BLUE}Sorting keys to match source language order...${NC}"

# Get the order of keys from source language (preserving original order)
SOURCE_KEY_ORDER=$(jq -r ".$SOURCE_LANG | to_entries | .[].key" "$CONTENT_JSON")

# Rebuild target language object with sorted keys
SORTED_TARGET=$(jq -n '{}'  )

while IFS= read -r key; do
    if [ -z "$key" ]; then
        continue
    fi

    # Check if key exists in target
    if jq -e ".$TARGET_LANG[\"$key\"]" "$TEMP_JSON" > /dev/null 2>&1; then
        VALUE=$(jq ".$TARGET_LANG[\"$key\"]" "$TEMP_JSON")
        SORTED_TARGET=$(echo "$SORTED_TARGET" | jq --arg k "$key" --argjson v "$VALUE" '. + {($k): $v}')
    fi
done <<< "$SOURCE_KEY_ORDER"

# Replace target language with sorted version
jq --argjson sorted "$SORTED_TARGET" ".$TARGET_LANG = \$sorted" "$TEMP_JSON" > "$TEMP_JSON.tmp" && mv "$TEMP_JSON.tmp" "$TEMP_JSON"

# Write back to original file
cp "$TEMP_JSON" "$CONTENT_JSON"

echo -e "${GREEN}✓ Translations written to $CONTENT_JSON${NC}"
echo ""

# Summary
SUCCESS_COUNT=$((MISSING_COUNT - ${#FAILED_KEYS[@]}))
echo -e "${BLUE}=== Summary ===${NC}"
echo -e "${GREEN}✓ Successfully translated: $SUCCESS_COUNT${NC}"

if [ ${#FAILED_KEYS[@]} -gt 0 ]; then
    echo -e "${RED}✗ Failed translations: ${#FAILED_KEYS[@]}${NC}"
    echo -e "${RED}Failed keys:${NC}"
    for key in "${FAILED_KEYS[@]}"; do
        echo -e "  - $key"
    done
    exit 1
fi

echo -e "${GREEN}All translations completed successfully!${NC}"
