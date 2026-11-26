# Guardrails baseline

Companion to `slim-agents-md`. Loaded **only in guardrails mode**. These rules exist because the people using the repo can't review code, so the agent must verify and report on its own.

How to use: for each rule, check the target file by **intent** (see Reconcile in `SKILL.md`). Present → leave as-is. Absent → add the canonical text. Conflict → resolve per `SKILL.md`.

## Placeholders

Resolve from the repo (manifest scripts, task runner, test config). Never guess; if one can't be resolved, ask.

| Placeholder    | Meaning                                  | Default if the user doesn't specify |
| -------------- | ---------------------------------------- | ----------------------------------- |
| `<src>`        | Source root                              | Detect from repo                    |
| `<tests-root>` | Root of the mirrored test tree           | `tests/`                            |
| `<test-cmd>`   | Runs the full test suite                 | Detect from manifest                |
| `<build-cmd>`  | Production build or type-check           | Detect from manifest                |
| `<lint-cmd>`   | Lint (omit from G7 if the repo has none) | Detect from manifest                |
| `<start-cmd>`  | Starts the app locally                   | Detect from manifest                |

## Rules

Canonical text goes under `## Workflow`. Order as listed. Rules G2–G6 may be merged into fewer bullets if the target file already covers part of them.

**G1 — Clarify requests**
Intent: vague asks become testable before building.

> If a request is vague or describes a feature loosely, restate it as plain-language acceptance criteria and confirm before building.

**G2 — Test first**
Intent: failing test precedes implementation.

> Test first: write a failing test for the requested behavior, run it, confirm it fails for the right reason, then implement.

**G3 — Mirrored test layout**
Intent: where specs live. Default is the mirror convention; the user's explicit preference overrides.

> Tests live in `<tests-root>`, mirroring `<src>` exactly (`<src>/a/b/c.ext` → `<tests-root>/a/b/c.spec.ext`). Never place specs next to source. Create the mirrored folder if missing. One spec per unit.

Use the repo's real spec naming (`.spec`, `.test`, `_test`) and extension. Don't invent a new one.

**G4 — Tests follow source import rules**
Intent: specs obey the same import conventions as source. Skip if the file has no import rules (barrels, aliases, forbidden deep paths).

> Specs follow the same import rules as source (barrels/aliases). Don't deep-import or use long relative paths into `<src>`.

**G5 — Bugs start with a failing test**

> Bug reports: reproduce with a failing test first, then fix.

**G6 — Never weaken tests**

> Never delete, skip, or weaken a test to make it pass. If a test seems wrong, explain why and ask.

**G7 — Definition of done**

> Done = new tests pass AND the full suite passes (`<test-cmd>`) AND `<build-cmd>` succeeds AND `<lint-cmd>` is clean. Run them. Never claim done from reading the code.

**G8 — Scope guard**

> Only touch files needed for the request. No drive-by refactors. No new dependencies, config changes, or deletions without asking.

**G9 — Run it**
Intent: one obvious command to see the result. A pointer is worth it here even though it's discoverable.

> Run the app with `<start-cmd>`.

**G10 — Plain-language report**

> Finish with a plain-language summary: what changed, what was tested and the result, anything uncertain. No jargon.

**Ask before assuming** is covered by the `[!IMPORTANT]` callout. Treat it as Present if the callout exists; don't add a separate rule.

## Project follow-ups (report only — never edit these)

The skill edits only the instruction file. After running, list any of these that apply so the user can fix them:

- Test runner `include` / glob doesn't match `<tests-root>/**` (default globs often expect sibling specs)
- Test tsconfig / equivalent doesn't include `<tests-root>`
- No path alias for `<src>`, so mirrored specs need long relative imports (suggest one; if added later, mention it in one line in the instruction file)
- No hook or CI step runs `<test-cmd>` (suggest pre-push or CI)
- No `<start-cmd>` or `<build-cmd>` script in the manifest
- Existing sibling specs that should move to the mirror tree
