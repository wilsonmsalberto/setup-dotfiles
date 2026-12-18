---
name: design-process
description: Use when the user wants to design or redesign an interface, explore visual directions, escape generic AI-looking output, run a design critique, judge whether a design is good enough, or remove AI slop and telltale patterns from a UI.
---

# Design Process

## Overview

A three-stage process for design work with AI agents. It comes from Anshu Chimala,
"How to turn your AI into a world-class designer".

Core principle: a model predicts the most probable token at each step. Probable is
average. To get past average, bring variance in from outside the model, judge the
result with a separate agent, then remove what does not earn its place.

**Discover** — find ideas beyond the average slop.
**Define** — give the design an identity that only this product has.
**Deliver** — polish away the AI-designed rough edges.

The user owns the taste decisions. Stop and ask between steps. Do not run the whole
process without the user.

## Route by Stage

Classify the request into one stage. Read only that reference file.

| The user says | Stage | Read |
|---|---|---|
| "design X", "build me a landing page", "I need ideas", "give me options", "it looks generic" | Discover | `references/discover.md` |
| "make it better", "iterate on this", "is this good enough?", "critique this" | Define | `references/critic-loop.md` |
| "add more personality", "it looks flat", "use images", "animate this" | Define | `references/media.md` |
| "clean this up", "ship this", "it still looks AI-generated", "polish" | Deliver | `references/deliver.md` |

If the request covers more than one stage, start at Discover and stop after each stage
for the user's decision.

## Stage Summaries

### Discover

Do not let the model choose the direction from its defaults. Use one of two pushes:

1. **Seed string** — the model writes a long random alphanumeric string with a shell
   script, then derives the creative direction from that string.
2. **Wild brief** — the user names a specific inspiration (a video game, an art
   movement, a material) and you build to that brief.

To find the brief, ask for many high-level ideas, broad not deep. The user picks one.
Sharpen it against the user's stated tastes. Then write one concise build prompt.

Full procedure and verbatim prompts: `references/discover.md`.

### Define

An agent cannot judge its own design. It sees its own code, its own decisions, and its
own rationale. Hand the judgment to a separate critic agent that sees only a screenshot.

Loop: implement, screenshot, invoke `design-critic` with the screenshot path only,
apply the feedback, repeat.

Run the media step inside this stage, not only on request. A coding agent draws
gradients, CSS shapes, and basic patterns, because that is the easy path. Those are
strong giveaways of an AI design. Examine the design for them. Then replace them with
generated images or video.

Full procedure: `references/critic-loop.md`.
Image and video techniques: `references/media.md`.

### Deliver

Remove before you add. Delete glows, redundant labels, extra containers, and custom
components that are worse than the native ones. Then look for each known AI tell and
prompt for alternatives. Then rewrite every line of copy by hand.

Full checklist and the AI-tell table: `references/deliver.md`.

## Related Skills

Do not repeat what these skills already hold. Route to them.

| Need | Skill |
|---|---|
| Write the frontend code for a direction | `frontend-design` |
| Motion, transitions, microinteractions | `interaction-design` |
| Dashboards, admin panels, tools | `interface-design` |
| Type scales, color systems, spacing tokens | `visual-design-foundations` |
| Accessibility and web guideline compliance | `web-design-guidelines` |

Discover routes execution to `frontend-design`. Deliver routes compliance review to
`web-design-guidelines`.

## Parallel Variant Exploration

The user can ask for many variants at once. This runs as a dynamic workflow, and only
on request. Never start a workflow without an explicit ask.

One rule applies to that workflow: each variant agent must create its seed string with a
shell command. Workflow scripts block `Math.random()`, and a model that writes its own
"random" string writes the same string every time.

## Common Mistakes

| Mistake | Correction |
|---|---|
| The implementer scores its own work | Only `design-critic` scores. It sees the screenshot alone. |
| You send code or past critiques to the critic | Send the screenshot path. Nothing else. |
| You write a fresh critic prompt each round | The `design-critic` agent holds the prompt. Send the path only. |
| The design keeps gradients and code-drawn shapes | Replace them with generated images. See `references/media.md`. |
| You put the pass threshold in the critic prompt | The threshold stays in `references/critic-loop.md`. |
| You ban the AI tells in the first prompt | Ban nothing up front. Look for the tells during refinement. |
| The polish pass adds more | The polish pass removes first. |
| You ship the model's copy | Treat model copy as lorem ipsum. A human rewrites it. |
| You run the full process alone | The user picks the direction and owns the taste calls. |

## Failed Prompts

Log every prompt that fails in `references/prompt-log.md`. Test it again when a newer
model comes out. A prompt that sounds terrible is often the one that works.
