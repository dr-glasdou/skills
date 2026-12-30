---
name: refactor
description: "Simplify or restructure code while preserving behavior and public contracts; use for duplication, cleanup and maintainability tasks."
---

# Refactor
- Establish the behavior to preserve and current tests; add characterization tests for risky paths where needed.
- Identify real duplication of responsibility, dead code and confusing indirection. Remove obsolete paths before introducing new abstractions when safe.
- Extract meaningful repeated concepts; prefer concrete code for isolated cases. Keep public contracts and migration compatibility unless explicitly requested.
- Do work in independently verifiable steps, avoiding unrelated formatting and architecture migrations. Update all internal callers when changing private APIs; don't remove public compatibility without authorization.
- Run relevant checks and compare behavior/diff. State any intentional behavior change explicitly.
