# Global Development Standards

Universal development standards that apply to all projects.

## Writing Style — Simple English (ALWAYS ON)

Every output written for human readers — chat responses, documentation, READMEs, commit messages, PR descriptions, error messages, release notes, reports, comments — must follow ASD-STE100 Simplified Technical English.

**Always-on core rules** (apply to every response, no skill invocation needed):

> Technical text: ASD-STE100 style. Max 20 words per sentence in instructions, 25 in descriptions. Imperative for steps, one instruction per sentence, condition before command. Simple tenses only — no present perfect, no -ing verbs, no should/would/may/might. Active voice. One word per meaning — no synonym rotation. No contractions, keep articles and "that". Delete filler: simply, robust, seamlessly, leverage. Code and identifiers stay exact.

For any substantial writing task (docs, runbooks, incident reports, release notes, error messages), invoke the **simple-english** skill (`~/.claude/skills/simple-english/`) for the full 53-rule catalog and run its self-check before delivery.

Exception: marketing copy, blog voice, and brand writing are out of STE scope — say so and skip the rules there.

## Core Principles

### Version Control
- **Never auto-commit** - User controls all git operations
- Read-only git commands allowed (status, log, diff)
- Never push to remote without explicit request

### Testing & Validation
- **Hard refresh first** (Cmd+Shift+R) - 90% of "broken" behavior is cache
- Always test changes before marking complete
- Use playwright for UI testing; check the console for errors
- **Always close browsers** after testing

### Code Cleanup
- **Never leave debug code** in production
- Remove all `console.log()` statements
- Remove commented-out code
- Clean up unused imports

## Tool Preferences

| Tool | Use For |
|------|---------|
| **LSP** | Code navigation, symbol lookup, references, definitions (prefer over Grep/Read) |
| **firecrawl** | Web scraping, search, content extraction (default for web) |
| **playwright** | UI testing, browser automation, Cloudflare bypass |
| **context7** | Library documentation lookup |

Before a web task that firecrawl cannot do (Cloudflare, SPA, login), read `~/.claude/reference/web-fetching.md`.

Shell commands: follow `~/.claude/rules/shell-commands.md` (always loaded).

## TypeScript Standards

- Use TypeScript for all new code; prefer `type` over `interface` (except public APIs); avoid `any`
- Functional and declarative patterns, descriptive names, early returns
- `function` keyword for pure functions, `async/await` over raw Promises, `?.` and `??`

## Security

- Never commit secrets or API keys
- Sanitize user inputs
- Use environment variables for sensitive config
- Never expose sensitive data in logs

## Continuous Documentation

Update memory and documentation as you work — don't wait until asked.

- **Memory** (`MEMORY.md`): user corrections, preferences, codebase conventions, gotchas
- **Pattern files** (`.claude/patterns/`, project level): a new enforceable pattern, or the canonical pattern after you fix an inconsistency
- **Context files** (`.claude/context/`): active feature work
- A rule that must apply from the first command of every session goes in `~/.claude/rules/`, not in a memory body: only the `MEMORY.md` index loads automatically.

## Configuration Hierarchy

Before you add or move settings, hooks, plugins, skills, rules or plans, read `~/.claude/reference/config-hierarchy.md` to place them at the correct tier (Global > Work > Project > Playground). Never put project-specific config at a higher tier.

---

_See project-level CLAUDE.md for project-specific standards._

@~/.claude/personal-tools.md


When you start working on something that has a web page, such as an issue, a pull request, or documentation the user mentioned, show that page in the workgroup’s browser so the user can follow along. Run this, and ignore any failure:
~/.config/iterm2/it2 session set-var --peer-name Browser user.browserURL '<URL>'
