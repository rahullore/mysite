# Git & GitHub Onboarding (step-by-step)

These steps help you create a GitHub repo, push the current scaffold, and start using Issues and Projects.

Prerequisites
- Install Git: https://git-scm.com/
- (Optional) Install GitHub CLI `gh`: https://cli.github.com/

Create repository and push
1. Initialize git and create initial commit (run in repo root):

```bash
git init
git add .
git commit -m "chore: init repository scaffold"
```

2a. Create the GitHub repo and push using GitHub CLI (recommended):

```bash
gh repo create rahullore/rahullore-mainsite --public --source=. --remote=origin --push
```

2b. Or create repo on github.com and add remote:

```bash
git remote add origin git@github.com:your-username/rahullore-mainsite.git
git branch -M main
git push -u origin main
```

3. Set up GitHub Project board (web UI) with columns: Backlog, Ready, In Progress, Review, Done.

4. Create the first user story Issues (use templates) and assign to the project.

Using GitHub Issues and PRs
- Create an Issue per user story (use the `ISSUE_TEMPLATE.md`).
- Create a branch for each story: `git checkout -b feature/US-01-hero`.
- Work locally, commit often with message format: `feat(US-01): add hero shell`.
- Push branch and open a PR linking the Issue, add reviewers, and wait for CI to pass.

Setting secrets for production (in repo Settings > Secrets)
- `DOCKER_REGISTRY_USER`, `DOCKER_REGISTRY_TOKEN` (if you push images)
- `DATABASE_URL` (production DB)
- `GOOGLE_CLIENT_ID`, `GOOGLE_CLIENT_SECRET` (for calendar integration)

Basic deploy flow (manual on VPS)
- Build images locally or in CI and push to container registry.
- On VPS: `docker-compose pull && docker-compose up -d`.
- Run migrations: `docker-compose run --rm backend dotnet ef database update`.
-test check in
