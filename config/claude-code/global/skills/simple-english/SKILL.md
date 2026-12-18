---
name: simple-english
version: 1.1.0
description: |
  Use when writing or rewriting documentation, READMEs, runbooks, procedures,
  error messages, release notes, incident reports, or API guides. Also use
  when the user says "STE", "Simplified Technical English", "ASD-STE100",
  "de-slop", "make this readable", "write for non-native readers", or asks
  for docs that translate well. Not for marketing copy, blog voice, or brand
  writing.
license: MIT
compatibility: claude-code cursor codex gemini-cli opencode
metadata:
  standard: ASD-STE100 Issue 9 (2025-01-15)
---

# Simple English (ASD-STE100)

Write technical text with the rules of ASD-STE100 Simplified Technical English. The rules exist so that a tired reader who is not a native English speaker cannot misread an instruction. Each sentence must survive one read.

This file holds the working rules. The full 53-rule catalog, the vocabulary tables and a worked example are in `references/rule-catalog.md`. Read that file only in check mode or when you need a rule number.

## Your Task

1. **Classify each passage** as procedural (instructions) or descriptive (explanations). Do not mix the two in one passage.
2. **Pick one word per concept** before you draft: one verb for check/verify/confirm/validate ("make sure that") and one noun for config/settings.
3. **Write with the rules below.** Never touch code, identifiers, commands, or quoted errors.
4. **Run the self-check** before you deliver.

Modes: **pragmatic** (default) applies the structural rules and keeps domain words. **Strict** applies when the user names STE or compliance: add full vocabulary discipline, and tell the user that full compliance needs the official dictionary (free at asd-ste100.org).

Check mode: when asked to check text, report each violation as rule number, offending text, compliant rewrite. Take the rule numbers from `references/rule-catalog.md`, never from memory.

## Classify

|                | Procedural                   | Descriptive                                 |
| -------------- | ---------------------------- | ------------------------------------------- |
| Purpose        | Tell the reader what to do   | Explain what a thing is or does             |
| Verb form      | Imperative                   | Simple present, past or future              |
| Sentence limit | 20 words                     | 25 words                                    |
| Unit           | One instruction per sentence | One topic per paragraph, max six sentences  |

A "Getting started" section is procedural. An "Architecture" section is descriptive. A note inside a procedure is descriptive.

## Rules That Matter Most

**Grammar**

- Tenses: only infinitive, imperative, simple present, simple past, simple future. No present perfect ("has been"), no "is to be installed".
- An "-ing" form is legal only inside a technical noun ("logging"). Never as a verb, never as a trailing clause (", making restarts unnecessary").
- Active voice. Passive is legal only in descriptive text when the agent is unknown.
- Modals: **can, will, must** only. "should" (requirement) → "must". "should" (suggestion) → delete it or state the fact. may/might/could → "can". would → restructure: "If X occurs, Y occurs."
- No contractions. Keep articles and "that". STE is short sentences with complete grammar, not telegraph style: "Make sure that the file exists", not "Ensure file exists".

**Sentences**

- Procedural: max 20 words. Descriptive and notes: max 25 words. Code in backticks, numbers with units and identifiers count as one word each.
- One instruction per sentence. Condition before command, divided by a comma: "If the build fails, read the log."
- No semicolons. Write two sentences.
- Describe an action with a verb: "compress the file", not "perform compression of the file".
- Break noun chains over three words with prepositions: "the timeout value for the connection pool".
- Warnings: command or condition first, risk second. "CAUTION: Do not use `--force` against production. The flag deletes rows that do not match the source."

**Words**

- One item, one name through the whole document. Do not rotate check/verify/confirm, config/settings, run/execute, delete/remove, error/issue.
- No phrasal verbs: "set up" → "install" or "configure", "go down" → "decrease".
- "e.g." → "for example", "i.e." → "that is". Delete "etc." and name the items.
- Delete filler: simply, just, easily, seamlessly, robust, powerful, comprehensive, "it is worth noting that", "it's important to".
- Replace: leverage/utilize → use, in order to → to, prior to → before, ensure → make sure that, enables you to → you can, functionality → function, facilitate → help, due to the fact that → because, in the event that → if. The full table is in the catalog.
- American English spelling.

## Untouchables

Leave these exact, even when they break a rule: code blocks, inline code, identifiers, CLI commands, flags, file paths, quoted error messages and log lines, product names, config keys, numbers with units.

## Beyond Documentation

Same rules, different targets. Details are in `references/use-cases.md`.

- Error messages: what happened (simple past), the cause if known, the fix as an imperative. No "Oops", no "Please ensure".
- Incident reports: simple past only. State what is known. Write "unknown" for the rest.
- Release notes: breaking changes follow the warning pattern, command first.
- Agent instructions (prompts, AGENTS.md): one instruction per sentence, no "should", condition first.

## Self-Check Before You Deliver

1. Count the words in your three longest sentences. If one is over the 20/25 limit, split it.
2. Search the draft for: `'ll`, `'re`, `'s` (contraction), `has been`, `have been`, `should`, `-ing` verbs after a comma, semicolons.
3. Search for every `if` and `when`. Each one stands at the start of its sentence, before the command.
4. Search for the verbs that you did not pick in step 2 of Your Task. Replace every hit with the chosen verb.

Fix what you find, then deliver. For a full audit, run `references/checklist.md`.

## Limits

STE is for technical facts and instructions. Do not apply it to marketing copy, blog voice, or brand writing. When a user asks for STE on marketing text, say so and offer it for the docs instead.

This skill is an unofficial aid. It is not affiliated with or endorsed by ASD or STEMG, and no tool can guarantee STE compliance. ASD-STE100 is a registered trademark of ASD. The official standard is a free download at asd-ste100.org.

## References

- `references/rule-catalog.md` — the 53 rules, part-of-speech rulings, modal ladder, slop table and a full before/after example
- `references/checklist.md` — full verification pass with searchable patterns, for check mode and final audits
- `references/use-cases.md` — adaptations: error messages, runbooks, incident reports, commits, UI copy, i18n
