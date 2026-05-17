# Hooks

> Turning narrative observation into structured evidence.

---

## The Real Problem

A skill running in Claude Code isn't a black box. You see the full
transcript, every tool call, every file read, every step of reasoning.
The visibility is rich.

The problem is that the visibility is **narrative**, not **structured**.

You can read one conversation and understand exactly what happened.
You can't read two hundred and see the pattern. The data is there —
buried in prose, scattered across sessions, lost when the window closes.

Hooks don't add observability. They add **shape** to the observability
you already have. They turn a stream of conversations into queryable
evidence — and they enforce the constraints that reduce variance.

Without hooks, every evolution decision is anecdotal.
With hooks, it's empirical.

---

## What a Hook Is

A **hook** is a defined point in a skill where:

- A measurement is **emitted** in structured form, OR
- A constraint is **enforced** before proceeding, OR
- A signal is **raised** for downstream systems

Hooks aren't magic. They're disciplined instrumentation:
*"At this point in the flow, record this fact in a form I can
aggregate later."*

---

## Where Hooks Live

Hooks attach at the natural seams of the fractal pattern — the same
boundaries that already structure the skill:

| Seam | What it captures |
|---|---|
| **Skill entry** | Invocation count, input shape |
| **Phase boundaries** | Phase duration, completion status |
| **Decision points** | Which option the user chose |
| **Asset loads** | Which scenarios / contingencies fired |
| **Output emission** | Contract conformance |

You don't invent where hooks go. The structure already shows you.
If a seam matters enough to organize the skill around it, it matters
enough to instrument.

---

## Three Kinds of Hooks

### Measurement hooks — *emit structured signal*

Record what happened in a queryable form. Don't interfere with
execution.

**Example:**
```
{ skill: "code-review", phase: "analyze", duration_ms: 4200 }
```

### Constraint hooks — *enforce a rule*

Validate before proceeding or returning. Reject outputs that violate
the contract.

**Example:** Reject a `pr-description` output that's missing the
Jira link.

### Signal hooks — *raise an event*

Notify on threshold breach. Trigger downstream automation.

**Example:** Alert when `context-expansion` fires more than three
times in a single run — that's a sign the skill is struggling to
understand.

---

## What To Extract

Start with the signals that reveal variance:

| Signal | What it reveals |
|---|---|
| **Invocation count** | Is the skill earning its place? |
| **Path frequency** | Which scenarios actually matter? |
| **Phase duration** | Where is time spent? |
| **Output conformance** | Is the contract holding? |
| **Correction rate** | How often does the human fix the output? |
| **Context expansion depth** | When does the skill struggle to understand? |

You don't need all of these. Pick the ones that point at the friction
you've already felt. Instrumentation follows pain, not the other way
around.

---

## Closing The Loop

Hooks aren't an end. They're how Sections 7 and 8 get fed.

```
Hooks emit structured signal
        ↓
Signals aggregate into evidence
        ↓
Patterns emerge:
  • Unused skill           → Retire     (Section 8)
  • Always-coupled skills  → Merge      (Section 8)
  • Two distinct paths     → Split      (Section 8)
  • Repeated friction      → Refine     (Section 8)
  • New repetition         → Discover   (Section 7)
```

The loop closes. Hooks generate the evidence that drives evolution.
Better skills generate cleaner signal. The practice compounds.

A hook that doesn't drive a decision is waste. Every signal should
answer a question you would actually act on.

---

## Reducing Variance

Once hooks reveal *where* variance lives, you have levers to reduce it:

| Lever | When to reach for it |
|---|---|
| **Tighten bounds** | Output shape varies wildly |
| **Extract a procedure** | Same operation done inconsistently |
| **Replace with a script** | Operation is deterministic but treated as judgment |
| **Add a scenario** | Edge case keeps surprising the skill |
| **Add a constraint hook** | Output contract gets violated |

Variance reduction isn't about removing flexibility. It's about
removing **unnecessary** flexibility — the kind that doesn't serve
the user.

The fractal pattern already tells you which flexibility is essential
(judgment) and which is incidental (drift). Constrain the
deterministic. Preserve the non-deterministic.

---

## Anti-Patterns

| Anti-pattern | What it looks like | Why it fails |
|---|---|---|
| **The dashboard graveyard** | Metrics nobody reads | Measurement without action |
| **Premature instrumentation** | Hooks before the skill stabilizes | You measure noise |
| **The constraint cage** | Hooks on everything | Skill becomes brittle |
| **Variance worship** | Targeting zero variance | Kills adaptability |
| **Vanity metrics** | Counting invocations as success | Use ≠ value |

---

## The Optimization Mindset

Three habits to build:

**Instrument where it hurts.**
Don't hook everything. Hook the seams where you've already felt
friction. Friction first, instrumentation second.

**Close every loop.**
A hook that doesn't drive a decision is waste. Every signal should
answer a question you'd act on. If you wouldn't change anything based
on the data, don't collect it.

**Constrain the deterministic, free the non-deterministic.**
The fractal pattern from Block 1 already tells you which is which.
Constraint hooks belong on output contracts and script-like steps.
They don't belong on the moments that require human judgment.

---

## Output Contract

When you instrument a skill, you should have:

- A small set of hooks attached at meaningful seams
- Structured signals that aggregate cleanly across runs
- A clear question each hook is answering
- A path from signal → decision → action

You should *not* have:

- Hooks on every step "for completeness"
- Metrics with no consumer
- Constraint hooks on judgment moments
- Instrumentation that predates the skill's stability

---

## Bridge — Closing Block 3

Discovery captures skills from repetition.
Evolution refines skills from evidence.
Optimization turns narrative observation into evidence — and reduces
variance where it doesn't serve you.

These aren't three techniques. They're one continuous loop:

```
        ┌─────────────────────────────────┐
        ▼                                 │
   Discover  →  Evolve  →  Optimize  ─────┘
   (capture)   (refine)    (measure)
```

The same OODA you saw in Block 1 for a single skill, now operating
across your entire skill practice.

That's the playbook.

Now let's see it run.