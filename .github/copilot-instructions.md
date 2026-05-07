<!-- Auto-generated: guidance for AI coding agents in this repository -->

# Copilot instructions for rahullore-mainsite

Note: at the time this file was generated the repository root is empty. These instructions are written to help an AI coding agent become immediately productive once project files are present. Follow the "Discovery" steps first and update this file with concrete examples from the codebase when available.

1) Quick discovery (what to run first)
- List repo contents: `ls -la` and `git status`.
- Identify the language/tooling by looking for: `package.json`, `pyproject.toml`, `requirements.txt`, `Gemfile`, `go.mod`, `Cargo.toml`, `Makefile`, `netlify.toml`, `vercel.json`.
- If `package.json` exists, run `cat package.json` and inspect `scripts`. Prefer using `npm run <script>` or `yarn <script>` as listed.

2) Architecture reconnaissance
- Look for top-level folders and their meaning:
  - `src/`, `app/`, `pages/` → likely JS/TS frontend (Next.js, React).
  - `content/`, `public/`, `static/` → static assets or site content (Hugo/Jekyll/static site).
  - `api/`, `server/`, `functions/` → backend or serverless functions.
  - `docs/`, `config/` → documentation and deployment config.
- Locate the entrypoint(s): `index.html`, `src/index.tsx`, `server/index.py`, `main.go`.

3) Build / test / debug workflows to document in PRs
- If `package.json` present: preferred dev commands are `npm run dev`, `npm run build`, `npm run start`, `npm test`.
- If Python project: check `pyproject.toml` / `requirements.txt` and prefer creating virtualenv: `python -m venv .venv && source .venv/bin/activate && pip install -r requirements.txt`.
- If no explicit tests are present, look for CI config (`.github/workflows`, `.gitlab-ci.yml`) to learn canonical commands.

4) Project-specific conventions (what to look for and preserve)
- Naming: prefer project-local CLIs or scripts under `scripts/` or `bin/` instead of guessing global tools.
- Configuration precedence: check `env.example`, `.env`, or platform-specific files (`vercel.json`, `netlify.toml`) and follow those when changing behavior.
- Content changes: for personal sites, avoid changing core templates without checking for a theme or upstream fork – search for `theme`, `layouts`, or `config.toml`.

5) Integration points & external services
- Inspect `package.json`, `serverless.yml`, `vercel.json`, `netlify.toml`, or cloud provider SDK usage to find integrations (Vercel, Netlify, AWS, Google).
- Check for API keys or references to secrets stored in environment variables. Never hardcode secrets; raise a PR note if you find exposed credentials.

6) When editing — minimal, reversible changes
- Create small, well-scoped commits with descriptive messages: `feat: add X` / `fix: Y`.
- Add or update tests when changing behavior. If tests are absent, add smoke checks (simple unit or integration tests) and document how to run them.

7) Examples to update this file with (once code is present)
- Replace generalized commands with concrete ones from `package.json` (e.g., `npm run dev` → `npm run dev -- --port 3001`).
- Cite exact directories for components, e.g., "templates live in `src/components` and page routes in `pages/`".

8) Safety and repo etiquette
- Don't assume framework; verify by reading manifest files first.
- If changes touch deployment (build scripts, CI), mark PRs as requiring review from the repo owner.

If anything here is unclear or you'd like me to replace the generic discovery steps with concrete instructions (after you add project files or point me to a branch), tell me which files to inspect and I'll update this file with precise examples and commands.
