# Contributing

This project uses a structured GitHub workflow. If you're new to Git/GitHub, follow these steps.

Branching and commits
- Create feature branches from `main`: `feature/US-<NN>-short-desc` (e.g. `feature/US-01-hero`).
- Commit messages should follow: `type(US-<NN>): short description` (examples: `feat(US-01): add hero layout`, `fix(US-08): server-side email validation`).

Pull Requests
- Open a PR from your feature branch to `main`.
- Link the PR to the user story issue and include the acceptance criteria checklist.

Code review
- A PR must have at least one reviewer and pass CI checks before merging.

Local development
- Use the `platform/docker-compose.yml` to run the stack locally (Postgres, backend, frontend).

Security
- Do not commit secrets. Use `.env` locally and `GitHub Secrets` for CI/deploy.
