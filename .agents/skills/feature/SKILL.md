---
name: feature
description: "Implement requested features in small verifiable units; use when adding new behavior, screens, endpoints or capabilities."
---

# Feature
1. Determine concrete acceptance criteria and relevant current behavior; inspect existing patterns.
2. For complex cross-feature or data-contract work, sketch data flow, boundaries and ordered checks. For routine work skip formal planning.
3. Implement the simplest complete vertical slice. Handle realistic success, empty, error and edge states; preserve unrelated behavior.
4. Add behavior tests for important domain rules, boundary contracts and regressions. Run and fix checks incrementally.
5. Review changed code with deslop, verify acceptance criteria and report evidence. No speculative requirements or unrelated cleanup.
