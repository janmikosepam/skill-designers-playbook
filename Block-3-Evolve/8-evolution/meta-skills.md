# Meta-Skills

> Skills that take care of the skills you wrote.

---

## What They Are

A **meta-skill** is a skill whose subject is *another skill*.

| Regular skill | Meta-skill |
|---|---|
| Acts on code, docs, tickets | Acts on SKILL.md files |
| Output: work product | Output: improved skill |
| Audience: the agent doing work | Audience: the skill author |

`skill-creator` was your first meta-skill — it captured skills from
evidence. The rest of the family helps you **evolve** them.

The same anatomy from Block 1 applies. Meta-skills have intent, bounds,
inputs, outputs. They follow the same fractal pattern. The only thing
that changes is the subject.

---

## Why Skills Drift

The skill you captured last month is already wrong. Three forces erode
it:

| Force | Symptom |
|---|---|
| **Requirement drift** | The team changed the PR template; the skill didn't |
| **Edge case accumulation** | Three new scenarios appeared in real use |
| **Scope creep** | The skill quietly absorbed work that doesn't belong |

If you don't evolve the skill, it stops being trusted. People stop
invoking it. It dies of neglect — and the work it captured drifts back
into ad-hoc prompting.

---

## The Evolution Loop

Same OODA pattern, applied to a skill:

```
Observe   → Watch the skill in use (failures, corrections, workarounds)
Orient    → Identify the pattern (drift? edge case? scope?)
Decide    → Choose the operation (refine? split? merge? retire?)
Act       → Apply the meta-skill
```

The trigger is not a calendar. The trigger is **friction in use**.

---

## The Four Operations

Four meta-skills, each addressing a different kind of drift.

### Refine — *the skill is right, but imprecise*

The shape is correct. The details have rotted.

- Tighten bounds that became ambiguous
- Clarify steps that the agent keeps misreading
- Update templates to match current conventions
- Add a scenario that has appeared three times

**Trigger:** *"It mostly works, but I keep correcting the same small thing."*

### Split — *the skill grew two heads*

One skill is doing two jobs. The bounds blurred. Half the time you
only want half of what it does.

- Identify the two distinct shapes hiding inside
- Extract the second shape into its own skill
- Re-bound both halves cleanly

**Trigger:** *"Sometimes I only want half of what this skill does."*

### Merge — *two skills became one shape*

Two skills overlap so much that they always run together, load the
same context, produce coupled outputs.

- Confirm the overlap is structural, not coincidental
- Combine into one skill with clearer bounds
- Retire the originals with a pointer

**Trigger:** *"I always invoke these together."*

### Retire — *the skill no longer earns its place*

The work it captured no longer happens. A better skill replaced it.
The team moved on.

- Confirm no recent invocations
- Document why it's being retired
- Leave a tombstone that points to the replacement (if any)

**Trigger:** *"Nobody has invoked this in months."*

---

## Evidence Drives Evolution

Like discovery, evolution is **evidence-driven**, not imagined.

The evidence comes from:

- **Conversation transcripts** — where did the agent go wrong?
- **Corrections** — what did you re-explain?
- **Workarounds** — where did users bypass the skill?
- **Hooks** *(Section 9)* — what did instrumentation reveal?

No evidence → no evolution. Don't refactor for aesthetics.

---

## The Refactor Pattern

Every meta-skill follows the same shape:

```
Step 1: Read the current skill + assets
Step 2: Read the evidence (transcripts, corrections, metrics)
Step 3: Identify the operation (refine / split / merge / retire)
Step 4: Present proposed change + rationale
Step 5: Wait for human decision
Step 6: Apply change, update assets, document the why
```

Notice the constraint at Step 5: **the human still decides**.
Meta-skills surface and propose. They do not unilaterally rewrite your
skill library. The trust contract from Block 2 still holds — non-
deterministic decisions stay with humans.

---

## Versioning and the Audit Trail

Skills should carry their history. The next person to evolve the
skill is probably **you, six months from now**, with no memory of why
it looks this way.

What to record:

- **Why was it created?** — link to the original evidence
- **What changed and why?** — changelog inside SKILL.md or via git
- **What was retired?** — don't delete silently; leave a tombstone

A skill without history is a skill destined to be undone by its next
evolver.

---

## Example: Splitting `code-review`

**The evidence:** Over two months, you noticed `code-review` was being
invoked in two distinct ways:

- Sometimes for **pre-merge review** (blocking, thorough, security-focused)
- Sometimes for **draft feedback** (fast, advisory, style-focused)

The same skill served both, but the bounds blurred. Reviewers got
slow feedback when they wanted fast. Authors got shallow review when
they wanted thorough.

**You invoke the `split` meta-skill with the transcripts as input.**

It:

1. Reads the current `code-review` skill and its assets
2. Reads the transcripts and tags each invocation by intent
3. Surfaces the two distinct shapes
4. Proposes: `code-review-prerelease` and `code-review-draft`
5. Drafts new bounds, intents, and asset organization for each
6. Flags the shared assets that can be lifted into a common procedure
7. **Waits for your decision**

You confirm. It applies. Both new skills carry a note pointing back
to the original and the evidence that justified the split.

---

## Anti-Patterns

| Anti-pattern | What it looks like | Why it fails |
|---|---|---|
| **The eternal v1** | Never revisiting captured skills | Skills drift into uselessness |
| **The aesthetic refactor** | Rewriting without evidence | Change without improvement |
| **The silent retire** | Deleting unused skills with no note | Lost knowledge, repeated mistakes |
| **The grand merger** | Combining skills "for consistency" | Loses bounds, blurs intent |
| **The unilateral meta-skill** | Auto-rewriting without human approval | Breaks trust in the system |

---

## The Evolution Mindset

Three habits to build:

**Treat friction as signal.**
Every correction, every workaround, every "ugh, not again" is data.
Don't suffer silently — capture it as evidence.

**Refactor in small moves.**
A tiny refinement applied often beats a grand rewrite applied never.
Most evolution is sharpening, not restructuring.

**Document the why, not just the what.**
The next evolver needs to know *why* the skill is shaped this way.
Otherwise they will undo your work and rediscover your mistakes.

---

## Output Contract

When a meta-skill finishes, you should have:

- An updated SKILL.md (or a new one, plus tombstones for retired skills)
- Updated or reorganized assets
- A changelog entry explaining the evolution
- A pointer to the evidence that justified the change

You should *not* have:

- Changes the human didn't approve
- Refactors without evidence
- Silent deletions

---

## Bridge

Evolution depends on evidence. But where does evidence come from?

You can't evolve what you can't see. Friction has to be **observable**
before it can be **actionable**. Which means we need to instrument.

That's hooks. That's Section 9.