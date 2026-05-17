---
name: code-review-resilient
description: Code review with operational playbooks for edge cases
tools: [bash, read, jira_get_issue]
---

# Code Review (Resilient)

Performs code review with built-in handling for common edge cases.

## Input

- Feature branch with Jira ID in name (format: [A-Z]+-[0-9]+)
- Main branch as comparison base

## Instructions

### Step 1: Extract Jira ID

```bash
git branch --show-current
```

Extract ticket ID from branch name.

### Step 2: Fetch Jira Ticket

Use jira_get_issue to retrieve ticket details.

If fetch fails (connection error, auth failure, ticket not found):
→ Load assets/contingencies/jira-unavailable.md

Extract:
- Summary
- Requirements
- Acceptance criteria

### Step 3: Get Diff

```bash
git diff main --numstat
```

### Step 4: Categorize Files

Execute scripts/categorize-files.sh with git diff --numstat output via stdin.

Script returns structured output:
- Production files (count, list)
- Test files (count, list)
- Config files (count, list)
- Total lines changed
- Large PR flag (true/false)

### Step 5: Check Large PR

If script output large_pr_flag is true:
→ Load assets/scenarios/large-pr.md

### Step 6: Read Modified Files

Read each file from categorized lists.

For each file note:
- What changed
- Initial observations
- Unclear dependencies or usages

### Step 7: Flag Unclear Areas

Identify areas where understanding is incomplete:
- Cannot determine intent
- Cannot trace dependencies
- Cannot assess impact

### Step 8: Expand Context If Needed

If flags exist from Step 7:
→ Load assets/procedures/context-expansion.md

### Step 9: Group Related Changes

Organize changes by:
- Feature area
- Shared dependencies
- Logical units

### Step 10: Assess

Evaluate:
- Code quality
- Requirements coverage
- Test coverage
- Potential issues

### Step 11: Produce Output

## Output

```
## Code Review

**Jira:** [ticket ID]
**Branch:** [branch name]
**Files Reviewed:** [count]

**Categorization:**
- Production: [count]
- Test: [count]
- Config: [count]

**Groups:**
- [group 1]: [files]
- [group 2]: [files]

**Assessment:**
- Quality: [summary]
- Requirements: [covered/gaps]
- Tests: [adequate/gaps]

**Issues:**
- [issue 1]
- [issue 2]

**Verdict:** [Pass / Needs Attention / Blockers Found]
```