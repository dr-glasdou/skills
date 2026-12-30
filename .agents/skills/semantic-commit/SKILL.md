---
name: semantic-commit
description: Group authorized Git changes into semantic commits and optionally push them. Use only when the user explicitly requests a commit or push. Never commit automatically after completing a task.
---

# Semantic commits

Create focused, meaningful commits that preserve existing work
and follow the project's Git conventions.

## Inspect

- Review the branch, status, staged and unstaged diffs, untracked files and recent commit history.
- Determine the authorized scope and group changes by intent.
- Stop on unresolved conflicts, an active merge/rebase, or a detached HEAD.
- Check files and changed content for secrets before staging.
- Never expose credentials or stage sensitive files.

## Grouping

- Prefer cohesive commits over one commit per file.
- Separate unrelated changes and order dependent commits logically.
- Stage explicit paths or selected hunks only.
- Preserve previously staged changes and unrelated work.
- Never use blanket reset, git add -A or git add .
- If authorized changes cannot be isolated safely, ask before proceeding.
- Outline commit groups only when multiple commits or mixed changes make the task complex.

## Messages

Use Conventional Commits:

    type(scope): description

Allowed types: feat, fix, refactor, perf, test, docs, build, ci, chore, style, config, revert.

- Use imperative, lowercase descriptions without trailing periods.
- Prefer concise subjects; aim for 50 characters.
- Include scope when it improves clarity.
- Match the repository's established language and conventions.
- Add a body only when it provides meaningful context.
- Use ! and a BREAKING CHANGE footer for breaking changes.
- Reference issue or specification identifiers when relevant.
- Respect the project's commit-message validator.

## Verification

Load quality-gates when available.

- Run required lint, formatting and relevant tests.
- Require Lefthook and semantic commit validation.
- Inspect the staged diff before each commit.
- Fix hook failures within the authorized scope and retry safely.
- Stop if signing, missing tooling or unrelated failures block progress.
- Never bypass hooks, weaken checks or claim unverified success.

## Execute

- Commit only when explicitly requested.
- Stage and commit each authorized group.
- Never amend, force-push, discard changes or modify the stash.
- Never include unrelated pre-staged changes without authorization.

For push-only requests, push existing commits without creating new commits.

Push only when explicitly requested, using the current branch and its configured upstream. Require additional confirmation before pushing directly to main, master or a protected branch.

Do not create an upstream or change the remote without authorization.

## Completion

Report commit hashes and messages, verification results, remaining changes and push status. If no push was requested, leave commits local.
