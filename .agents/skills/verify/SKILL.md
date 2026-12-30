---
name: verify
description: "Verify implementation outcomes, behavior tests, regression checks and real runtime artifacts before reporting completion."
---

# Verify

- Identify the acceptance conditions and the actual observable output that proves each. Choose relevant commands from existing tooling; do not invent passing results.
- Read [quality-gates](../quality-gates/SKILL.md) and verify relevant Lefthook lint/format commands directly; ensure missing hook setup is disclosed and semantic validation is in place before authorized commits.
- Run focused tests first, then appropriate wider build/lint/typecheck/tests. Add tests for important business logic and bugs; assert observable behavior over private implementation details.
- Where relevant, exercise actual HTTP responses, UI interactions, persistence behavior or container startup. Compilation is useful but not a substitute for runtime evidence.
- Read the diff and check changed files, generated artifacts and unexpected edits. Never discard unrelated user changes.
- Fix failures introduced by this task, rerun the checks. Distinguish pre-existing failures, unrun checks and blockers; never weaken tests just to pass.
- Report specific commands and outcomes. For measured performance claims compare like-for-like inputs/environment, repeat where sensible, count errors, verify the work actually happened and describe limitations. Avoid declaring a winner if results are inconclusive.
