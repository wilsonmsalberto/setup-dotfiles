# Shell Commands

Each Bash call must pass with no permission prompt, or prompt only for one short, readable risky step.

- One purpose per call. No `for`/`while` loops that mix commands; send parallel single calls instead.
- Read-only checks use only allowed commands. Compare files with `git diff --stat <ref> -- <paths>` or `git hash-object` against `git ls-tree`, never `cmp` plus temp files.
- Create or change files only with the Write and Edit tools. Never with `>`, `tee`, `cat <<EOF`, `sed`, `awk` or `python3` (`-c` or heredoc).
- Risky steps run ALONE, after a read-only check: `rm <explicit paths>`, `pnpm install`/`add`, `git switch -C` (only when the branch has no own commits). Never chain them with other commands, and never hide `rm` or `find -delete` in a loop.
- Debug experiments: change the real file with Edit, run the test, then Edit it back (never `git checkout -- <file>`: it also drops uncommitted work). A temp file that must sit in the repo gets a `zz-` prefix, is created with Write, and all of them go in ONE `rm` at the end of the debug session. Check `git status` before any hand-off.
- Run package tests with `pnpm nx run <pkg>:test -- <path>`.
- `sips` always with `--out`; without it, it overwrites the original.
- RTK is removed. Never write an `rtk` prefix.
