#!/usr/bin/env bash
set -euo pipefail

# Creates the first 10 user-story issues for the project using the GitHub CLI (`gh`).
# Usage: ensure `gh` is installed and `gh auth login` done, then run:
#   bash .github/scripts/create_issues.sh

REPO="rahullore/mysite"
MILESTONE="M1 Foundation"

command -v gh >/dev/null 2>&1 || { echo "gh CLI not found. Install from https://cli.github.com/" >&2; exit 1; }

echo "Ensuring milestone exists: $MILESTONE"
if ! gh milestone view "$MILESTONE" --repo "$REPO" >/dev/null 2>&1; then
  gh milestone create "$MILESTONE" --repo "$REPO" --description "M1 Foundation: repo, Nuxt shell, .NET API skeleton, Postgres schema v1, homepage and About."
fi

create_issue(){
  local title="$1"
  local body="$2"
  local labels="$3"
  echo "Creating: $title"
  gh issue create --repo "$REPO" --title "$title" --body "$body" --label "$labels" --milestone "$MILESTONE"
}

create_issue "US-01: Homepage hero + CTAs" $'As a first-time visitor, I want to immediately understand who Rahul Lore is and what kind of engineer he is, so that I can decide whether to explore further.\n\nAcceptance Criteria:\n- Homepage hero includes name, role, short positioning, and primary CTAs.\n- CTA buttons link to projects, chatbot, and contact section.\n- Layout works on desktop and mobile.' "story,frontend,priority:high"

create_issue "US-02: Global navigation" $'As a visitor, I want clear navigation, so that I can quickly find projects, experience, and contact options.\n\nAcceptance Criteria:\n- Persistent navigation exists across key pages.\n- Mobile nav is usable and accessible.\n- Active section/page state is visible.' "story,frontend"

create_issue "US-03: About / engineering profile" $'As a recruiter or hiring manager, I want to read a strong engineering profile, so that I can evaluate Rahul\'s fit quickly.\n\nAcceptance Criteria:\n- About section covers engineering style, ownership, and strengths.\n- Content highlights system thinking and delivery ability.\n- Page has clear hierarchy and scannable sections.' "story,frontend"

create_issue "US-04: Projects list API + UI" $'As a visitor, I want to review featured projects, so that I can understand the scope and quality of Rahul\'s work.\n\nAcceptance Criteria:\n- Projects page lists selected projects with summary cards.\n- Each card includes title, stack, short description, and impact summary.\n- Project data is served from backend API.' "story,backend,priority:high"

create_issue "US-05: Project detail pages" $'As a visitor, I want to open a project detail page, so that I can understand the problem, approach, challenges, and outcome.\n\nAcceptance Criteria:\n- Dedicated detail route exists for each project.\n- Detail page includes problem, solution, stack, challenges, and results.\n- Invalid project slug returns a handled not-found state.' "story,frontend,backend"

create_issue "US-06: Problem-solving page" $'As a visitor, I want to understand Rahul\'s problem-solving approach, so that I can evaluate how he thinks, not just what he built.\n\nAcceptance Criteria:\n- Dedicated section/page explains debugging, tradeoffs, ambiguity handling, and execution.\n- Content is presented in a structured, readable format.\n- Section is linked from homepage and navigation.' "story,frontend"

create_issue "US-07: Chatbot MVP" $'As a visitor, I want to ask questions through an AI chatbot, so that I can interactively learn more about Rahul\'s background and skills.\n\nAcceptance Criteria:\n- Chat UI supports question submission and answer display.\n- Backend API returns contextual answers from structured portfolio data.\n- Chat interactions are logged in database.' "story,backend,chatbot,priority:high"

create_issue "US-08: Contact form" $'As a visitor, I want to submit an open question or contact request, so that I can start a conversation with Rahul.\n\nAcceptance Criteria:\n- Form includes name, email, company, and message.\n- Inputs are validated on client and server.\n- Successful submissions are stored in database and confirmed in UI.' "story,backend,frontend"

create_issue "US-09: Analytics events" $'As the site owner, I want to track visits and engagement, so that I can understand what content people use.\n\nAcceptance Criteria:\n- Site records page views and core visitor events.\n- Chatbot usage and form submissions are tracked.\n- Metrics are accessible through a protected admin or internal API.' "story,analytics,backend"

create_issue "US-10: Env-based config & deployment docs" $'As the site owner, I want the app deployed with environment-based configuration, so that it can run reliably across local and production environments.\n\nAcceptance Criteria:\n- Frontend/backend use environment variables.\n- Database connection is configurable.\n- Production build and deployment steps are documented.' "story,devops"

echo "Done. Verify the issues in https://github.com/$REPO/issues"
