# skill-creator

> The meta-skill that captures skills from the work you've already done.

---

## What It Is

`skill-creator` is Anthropic's meta-skill: a skill whose only purpose is
to recognize the shape of other skills and help you write them down.

It doesn't invent skills. It **harvests** them from evidence — the
conversations, the repeated prompts, the corrections you keep making.

If Block 1 taught you the anatomy of a skill, `skill-creator` is the
guided dissection that turns observed work into a SKILL.md.

---

## When To Use It

The trigger is not *"I should have a skill for X."*
The trigger is *"I keep doing X the same way."*

Concrete signals:

- You've re-explained the same context more than twice
- You paste the same instructions across conversations
- You correct the same mistakes in different sessions
- You notice a recognizable shape: same input → same kind of output
- A teammate asks "how did you get the agent to do that?"

If none of these apply, you don't have a skill yet. You have an idea.
Wait for evidence.

---

## What It Does

`skill-creator` runs a guided extraction:

1. **Reads the evidence** — the conversation, the prompts, the artifacts
2. **Identifies the pattern** — input shape, steps, output shape
3. **Surfaces the bounds** — what's in scope, what isn't
4. **Drafts SKILL.md** — following the conventions from Block 1
5. **Lists asset stubs** — templates, scripts, procedures that need to exist
6. **Flags gaps** — places where evidence was thin and judgment is needed

It produces a **draft**, not a finished skill. The first version is
always wrong in small ways. That's expected.

---

## What It Does Not Do

- It does not invent skills from imagination
- It does not generalize beyond the evidence you provide
- It does not decide bounds for you — it surfaces options
- It does not replace iteration — capture is step one, not step done

---

## The Capture Flow

```
Repetitive work observed
        ↓
Recognize the pattern        ← Block 1: Recognition
        ↓
Invoke skill-creator
        ↓
Guided extraction:
  • What was the trigger?     → Recognition
  • What was the goal?        → Intent
  • What tools were used?     → Capabilities
  • What constraints mattered?→ Bounds
  • What did output look like?→ Contract
  • What edge cases appeared? → Scenarios / Contingencies
        ↓
Draft SKILL.md + asset stubs
        ↓
Test on next occurrence
        ↓
Refine based on real use
```

Notice the symmetry: Block 1 gave you the anatomy. Discovery uses that
same anatomy as a checklist for capture.

---

## Example: Capturing `pr-description`

**The evidence:** Across three PRs, you noticed the agent kept producing
inconsistent PR descriptions — different sections, different tone,
missing the Jira link half the time.

**You invoke skill-creator with the conversations as input.**

It asks:

- *"What triggers this work?"*
  → A merged feature branch ready for PR

- *"What is the goal?"*
  → A consistent PR description with required sections

- *"What context does the agent need?"*
  → Commit messages, Jira ticket, diff summary

- *"What constraints matter?"*
  → Must include Jira link, summary, testing notes, screenshots if UI

- *"What does the output look like?"*
  → A markdown body matching the team template

- *"What edge cases came up?"*
  → Jira unavailable, diff too large to summarize

**It drafts:**

- `SKILL.md` with intent, capabilities, bounds
- `assets/templates/pr-description.md` (the team template)
- A flagged gap: *"Should this skill open the PR, or just produce the
  text?"* — a bounds decision for the human.

You decide bounds. You commit. You use it on the next PR. You refine.

---

## Anti-Patterns

| Anti-pattern | What it looks like | Why it fails |
|---|---|---|
| **The grand library** | Designing 20 skills before using one | No evidence = no fit |
| **The kitchen sink** | One skill that does everything | No bounds = no reuse |
| **Premature capture** | Capturing after one use | One data point isn't a pattern |
| **The frozen draft** | Never iterating after capture | First version is never the right version |
| **The imagined skill** | "Wouldn't it be cool if..." | Imagination ≠ repetition |

---

## The Discovery Mindset

Three habits to build:

**Notice repetition.**
When you find yourself re-explaining, pause. That re-explanation is
the SKILL.md you haven't written yet.

**Capture small.**
A three-step skill is a real skill. Don't wait for the "complete"
version. Bounded and small beats grand and unused.

**Refine in use.**
The first capture is a draft. Real use surfaces the edge cases that
imagination misses. Plan to revise.

---

## Output Contract

When `skill-creator` finishes, you should have:

- A draft `SKILL.md` in the proposed location
- Stubbed assets (templates, scripts, procedures) referenced by the skill
- A list of **flagged decisions** that require human judgment
- A suggested test: the next real occurrence of the work

You should *not* have:

- A skill that references work outside the evidence
- Bounds invented without your input
- A "polished" skill — polish comes from use, not capture

---

## Bridge

Discovery gets the skill onto paper. But the first version is rarely
the right version. The next question is: **how do skills change once
they exist?**

That's evolution. That's Section 8.
