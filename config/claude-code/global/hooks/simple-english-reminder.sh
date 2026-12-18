#!/bin/bash
# UserPromptSubmit hook: inject a per-turn reminder to apply ASD-STE100
# Simplified Technical English, and to invoke the simple-english skill
# before a deliverable text only (docs, MR text, messages, release notes).
cat <<'EOF'
{
  "hookSpecificOutput": {
    "hookEventName": "UserPromptSubmit",
    "additionalContext": "WRITING RULE (every turn): Chat replies follow the always-on ASD-STE100 core rules in CLAUDE.md. Before you write a deliverable text (documentation, a README or runbook, an MR, ticket or Confluence text, a message to a colleague, release notes, or error messages), invoke the Skill tool with skill: \"simple-english\" and run its self-check on the draft. Do not invoke it for chat summaries, reports or code output. Marketing, blog and brand copy are out of STE scope: say so and skip the rules there."
  }
}
EOF
