#!/bin/bash
INPUT=$(cat)
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // ""' 2>/dev/null || echo "")

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"

if echo "$FILE_PATH" | grep -qE '\.js$' && echo "$FILE_PATH" | grep -qE '(src/|app\.js$|server\.js$)'; then
  cd "$PROJECT_DIR"
  npm test 2>&1 | tail -40
fi
