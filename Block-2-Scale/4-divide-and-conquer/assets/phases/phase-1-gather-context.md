# Phase 1: Gather Context

## Objective

Collect and categorize all relevant information. No analysis.

## Steps

### Step 1: Extract Jira ID

Get current branch name and extract Jira ticket ID.

```bash
git branch --show-current
```

Ticket ID format: [A-Z]+-[0-9]+

### Step 2: Fetch Jira Ticket

Use jira_get_issue to retrieve ticket details.

Extract:
- Summary
- Description
- Acceptance criteria
- Requirements

### Step 3: Check Diff

Get list of changed files against main.

```bash
git diff main --name-only
```

### Step 4: Categorize Files

Sort changed files into:
- **Production files:** src/, lib/, app/
- **Test files:** test/, spec/, *.test.*, *.spec.*
- **Config files:** *.config.*, *.json, *.yml, *.yaml

### Step 5: Check for Spec Files

Look for specification or design documents related to changes.

```bash
find . -name "*.spec.md" -o -name "*.design.md"
```

## Output

```
## Context Gathered

**Status:** [full/partial]

**Jira Ticket:** [ID]
- Summary: [summary]
- Requirements: [list]

**Changed Files:**
- Production: [count]
- Test: [count]
- Config: [count]

**Changes Identified:**
- [file]: [added/modified/deleted]

**Spec Files:** [exist/missing]
```

## Next

Proceed to assets/phases/phase-2-analyze.md