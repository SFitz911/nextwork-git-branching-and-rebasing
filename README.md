# Git Branching and Rebasing

> 📚 **NextWork learning project.** This is a practice project I built while working through NextWork's [Git Branching and Rebasing](https://nextwork.ai/projects/91663bbf-e290-4b23-a79a-b5ecb09d033a) guide. It is part of my **Learning** portfolio and is fully separate from my production projects.

**Category:** Learning › Git & GitHub  
**Status:** ✅ Completed

## Overview

I practised intermediate Git skills: resolving a merge conflict by choosing how to combine the changes, rebasing a feature branch so history stays linear, and squashing sloppy commits into one. The editor step of `rebase -i` is scripted with `GIT_SEQUENCE_EDITOR`, so it runs unattended.

## Summary

Merge conflict, rebase, interactive-rebase squash, and stash all ran. The full output is in docs/verification.txt.

The checks behind this are in [`docs/verification.txt`](docs/verification.txt).

## Skills & tools

Git, Merge conflicts, git rebase, Interactive rebase, git stash

## What I built

- `practice.sh`: the full session, with checks that the rebased branch has no merge commits.
- Interactive rebase squashes `wip`, `fix typo`, and `more fixes` into **Add rebasing notes**.
- Secret mission: stash work in progress, fix main, then `stash pop` back on the feature branch.

## How to run

```bash
bash practice.sh            # replays the whole session in a temp folder
bash practice.sh ./sandbox  # or in a folder you choose
```

## Verification

I ran the verification command on 2026-12-02. The full output is in [`docs/verification.txt`](docs/verification.txt).

```bash
bash practice.sh
```

---

Original project: <https://nextwork.ai/projects/91663bbf-e290-4b23-a79a-b5ecb09d033a> · Part of my NextWork Learning portfolio ([hub](https://github.com/SFitz911/nextwork-portfolio)).
