# Skill Designer's Playbook

> Patterns and practices for designing AI skills that scale and evolve.

A structured reference for anyone building skills for AI agents — from
the anatomy of a single skill to the lifecycle of a skill practice.

This repo accompanies the talk **Wrangling AI: A Skill Designer's Playbook**
and contains the full written form of the playbook.

---

## Structure

The playbook is organized in three blocks. Each block looks at skills
through a different lens, and each section follows the same fractal
pattern: **Observe → Orient → Decide → Act.**

### Block 1 — Understand · *Skill Anatomy*
How a single skill is built.

- **Recognition** — when a skill should trigger
- **Intent** — what it's for and what it needs
- **Bounds** — what's in scope, what isn't, what it produces

### Block 2 — Scale · *Skill Orchestration*
How skills compose into systems.

- **Divide and Conquer** — phases organize work over time
- **Decentralized Command** — agents organize work across capability
- **Operational Playbooks** — scenarios, contingencies, procedures, scripts

### Block 3 — Evolve · *Skill Lifecycle*
How skills live, change, and improve.

- **Discovery** — capturing skills from repetition
- **Evolution** — refining skills from evidence
- **Optimization** — hooks that turn narrative into signal

---

## Core Principles

- **OODA at every level** — the same loop repeats fractally
- **Self-contained skills** — no hidden dependencies, clear bounds
- **Structured handoffs** — every component has an output contract
- **Don't guess — expand or escalate** — context loaded on demand
- **Scripts are deterministic** — judgment lives in scenarios and humans
- **Evolution needs evidence** — anecdote isn't a refactor justification
- **Hooks shape narrative into signal** — observability you can aggregate

---

## How To Read This

- **Linearly** — if you're new to skill design, read Block 1 → 2 → 3
- **By pressure** — jump to the section that matches the problem you're facing:
  - "How do I write a skill?" → Block 1
  - "How do I compose skills?" → Block 2
  - "How do I keep skills alive?" → Block 3
- **By artifact** — every section has examples and templates

---

## Companion Talk

The playbook was first presented as a 60-minute talk:
*Wrangling AI: A Skill Designer's Playbook*.

---

## Status

Living document. Patterns will evolve as the practice does.