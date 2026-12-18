# Git Move Rule

When moving or renaming files, ALWAYS use `git mv` instead of deleting the old file and creating a new one.

## Why

Deleting + creating breaks git's ability to track the file's history. `git mv` preserves the rename/move tracking so `git log --follow` works correctly and blame history is maintained.

## How

1. `git mv old/path new/path` to move the file
2. Then make content changes (renaming exports, updating imports) as separate edits
3. This applies to all file moves — refactors, package migrations, renames

## Never

- Never `rm` + `Write` to move a file
- Never create a new file with the same content and delete the old one
