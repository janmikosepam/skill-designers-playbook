# Phase 4: Deliver

## Objective

Summarize findings. Apply decision matrix. Deliver verdict.

## Steps

### Step 1: Consolidate Findings

Gather from previous phases:
- Context status (full/partial)
- Requirements coverage
- Spec compliance
- Code quality issues (critical/major/minor)
- Test coverage status

### Step 2: Apply Decision Matrix

| Criteria | Weight | Status |
|----------|--------|--------|
| All requirements covered | High | [yes/no] |
| No critical issues | High | [yes/no] |
| Spec compliant | Medium | [yes/no/na] |
| Tests adequate | Medium | [yes/no] |
| No major issues | Low | [yes/no] |

**Verdict Rules:**
- Any critical issue → Request Changes
- Missing requirements + no critical → Request Changes
- All high criteria pass → Approve
- Medium criteria fail only → Approve with Comments

### Step 3: Formulate Review

Write review comment including:
- Summary of what was reviewed
- Key findings
- Verdict with rationale
- Action items if any

## Output

```
## Code Review Complete

**Summary:**
[One paragraph summary of changes and review]

**Verdict:** [Approve / Approve with Comments / Request Changes]

**Rationale:**
[Why this verdict based on decision matrix]

**Findings:**
- [Key finding 1]
- [Key finding 2]

**Action Items:**
- [ ] [Action 1]
- [ ] [Action 2]
```

## End

Review complete. Do not load additional phases.