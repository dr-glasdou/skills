---
name: engineering
description: "Apply pragmatic engineering principles to software changes and code quality decisions; use for implementation, debugging, refactoring and review."
---

# Engineering

- Favor clear, direct solutions that meet actual requirements. Remove dead code in scope rather than adding competing paths. Avoid speculative config, dependencies and layers.
- Identify data shapes, invariants, ownership and state transitions before writing logic. Use types to express valid states; avoid casts and unchecked values as shortcuts.
- For TypeScript prefer strict compiler settings, schema-derived types, unknown at untrusted boundaries and discriminated unions where they simplify state. Avoid unchecked assertions, unnecessary non-null assertions and duplicating schema shapes; do not change a legacy compiler configuration without a task-specific reason.
- Validate untrusted data at entry points; trust validated contracts inside the system. Keep domain invariants enforced where they belong; do not remove legitimate safeguards.
- Search existing implementations before adding helpers. Extract only after meaningful repeated use (rule of three is a guideline), except explicit security, contract or framework boundaries. Similar syntax does not imply shared knowledge.
- Prefer concrete types and readable names, small cohesive units and explicit flow. Explain non-obvious rationale with a short comment when useful; don't narrate obvious code.
- Preserve public behavior and compatibility unless the task changes them. Keep unrelated diffs and dependencies untouched.
- Design retryable operations to be idempotent where retries are expected; avoid hidden shared mutable state; use the simplest concurrency control that preserves invariants.
- Fix causes, not symptoms. When two fixes based on the same assumption fail, test the assumption before attempting another.
- For recurring mistakes, prefer a focused test, type, lint rule or script to adding more prose.
- Keep context focused: inspect precise files, summarize large outputs, load skills on demand. Follow explicit user requirements, applicable project instructions and existing conventions before harness defaults, within host safety constraints.
- Require Lefthook with pre-commit lint/format and commit-msg semantic validation; see [quality-gates](../quality-gates/SKILL.md). Run checks even without committing; never bypass gates.
- Never commit/push/PR unless requested. Preserve dirty worktrees. No unapproved destructive or external actions.
