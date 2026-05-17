# Phase 2: Analyze

## Objective

Map requirements to changes. Verify compliance. No judgment on code quality yet.

## Steps

### Step 1: Read Modified Files

Read full content of each production file identified in Phase 1.

Understand what each change does.

### Step 2: Map Requirements to Changes

For each requirement from Jira ticket:
- Identify which files address it
- Mark as: covered / partially covered / not addressed

### Step 3: Verify Spec Compliance

If spec files exist:
- Compare implementation against specification
- Identify drift or deviations
- Note any undocumented behavior

If no spec files:
- Note absence
- Flag for potential documentation need

## Output

```
## Analysis Complete

**Requirements Coverage:**
- [Requirement 1]: [covered/partial/missing] — [files]
- [Requirement 2]: [covered/partial/missing] — [files]

**Spec Compliance:**
- Status: [compliant/drift detected/no spec]
- Deviations: [list or none]

**Unmapped Changes:**
- [changes not tied to any requirement]

**Gaps:**
- [missing requirements coverage]
- [undocumented behavior]
```

## Next

Proceed to assets/phases/phase-3-code-quality.md