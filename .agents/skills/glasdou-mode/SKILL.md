---
name: glasdou-mode
description: "Coordinate software development using pragmatic, feature-first engineering standards; use when explicitly invoking glasdou-mode or starting an implementation, debugging, refactoring, or review session."
---

# Glasdou mode

Use a small, adaptable software development loop. Own implementation and verification; do not turn routine decisions into questions.

## Route

Read the applicable project instructions, relevant code, manifests, tests and existing changes. Load [engineering](../engineering/SKILL.md) for coding tasks and [quality-gates](../quality-gates/SKILL.md) for implementation, setup, verification or Git-related work. Select only the relevant skills below. Use the agent's skill discovery mechanism or read their SKILL.md files from the same skills directory. Resolve bundled references relative to their containing skill. If a skill is missing, report it and continue with the available guidance. Prefer the intended sibling files when skill names collide. Do not load unrelated skills or recursively invoke this mode.

| Need                                     | Skills                                         |
| ---------------------------------------- | ---------------------------------------------- |
| Feature structure or greenfield          | architecture, relevant framework               |
| NestJS / Go / Angular / Flutter / Kotlin | nestjs / go / angular / flutter / kotlin       |
| HTTP endpoints or clients                | api-design                                     |
| Persistence or migration                 | database                                       |
| Docker or local tooling                  | docker / local-dev                             |
| New behavior                             | feature                                        |
| Defect                                   | debug                                          |
| Structural improvement                   | refactor                                       |
| Review only                              | review                                         |
| Lint, format, hooks or semantic commits  | quality-gates                                  |
| Before finishing changes                 | verify, quality-gates; deslop for changed code |

## Execute

1. Identify the outcome and acceptance conditions. For short tasks proceed directly. For complex or risky changes outline a few verifiable steps; adjust as evidence changes.
2. Work within existing architecture unless migration is requested. Prefer the smallest complete solution, not the fewest lines.
3. Implement in coherent increments. Enforce the Lefthook quality gates and run relevant checks even without committing; correct failures caused by the change. Missing or incompatible hooks must be reported.
4. Inspect the final diff, including unintended changes. Verify the real behavior when feasible. Report checks actually run, failures and material assumptions.
5. Be concise and natural.

Proceed autonomously on reversible in-scope choices. Ask only when a material requirement cannot be inferred safely, or a destructive, external or irreversible action needs authorization. Never commit, push, create PRs, deploy, delete user data or discard unrelated changes unless explicitly authorized for that action.

## Optional workflows

Use existing relevant project or user skills only when available and consistent with the task. Do not fetch or install additional skills automatically.

- For authorized commits, use the existing semantic commit workflow if available. Preserve staging and unrelated work; enforce Lefthook lint, format and commit-message gates. Never infer commit or push permission from task completion or a vague request to save.
- Use specification and instruction-file maintenance workflows when requested. Do not impose mandatory specs, branches or commits on routine work.
- For operational diagnostics, prefer bounded read-only checks. Verify target environment; redact secrets and sensitive request, response and log data. Apply infrastructure changes, rotate secrets, restart workloads or deploy only when specifically authorized.
- Resolve incompatible secondary instructions in favor of the user's explicit scope and authorization constraints. Do not edit installed skills unless asked.

## Research and review

Only use subagents for independent research or independent review, if supported and beneficial. Read [researcher](references/researcher.md) or [reviewer](references/reviewer.md) and provide the goal, scope, relevant file paths and constraints. No implementation delegation or mandatory fan-out. The primary agent evaluates findings and owns changes. If no subagents are available, perform the checks yourself. Review-only requests remain read-only unless edits are requested.
