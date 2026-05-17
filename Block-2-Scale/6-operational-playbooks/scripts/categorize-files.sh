#!/bin/bash

# Input: git diff --numstat output via stdin
# Output: structured categorization with large-pr flag

PROD_FILES=()
TEST_FILES=()
CONFIG_FILES=()

PROD_LINES=0
TEST_LINES=0
CONFIG_LINES=0

LARGE_PR_FILE_THRESHOLD=20
LARGE_PR_LINE_THRESHOLD=1000

while read -r added removed filepath; do
  [[ "$filepath" == "" ]] && continue
  [[ "$added" == "-" ]] && added=0
  [[ "$removed" == "-" ]] && removed=0
  
  lines=$((added + removed))
  
  case "$filepath" in
    *.test.*|*.spec.*|test/*|tests/*|__tests__/*)
      TEST_FILES+=("$filepath")
      TEST_LINES=$((TEST_LINES + lines))
      ;;
    *.config.*|*.json|*.yml|*.yaml|.*)
      CONFIG_FILES+=("$filepath")
      CONFIG_LINES=$((CONFIG_LINES + lines))
      ;;
    *)
      PROD_FILES+=("$filepath")
      PROD_LINES=$((PROD_LINES + lines))
      ;;
  esac
done

TOTAL_FILES=$$(( $${#PROD_FILES[@]} + $${#TEST_FILES[@]} + $${#CONFIG_FILES[@]} ))
TOTAL_LINES=$(( PROD_LINES + TEST_LINES + CONFIG_LINES ))

if [[ $$TOTAL_FILES -gt $$LARGE_PR_FILE_THRESHOLD ]] || [[ $$TOTAL_LINES -gt $$LARGE_PR_LINE_THRESHOLD ]]; then
  LARGE_PR_FLAG="true"
else
  LARGE_PR_FLAG="false"
fi

cat <<EOF
## Categorization

**Production:**
- Count: ${#PROD_FILES[@]}
- Lines: ${PROD_LINES}
- Files: ${PROD_FILES[*]}

**Test:**
- Count: ${#TEST_FILES[@]}
- Lines: ${TEST_LINES}
- Files: ${TEST_FILES[*]}

**Config:**
- Count: ${#CONFIG_FILES[@]}
- Lines: ${CONFIG_LINES}
- Files: ${CONFIG_FILES[*]}

**Total:**
- Files: ${TOTAL_FILES}
- Lines: ${TOTAL_LINES}

**Large PR:** ${LARGE_PR_FLAG}
EOF