# Git Branch Tracking Rule

When creating a feature branch, NEVER leave it tracking `origin/master`. A branch
created from a remote ref inherits that ref as its upstream, which then shows up as
`feat/xxx...origin/master` in `git status` and makes a plain `git push` fail or target
the wrong branch.

## Why it happens

```bash
git checkout -b feat/xxx origin/master   # ❌ xxx now tracks origin/master
```

Branching from a remote-tracking ref (`origin/master`) copies the tracking. Branching
from a local branch (`master`) does NOT set an upstream — that's the difference.

## How Claude must create branches

Use `--no-track` so the new branch has no upstream. The user's
`push.autoSetupRemote=true` then wires up `origin/<branch>` on the first push.

```bash
git fetch origin master                       # get latest base
git switch -c feat/xxx --no-track origin/master   # ✅ current base, no master tracking
# (equivalently: git checkout -b feat/xxx --no-track origin/master)
```

## The user's normal commit + push flow

```bash
git add -A
git commit -m "..."
git push -u origin HEAD     # creates origin/<branch>, sets it as upstream
```

`-u origin HEAD` is the safety net: even if a branch wrongly tracks `origin/master`,
this retargets the upstream to `origin/<branch>` and the `...origin/master` display
disappears. `HEAD` avoids typing the full branch name.

## Fixing a branch that already tracks master

```bash
git branch --unset-upstream     # drop the master upstream
git push                        # autoSetupRemote=true creates + tracks origin/<branch>
# or simply: git push -u origin HEAD
```

## Recommended one-time user config

```bash
git config --global push.default current   # push to same-named remote branch
# push.autoSetupRemote=true is already set on this machine
```
