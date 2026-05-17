# Procedure: Context Expansion

Loaded when Step 7 produces flags for unclear areas.

## Input

Flagged areas from Step 7:
- File and location
- What is unclear (intent, dependency, impact)

## Instructions

### Step 1: Process Each Flag

For each flagged area:

#### 1.1 Identify Missing Context

Determine what prevents understanding:
- Unknown caller — who uses this code?
- Unknown dependency — what does this code use?
- Unknown impact — what does changing this affect?

#### 1.2 Search for References

Based on missing context type:

Unknown caller:
```bash
grep -r "function_name\|class_name" --include="*.ts" --include="*.js"
```

Unknown dependency:
```bash
grep -r "import.*from" [flagged_file]
```

Unknown impact:
```bash
grep -r "export.*\|module.exports" [flagged_file]
```

Note files containing references.

#### 1.3 Read Related Files

Read files identified in search.

Extract relevant context:
- How flagged code is used
- What flagged code depends on
- What depends on flagged code

#### 1.4 Reassess Understanding

Is understanding now complete?

If yes:
- Mark flag as resolved
- Note consulted files
- Move to next flag

If no:
- Identify what's still missing
- Repeat from 1.2 with new search

#### 1.5 Limit Expansion

Maximum 3 expansion iterations per flag.

If still unclear after 3 iterations:
- Mark flag as partially resolved
- Note what remains unclear
- Move to next flag

### Step 2: Produce Output

```
## Procedure Output

**Action:** Context Expansion
**Status:** Complete

**Resolved:**
- [flag 1]: [consulted files]
- [flag 2]: [consulted files]

**Partially Resolved:**
- [flag 3]: [what remains unclear]

**Context Files Consulted:**
- [full list]

**Next:** Continue to Step 9
```