---
name: review
description: "Perform evidence-based code review of diffs or proposed changes; use for independent review, correctness, security and regression assessment."
---

# Review
- Read task scope, diff, changed files and relevant callers/contracts. Identify actual defects with concrete scenarios, not stylistic speculation.
- Prioritize correctness, security, data loss, error handling, concurrency, contract changes, architecture compliance and missing high-value tests.
- Trace beyond the local diff when a contract, schema, dependency or shared utility changes. Identify the critical assumption that would make the change safe and check it with real code when feasible.
- Check existing conventions before flagging differences. Prefer observations with file/line, severity, impact, and a minimal fix direction.
- Do not modify code on review-only tasks. Independent reviewer subagent is optional for substantial work; provide scope and files without leading conclusions.
- Report findings ordered by severity, then verification gaps. If no actionable issues found, say so without implying exhaustive certainty.
