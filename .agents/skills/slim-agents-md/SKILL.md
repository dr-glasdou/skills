---
name: slim-agents-md
description: Simplify agent instruction files such as AGENTS.md, CLAUDE.md and project rules into concise, actionable conventions. Use when asked to reduce instruction size, remove redundancy or improve context efficiency.
---

# Slim agent instructions

Keep only instructions that materially change agent behavior.
Prefer conventions and source pointers over project summaries.

## Workflow

1. Resolve the requested instruction file, or prefer the nearest applicable AGENTS.md.
2. Read it fully. Inspect relevant manifests, tooling, CI, hooks, shared code and inherited instructions.
3. Remove redundancy and rewrite useful rules concisely.
4. Verify that required constraints and their meaning are preserved.
5. Update only the target file.

## Keep

- Non-obvious project conventions and constraints.
- Required tooling, verification and security rules.
- Project-specific exceptions and known pitfalls.
- Paths to shared code and canonical documentation.
- Authorization boundaries and destructive-operation restrictions.

## Cut

- Discoverable stack information and directory trees.
- API catalogs, configuration dumps and command inventories.
- Generic best practices, tutorials and persona instructions.
- Repeated rules and instructions already covered by applicable shared guidance.

Replace useful inventories with short pointers.

## Rules

- Do not invent project policies or technical values.
- Preserve existing conventions unless migration is requested.
- Do not remove uncertain safety or business constraints.
- Do not duplicate instructions in another always-loaded file.
- Add shared skill references only when available and authorized.
- Ask only when the target, requirements or conflicting rules cannot be safely resolved.
- Aim for 20–40 lines when practical; completeness takes priority.

## Guardrails

Read guardrails.md when explicitly requested or when the project
requires additional verification for non-technical maintainers.
Add only missing safeguards; reconcile conflicting rules.

## Completion

Report the updated path, before/after line count, important
rules preserved, additions and unresolved project gaps.
