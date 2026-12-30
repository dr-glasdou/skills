# Skills

Personal collection of reusable, tool-agnostic AI coding skills
for pragmatic software development, Git workflows, and infrastructure.

Built around simplicity, autonomy, lean context, and verified results.

[![skills.sh](https://skills.sh/b/dr-glasdou/skills)](https://skills.sh/dr-glasdou/skills)

## Philosophy

- Prefer simple, explicit, maintainable code.
- Plan only when complexity justifies it.
- Follow existing project conventions.
- Reuse before introducing abstractions.
- Test important business logic and regressions.
- Verify changes before claiming completion.
- Ask only when uncertainty or risk requires it.
- Never commit, push, or modify infrastructure without authorization.
- Keep instructions concise and load context only when needed.

## Installation

Install from the collection:

```sh
npx skills add dr-glasdou/skills
```

Install globally:

```sh
npx skills add dr-glasdou/skills -g
```

Install a specific skill:

```sh
npx skills add dr-glasdou/skills --skill semantic-commit
```

Install for a specific coding agent:

```sh
npx skills add dr-glasdou/skills --agent pi
```

## Skills

### Development

| Skill          | Description                                                                                       |
| -------------- | ------------------------------------------------------------------------------------------------- |
| `glasdou-mode` | Pragmatic development workflow with personal engineering conventions, autonomy, and verification. |

### Workflow

| Skill             | Description                                                                     |
| ----------------- | ------------------------------------------------------------------------------- |
| `semantic-commit` | Groups authorized changes into semantic commits and pushes only when requested. |
| `slim-agents-md`  | Reduces always-on agent instructions to essential project conventions.          |

### Infrastructure

| Skill         | Description                                                                                            |
| ------------- | ------------------------------------------------------------------------------------------------------ |
| `k8s-secrets` | Safely manages Kubernetes secret keys, applies authorized changes, and verifies affected workloads.    |
| `k8s-logs`    | Diagnoses Kubernetes workloads through bounded, sanitized logs, events, and rollout status. Read-only. |

## Compatibility

Skills follow the [Agent Skills specification](https://agentskills.io/)
and are designed to work across compatible coding agents.

Use the [Skills CLI](https://github.com/vercel-labs/skills)
to install skills for Pi, Claude Code, Codex, Cursor, OpenCode,
or another supported agent.

Restart the agent session after installation to discover new skills.

## Usage

Describe the task naturally or invoke the relevant skill by name.

Examples:

- Implement this feature using `glasdou-mode`.
- Group these changes into semantic commits.
- Simplify this project's `AGENTS.md`.
- Update the staging Kubernetes secret.
- Diagnose why this deployment is crash-looping.

Skills are independent and can be installed individually.
No specific coding agent or development harness is required.

## License

MIT — see [LICENSE](LICENSE).
