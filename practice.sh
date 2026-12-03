#!/usr/bin/env bash
# Replays the NextWork guide's Git session in a throwaway directory and prints every command.
set -euo pipefail
exec 2>&1
WORK=${1:-$(mktemp -d)}
mkdir -p "$WORK" && cd "$WORK"
export GIT_AUTHOR_DATE="2026-01-01T09:00:00" GIT_COMMITTER_DATE="2026-01-01T09:00:00"
run() { echo; echo "\$ $*"; "$@"; }
step() { echo; echo "=================== $* ==================="; }
git init -q -b main . && git config user.name "Learner" && git config user.email "learner@example.com"
git config advice.detachedHead false

step "Set up the repository"
printf '# Git Learning Log\n\nStatus: draft\n' > README.md
git add . && git commit -qm "Initial commit"
step "Create and resolve a merge conflict"
run git switch -c feature-status
sed -i 's/Status: draft/Status: in review/' README.md; git commit -qam "Set status to in review"
run git switch main
sed -i 's/Status: draft/Status: published/' README.md; git commit -qam "Set status to published"
echo '$ git merge feature-status'; git merge feature-status || true
cat README.md
sed -i '/^<<<<<<< /d;/^=======/d;/^>>>>>>> /d;/Status: in review/d' README.md
sed -i 's/Status: published/Status: published (reviewed)/' README.md
run git add README.md && git commit -qm "Merge feature-status: keep published, note review"
run git log --oneline --graph -5
step "Rebase a feature branch onto main"
run git switch -c feature-notes
echo "- learned rebasing" >> notes.md; git add notes.md; git commit -qm "Add rebasing note"
run git switch main
echo "MIT" > LICENSE; git add LICENSE; git commit -qm "Add license"
run git switch feature-notes
run git rebase main
run git log --oneline --graph -4
test "$(git rev-list --merges main..feature-notes | wc -l)" = 0 && echo "OK: straight-line history, no merge commits"
step "Clean up commits with interactive rebase (squash)"
echo "- wip" >> notes.md; git commit -qam "wip"
echo "- fix typo" >> notes.md; git commit -qam "fix typo"
echo "- final wording" >> notes.md; git commit -qam "more fixes"
run git log --oneline -4
# Non-interactive version of the editor step: keep the first commit, squash the next three.
export GIT_SEQUENCE_EDITOR="sed -i '2,4s/^pick/squash/'"
export GIT_EDITOR="sh -c 'printf \"Add rebasing notes\n\" > \$1' --"
run git rebase -i HEAD~4
run git log --oneline -3
echo "commits on feature-notes not on main: $(git rev-list --count main..feature-notes)"
step "Secret mission: git stash"
echo "half-finished idea" >> notes.md
run git stash push -m "WIP notes"
run git stash list
run git switch main
echo "urgent fix" >> README.md; git commit -qam "Urgent fix on main"
run git switch feature-notes
run git stash pop
run git status --short
