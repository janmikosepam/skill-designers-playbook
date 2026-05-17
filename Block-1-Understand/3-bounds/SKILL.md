---
name: pr-description
description: Generate structured PR description from branch changes
tools: [bash, read]
---

# PR Description

Generates a pull request description following team template.

# Instructions

### Step 1: Get Branch Context

Identify current branch and its commits against main.

```bash
git log main..HEAD --oneline
```

### Step 2: Read Changed Files

Review modified files to understand scope of changes.

```bash
git diff main..HEAD --name-only
```

Read key files for context.

### Step 3: Run Lint

```bash
npm run lint
```

Note result for Testing section.

### Step 4: Run Tests

```bash
npm run test:coverage
```

Note result for Testing section.

### Step 5: Generate Description

Create PR description using the template located in assets/templates/pr-description.md.

Output must match the template format exactly.

Do not add sections not in template.

Do not skip required sections.