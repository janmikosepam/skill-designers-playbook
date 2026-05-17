# Scenario: Large PR

Loaded when categorization script outputs large_pr_flag: true.

## Instructions

### Step 1: Assess

Review script output:
- Total files changed
- Total lines changed
- Distribution across production/test/config

Review Jira requirements:
- Core functionality touched
- Security implications
- Risk level

Identify:
- Independent feature areas
- Critical paths
- Low-risk supporting changes

### Step 2: Present Options & Recommendation

Present to user:

```
## Large PR Detected

**Size:** [X] files, [Y] lines changed

**Distribution:**
- Production: [count]
- Test: [count]
- Config: [count]

## Options

**A: Split PR**
Author splits PR into smaller focused chunks.
+ Best review quality
- Delays completion
- Requires author action

**B: Parallel Review**
Distribute files across agents for full coverage.
+ Maintains full coverage
+ Automated
- Higher resource usage

**C: Light Review**
Focus on files related to Jira requirements.
+ Faster completion
- May miss issues in low-priority areas

## Recommendation

Based on [assessment factors], recommend **[A/B/C]** because [reasoning].

Select option: A / B / C
```

### Step 3: Wait for Decision

Do not proceed until user responds with A, B, or C.

### Step 4: Execute

#### If A Selected

Analyze categorization for logical split points.

Group files by:
- Feature area
- Shared dependencies
- Independent units

Present to user:

```
## Splitting Guidance

Suggested chunks:

**Chunk 1: [description]**
[files]

**Chunk 2: [description]**
[files]

**Chunk 3: [description]**
[files]

Action required: Split PR and re-run review on each chunk.
```

Produce output:

```
## Scenario Output

**Action:** Split PR
**Status:** Review paused
**Guidance:** Provided
**Next:** Re-run skill after PR is split
```

#### If B Selected

Divide files into subsets of manageable size (10 files maximum per agent).

In one agent tool call, spawn one agent per subset.

All agents receive:
- Their assigned file subset
- Requirements from Jira

All agents execute same instructions:
- Read assigned files
- Flag unclear areas
- Expand context if needed
- Assess quality and requirements coverage
- Return structured findings

Agents run in parallel.

Wait for all agents to complete.

Consolidate findings from all agents into single result.

Produce output:

```
## Scenario Output

**Action:** Parallel Review
**Agents Spawned:** [count]
**Status:** Complete

**Findings:**
[consolidated from all agents]

**Next:** Skip to Step 9
```

#### If C Selected

Map Jira requirements to files.

For each requirement, identify files that directly address it. Mark as critical.

Remaining files mark as supporting.

Produce output:

```
## Scenario Output

**Action:** Light Review
**Status:** Prioritization complete

**Critical Files (full review depth):**
[files mapped to requirements]

**Supporting Files (check obvious issues only):**
[remaining files]

**Next:** Skip to Step 6 with prioritized list
```