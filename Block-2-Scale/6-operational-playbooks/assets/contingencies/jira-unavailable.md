# Contingency: Jira Unavailable

Loaded when jira_get_issue fails (connection error, auth failure, ticket not found).

## Instructions

### Step 1: Assess

Note failure reason:
- Connection error
- Authentication failure
- Ticket not found
- Other

Check if spec files exist from earlier step.

### Step 2: Present Options & Recommendation

Present to user:

```
## Jira Unavailable

**Reason:** [failure reason]

Requirements cannot be fetched from Jira.

## Options

**A: Provide Task File**
User provides Jira task content or path to local file.
+ Full requirements available
+ Review proceeds normally
- Requires user action

**B: Infer from Specs**
Agent infers requirements from spec files.
+ Automated
- Only works if spec files exist
- May miss requirements not in specs

**C: Quality Only Review**
Continue without requirements. Focus on code quality only.
+ No delay
- Cannot verify requirements coverage
- Limited review scope

## Recommendation

Recommend **A** — provides most complete review.

Select option: A / B / C
```

### Step 3: Wait for Decision

Do not proceed until user responds with A, B, or C.

### Step 4: Execute

#### If A Selected

Request from user:

```
Provide Jira task content:
- Paste task content directly, OR
- Provide path to local file containing task details

Required information:
- Summary
- Requirements
- Acceptance criteria
```

Wait for user response.

If user provides path:
- Read file at provided path
- Extract requirements

If user provides content:
- Parse provided content
- Extract requirements

Produce output:

```
## Contingency Output

**Action:** User Provided Task
**Status:** Requirements loaded

**Summary:** [from user input]

**Requirements:**
[extracted from user input]

**Acceptance Criteria:**
[extracted from user input]

**Next:** Continue to Step 3
```

#### If B Selected

Check if spec files exist.

If no spec files:

```
## Cannot Proceed

No spec files found. Option B not available.

Select option: A / C
```

Wait for new decision.

If spec files exist:

Read all spec files.

Extract requirements and acceptance criteria from spec content.

Produce output:

```
## Contingency Output

**Action:** Inferred from Specs
**Status:** Requirements inferred

**Spec Files Used:**
[list]

**Inferred Requirements:**
[extracted from specs]

**Note:** Requirements may be incomplete. Verify with author if uncertain.

**Next:** Continue to Step 3
```

#### If C Selected

Mark review as quality-only. No requirements verification.

Produce output:

```
## Contingency Output

**Action:** Quality Only Review
**Status:** Proceeding without requirements

**Scope:**
- Code quality: Yes
- Requirements coverage: Skipped
- Test coverage: Yes (without requirement mapping)

**Note:** This review cannot verify requirements are met.

**Next:** Continue to Step 3
```