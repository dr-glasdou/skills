# Guardrails

Apply only when additional safeguards are requested.
Add missing rules without duplicating existing instructions.

## Workflow

- Define observable acceptance criteria. Ask only when essential requirements cannot be safely inferred.
- Test important business logic and regressions. Prefer failing tests before fixes when practical.
- Follow existing test locations, naming and import conventions.
- Never weaken, skip or delete tests merely to make checks pass.
- Run relevant tests, build/type checks, lint and formatting.
- Verify important application behavior where practical.
- Keep changes scoped; avoid unrelated refactors and unnecessary dependencies.
- Never commit, push, deploy or perform destructive actions without explicit authorization.
- Report changes, actual verification results and remaining issues in plain language.

## Project tooling

Resolve commands and paths from existing project configuration.
Never invent commands or claim unavailable checks passed.

When applicable, preserve mandatory Lefthook checks and
semantic commit validation. Report missing tooling or CI
coverage without modifying unrelated project files.
