---
name: quality-gates
description: "Require Lefthook pre-commit lint and format checks plus commit-msg semantic validation; use for project setup, implementation, verification, CI, linting, formatting or authorized commits across NestJS, Go, Angular, Flutter and Kotlin."
---

# Quality gates

Lefthook is required for Git-tracked software projects managed by Glasdou Mode. Every new project must configure and document it. For existing projects, reuse and complete their Lefthook configuration; when missing, add the minimal integration as part of authorized project setup or tooling changes. On routine changes with an incompatible legacy setup or restricted scope, preserve the existing checks and explicitly report the missing Lefthook gate and migration needed, rather than silently replacing hooks or claiming compliance. Do not install global tooling, alter unrelated hooks/config or run Git mutations without authorization.

## Required gates
- Commit the repository's Lefthook configuration (typically lefthook.yml) and document a reproducible, pinned project-level installation and hook bootstrap (lefthook install). Use existing dependency management; avoid redundant hook managers.
- pre-commit: require lint and format checks using the appropriate stack tools. Prefer non-mutating checks. Select relevant staged files where tools support independent file analysis; for package-level or graph-dependent tools, check the affected package/module or workspace. Exclude generated/vendor files through explicit tool config.
- commit-msg: require semantic/Conventional Commit subject validation. A valid example is feat(users): add profile endpoint. Recognize feat, fix, refactor, perf, test, docs, build, ci, chore, style, config, revert, optional scope and breaking-change marker (!). Prefer an existing compatible validator; for TS use Commitlint when justified, otherwise the bundled dependency-light [validator](references/check-commit-msg.sh). Adapt allowed types deliberately; do not allow nonsemantic messages by accident.
- Run the same lint/format checks in CI on the appropriate full scope; hooks can be bypassed locally. Validate commit ranges in CI when the project requires enforcement after push. Do not introduce deployment or commit automation.
- Run formatters in write mode only on intentional files; do not enable automatic restaging by default (partial staging can be lost). Never use --no-verify, LEFTHOOK=0, disabled checks, or blanket staging to evade failures. Preserve the user's index/worktree.
- Before completion, run the relevant checks directly even when no commit is requested; hooks alone are not verification. Before an explicitly authorized commit, check installed hooks and run the same gates, then let Git invoke them normally. Never create a commit merely to test hooks. Document blockers honestly.

## Stack defaults
| Stack | Format | Lint |
|---|---|---|
| NestJS / TypeScript backend | Bun + Oxfmt | Bun + Oxlint; compiler checks separately |
| Go | gofmt (or golangci-lint v2 configured gofmt/goimports) | golangci-lint or go vet as minimal baseline |
| Angular | Prettier (Angular template parser); Oxfmt if verified compatible | ESLint + angular-eslint for TS and templates; an alternative only if comparable template coverage |
| Flutter | dart format | flutter analyze using project lints |
| Kotlin / Android | ktlint or Spotless configured with ktlint | ktlint checks plus Android Lint; Detekt optional |
| Other stacks | idiomatic formatter | idiomatic linter/static analysis |

Do not use gofmt as a substitute for lint, or a JS-only linter as a substitute for Angular template lint. Keep package-manager/runtime compatibility, locked dependencies and existing working configs; avoid forcing a second tool for the same job. Use fast checks for day-to-day work and meaningful tests/builds/CI for deeper verification.

Read the [configuration examples](references/examples.md) when implementing hooks. These are starting points, not automatic templates for arbitrary monorepos. Test configuration against the installed tool versions and actual repo layout.
