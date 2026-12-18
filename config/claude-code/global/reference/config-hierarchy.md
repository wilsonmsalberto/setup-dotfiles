# Configuration Hierarchy Rules

## Tier Structure

```
~/.claude/                       GLOBAL   → Universal, all projects
~/Work/.claude/                  WORK     → Shared by all work repositories
~/Work/<repo>/.claude/           PROJECT  → One work repository
~/Playground/.claude/            PLAY     → Relaxed experimentation
~/Playground/<project>/.claude/  PROJECT  → One personal project
```

Inheritance applies to **CLAUDE.md content only** — Claude Code chains CLAUDE.md
files up the directory tree, so `~/Work/CLAUDE.md` reaches each repository below it.
Settings, hooks, skills, and agents do **not** inherit from parent directories:
they load from exactly two places — global `~/.claude/` and the project root
`.claude/`. An intermediate tier like `~/Work/.claude/` can only hold docs that
CLAUDE.md files reference; settings/hooks/skills placed there never load.

## Where Things Belong

### GLOBAL (`~/.claude/`)
- Security hooks (secret detection, dangerous pattern blocking)
- Tool preferences and shell-command rules (`rules/shell-commands.md`, always loaded)
- Read-on-demand references (`reference/`): load only when a task needs them
- TypeScript standards, code cleanup rules
- Universal plugins (typescript-lsp, github, pr-review-toolkit, etc.)
- Desktop notification and PreCompact hooks

### WORK (`~/Work/.claude/`)
- Multi-tenant/multi-market patterns (as docs referenced from `~/Work/CLAUDE.md`)
- Cross-repo debugging patterns (same — doc content only)
- NOT settings/hooks/skills/agents: those never load from this tier (see above);
  anything executable must live in global or in each project root

### PROJECT
- Project-specific hooks (lint, export validation, schema validation)
- Project-specific skills and agents
- Feature context files
- Package-specific permissions

### PLAYGROUND (`~/Playground/.claude/`)
- Relaxed overrides (console.log allowed, broader install permissions)
- Experiment-scoped plugins (firebase, frontend-mobile-development)

## Decision Checklist for New Config

Before adding anything, ask:

| Question | If Yes → Place Here |
|----------|-------------------|
| Does this apply to ALL projects everywhere? | `~/.claude/` |
| Does this apply to all work repositories? | `~/Work/.claude/` |
| Does this apply to one repository only? | `<repo>/.claude/` |
| Is this for experimentation/learning? | `~/Playground/.claude/` |

## Anti-Patterns to Avoid

1. **Plan files in global** — Plans are always project-specific. Use project `.claude/plans/`.
2. **Project-specific plugins at global** — Scope plugins to the tier that uses them.
3. **Removing allows that "duplicate" a blocking hook** — an allow rule + a blocking hook on the same command is INTENTIONAL: the allow suppresses the permission prompt so the hook can respond with its suggestion instead of the user being asked twice. Never delete such an allow as "redundant".
4. **Project paths in global settings** — No `additionalDirectories` pointing to specific project files at the global level.
5. **Sync hooks that can be async** — Linting, formatting, and validation hooks should use `"async": true` unless they must block.
6. **Duplicate reference material in CLAUDE.md** — If a skill provides the documentation, CLAUDE.md should point to the skill, not repeat the content.

## Hook Placement Guide

| Hook Type | Global | Work | Project |
|-----------|--------|------|---------|
| Security (secrets, dangerous code) | Yes | — | — |
| Deprecated API guard | — | — | Yes (per repo; Work tier can't run hooks) |
| Lint on edit | — | — | Yes |
| Schema validation | — | — | Yes |
| Feature context loading | — | — | Yes |
| Skill/agent suggestion | — | — | Yes |
| PreCompact (context preservation) | Yes (generic) | — | Yes (project-specific) |
| Notification (desktop alert) | Yes | — | — |
| Cleanup reminder (Stop) | Yes | — | — |
