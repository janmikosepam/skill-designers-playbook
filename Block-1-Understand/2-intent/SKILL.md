---
name: node-commit
description: Lint, test, and commit changes with a descriptive message following project conventions
tools: [bash, read]
---

# Node Commit

Automates the pre-commit workflow for Node.js projects.

# Instructions

### Step 1: Read Project Conventions

Check README.md or CONTRIBUTING.md for commit message conventions.

Use this context to guide commit message format.

### Step 2: Run Lint

Execute linter to check code style and catch issues.

```bash
npm run lint
```

If lint fails, stop and report errors.

### Step 3: Run Tests with Coverage

Execute test suite with coverage report.

```bash
npm run test:coverage
```

If tests fail or coverage drops below threshold, stop and report.

### Step 4: Check Diff

Review staged changes to understand what's being committed.

```bash
git diff --staged
```

### Step 5: Read Changed Files

Read full content of modified files to understand context beyond the diff.

This helps create more meaningful commit messages.

### Step 6: Create Commit

Generate a descriptive commit message based on:
- Project conventions from Step 1
- Nature of changes from Steps 4-5

```bash
git commit -m "(): "
```

Message should follow project conventions and summarize the actual changes.