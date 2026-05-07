#!/usr/bin/env bash
set -euo pipefail

REPO="rahullore/mysite"
REMOTE_URL="git@github.com:rahullore/mysite.git"

echo "[1/4] Checking GitHub auth"
gh auth status

echo "[2/4] Ensuring origin remote URL"
git remote set-url origin "$REMOTE_URL"
git remote -v

echo "[3/4] Creating or reusing issue: Initial setup"
ISSUE_NUM="$(gh issue list --repo "$REPO" --search "Initial setup in:title" --state open --limit 1 --json number --jq '.[0].number // empty')"
if [ -z "$ISSUE_NUM" ]; then
  gh issue create --repo "$REPO" --title "Initial setup" --body "Set up initial repository scaffold for Nuxt 4 + ASP.NET Core + PostgreSQL + Docker.

Acceptance Criteria:
- Base repo structure committed
- Frontend and backend starters present
- Docker compose present
- CI workflow present
- Onboarding docs present"
  ISSUE_NUM="$(gh issue list --repo "$REPO" --search "Initial setup in:title" --state open --limit 1 --json number --jq '.[0].number // empty')"
fi
echo "Using issue #$ISSUE_NUM"

echo "[4/4] Commit and push"
git add .
if git diff --cached --quiet; then
  echo "No staged changes to commit."
else
  git commit -m "feat(setup): initial setup scaffold (#$ISSUE_NUM)"
fi
git push -u origin main

echo "Done. Issue: https://github.com/$REPO/issues/$ISSUE_NUM"
