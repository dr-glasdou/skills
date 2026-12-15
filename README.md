# Skills

Reusable agent skills for spec-driven development, semantic Git commits, and lean agent instructions.

[![skills.sh](https://skills.sh/b/dr-glasdou/skills)](https://skills.sh/dr-glasdou/skills)

## Install

```sh
npx skills add dr-glasdou/skills
```

Install one skill:

```sh
npx skills add dr-glasdou/skills --skill semantic-commit
npx skills add dr-glasdou/skills --skill spec
npx skills add dr-glasdou/skills --skill spec-impl
npx skills add dr-glasdou/skills --skill slim-agents-md
npx skills add dr-glasdou/skills --skill k8s-secrets
npx skills add dr-glasdou/skills --skill k8s-logs
```

## Included skills

- `semantic-commit` — groups changes into semantic commits and optionally pushes them.
- `spec` — creates implementation-ready specs through guided clarification.
- `spec-impl` — implements approved specs step by step on a dedicated branch.
- `slim-agents-md` — rewrites `AGENTS.md` / similar always-on files into short conventions to save context tokens.
- `user-story-builder` — structured user stories with acceptance criteria and tasks (`user-history/`).
- `yaak-test-logging` — persists Yaak MCP HTTP exchanges to auditable log files.
- `k8s-secrets` — update k8s secret env files and rollout-restart the matching Deployment.
- `k8s-logs` — follow stg/prod pod/deployment logs via `make logs`.

## Oh My Pi (omp) / Pi

Oh My Pi loads project skills from `.agents/skills/` (and restores them from `skills-lock.json`). Install:

```sh
npx skills add dr-glasdou/skills
# or one skill:
npx skills add dr-glasdou/skills --skill k8s-secrets
```

For the Pi coding agent (`.pi/skills/` / `~/.pi/agent/skills/`):

```sh
npx skills add dr-glasdou/skills --agent pi
```

Restart the session so new skills are picked up. Matching skills activate from their `description` frontmatter; invoke by name when needed (`k8s-secrets`, `semantic-commit`, …).

## License

MIT — see `LICENSE`.
