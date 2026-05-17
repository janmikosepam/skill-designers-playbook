---
name: code-review-orchestrated
description: Orchestrates parallel code review using specialized agents
tools: [bash, read, jira_get_issue, agent]
---

# Code Review Orchestrator

Coordinates specialized review agents for comprehensive code review.

## Instructions

### Step 1: Extract Jira ID

Get current branch name and extract Jira ticket ID.

```bash
git branch --show-current
```

### Step 2: Fetch Requirements

Use jira_get_issue to retrieve ticket details.

Extract:
- Summary
- Requirements
- Acceptance criteria

### Step 3: Analyze Diff

Get list of changed files.

```bash
git diff main --name-only
```

Categorize into:
- Production files
- Test files
- Config files

### Step 4: Find Spec Files

Search for related specification documents.

```bash
find . -name "*.spec.md" -o -name "*.design.md"
```

### Step 5: Spawn Review Agents

Invoke all agents in single call with their required context:

```
agent:
  - security-reviewer:
      production_files: [list]
      config_files: [list]
  
  - test-quality-reviewer:
      production_files: [list]
      test_files: [list]
      requirements: [list]
  
  - production-quality-reviewer:
      production_files: [list]
      config_files: [list]
  
  - requirements-verifier:
      requirements: [list]
      spec_files: [list]
      production_files: [list]
```

Wait for all agents to complete.

### Step 6: Consolidate Results

Gather from agents:
- Security: status, findings by severity
- Test Quality: coverage status, gaps
- Production Quality: status, concerns
- Requirements: coverage status, blocking issues

### Step 7: Apply Decision Matrix

| Criteria | Weight | Status |
|----------|--------|--------|
| No blocking requirements issues | High | [yes/no] |
| No high security findings | High | [yes/no] |
| Test coverage adequate | Medium | [yes/no] |
| No major quality concerns | Medium | [yes/no] |
| Spec aligned | Low | [yes/no/na] |

**Verdict Rules:**
- Any High criteria fail → Request Changes
- All High pass, Medium fail → Approve with Comments
- All High and Medium pass → Approve

### Step 8: Deliver Review

## Output

```
## Code Review Complete

**Summary:**
[Overview of changes and review scope]

**Verdict:** [Approve / Approve with Comments / Request Changes]

**Rationale:**
[Decision matrix outcome]

**Security:**
- Status: [from agent]
- Key findings: [summary]

**Test Quality:**
- Status: [from agent]
- Key findings: [summary]

**Production Quality:**
- Status: [from agent]
- Key findings: [summary]

**Requirements:**
- Status: [from agent]
- Key findings: [summary]

**Action Items:**
- [ ] [Blocking item 1]
- [ ] [Blocking item 2]
```