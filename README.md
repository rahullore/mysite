# rahullore.com — Project Plan

This repo contains the project plan and starter artifacts for building Rahul Lore's professional portfolio: a modern, engineering-focused site (Nuxt 4 frontend + ASP.NET Core backend, Postgres, Docker).

Phases & Milestones
- M1 Foundation: repo, Nuxt shell, .NET API skeleton, Postgres schema v1, homepage and About.
- M2 Core Portfolio: projects list, project detail pages, case-study templates, responsive polish.
- M3 Interactive Features: contact form, analytics, chatbot MVP, chat logging, admin metrics.
- M4 Launch & Polish: QA, performance, security, deploy to VPS, launch checklist.

Epics (top-level)
- Brand & Experience Foundation
- Professional Profile & Storytelling
- Project Case Studies
- Contact & Lead Capture
- AI Portfolio Assistant
- Analytics & Operations
- Deployment & Quality

First 10 User Stories (IDs used for branches/commits)
- US-01: Homepage hero + CTAs (must) — hero includes name, role, short positioning, links to Projects, Chatbot, Contact.
- US-02: Global navigation (must) — persistent nav, mobile usable, active states.
- US-03: About / engineering profile (must) — scannable content emphasizing system thinking and delivery.
- US-04: Projects list API + UI (must) — list with cards served from backend.
- US-05: Project detail pages (must) — problem, approach, challenges, outcome; 404 handled.
- US-06: Problem-solving page (must) — explains debugging & tradeoffs.
- US-07: Chatbot MVP (must) — UI + backend, logs Q/A to DB.
- US-08: Contact form (must) — validated, stored, confirmation UI.
- US-09: Analytics events (must) — pageviews, form submissions, chat usage.
- US-10: Env-based config & deployment docs (must) — .env.example, docker-compose, deployment steps.

GitHub Workflow (recommended)
- Project board columns: Backlog, Ready, In Progress, Review, Done.
- Labels: epic, story, bug, tech-debt, frontend, backend, database, analytics, chatbot, priority:*.
- Branches: `feature/US-<NN>-short-desc`.
- Commit format: `feat(US-01): short message`.
- PRs: link to issue, checklist for acceptance criteria, screenshots, testing notes.

Weekly Check-in Format (add to PR or project board comment)
```
Week: <date range>
Planned:
Completed:
In Progress:
Blockers:
Next:
```

Next Actions I can do now
- Generate GitHub Issues for the first 10 user stories (ready to paste).
- Scaffold repo layout and add starter `frontend/` and `backend/` placeholders with Dockerfiles and `docker-compose.yml`.
- Create EF Core `Project` model and initial migration.

Tell me which next action you want and I'll start it.
