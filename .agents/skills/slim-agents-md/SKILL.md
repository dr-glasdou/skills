---
name: slim-agents-md
description: Rewrites always-on agent instruction files (AGENTS.md, CLAUDE.md, COPILOT.md, .cursor/rules) into short, stack-agnostic conventions that change agent behavior — cutting catalogs, architecture summaries, command encyclopedias, API inventories, and generic best practices so less context is sent to the model on every turn. Optional guardrails mode also ensures a baseline of process rules (TDD with mirrored test folders, verify-before-done, scope guard, plain-language reporting) for repos that non-programmers will vibe-code in; each rule is added only if the file doesn't already have it or an equivalent. Use on any repo (frontend, NestJS, Go, Python, monorepos, etc.) whenever the user asks to slim, shorten, optimize, declutter, or reduce tokens in AGENTS.md / agent instructions; to turn a project summary into conventions; to improve context budget; or to harden an agent file for non-programmers / add TDD guardrails. Do not use for ordinary README edits, product docs, or code refactors unrelated to agent instruction files.
argument-hint: "[path to AGENTS.md] [guardrails] — both optional; path defaults to nearest AGENTS.md / CLAUDE.md"
---

# slim-agents-md — Turn agent instructions into lean conventions

Always-on files (`AGENTS.md` and similar) are included on **every** request. Goal: **minimum effective dose** — only instructions that change agent behavior in ways this repo requires.

Prefer **conventions** (do / don't / point-to-file) over **project summaries** (inventories, architecture tours, command encyclopedias).

Works for any stack. Infer the project's language, layout, and runners from the repo — do **not** inject frontend-, Angular-, Nest-, or Go-specific rules unless they already appear in the target file.

Optional arguments: `$ARGUMENTS` (a path, the word `guardrails`, or both)

Read `checklist.md` (same directory) when classifying ambiguous blocks.

Also add this block at the top of the target file (skip if an equivalent callout already exists):

```markdown
> [!IMPORTANT]
> Before writing code, if anything is ambiguous (missing env values, provider choice, scope, conflicts with these guidelines), ask first. Don't guess or invent values.
```

## Modes

**Default** — lean conventions for developers. The agent is trusted to do obvious things on its own.

**Guardrails** — for files used by people who can't review code (bosses, designers, PMs vibe-coding). Their failure mode is not "agent does the wrong thing" but "agent silently skips verification and nobody notices." Process rules the agent can't self-enforce earn their tokens here.

Turn guardrails on when `$ARGUMENTS` contains `guardrails`, or the user says the project will be used by non-programmers, or asks for TDD / robustness / vibe-coding safety. If unclear, ask once.

In guardrails mode:

- Read `guardrails.md` (same directory) — the baseline rule set.
- Reconcile the baseline against the target file (see **Reconcile**).
- Add a `## Workflow` section directly after the callout.
- Prefer hard wording ("must", "never") over defaults for process rules; non-programmers can't review judgment calls.
- Line target rises to roughly **≤ 120 lines**.

## Inspect

1. Resolve the target file:
   - If `$ARGUMENTS` contains a path, use it.
   - Else prefer the first that exists in the workspace root (then cwd): `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `COPILOT.md`.
   - If several exist and the choice is unclear, list them and ask — don't guess.
2. Read the full target file.
3. Skim discoverable sources so you know what to **point at** instead of **copy**: `README*`, build/task runners (`Makefile`, `package.json`, `go.mod`, `pyproject.toml`, `Cargo.toml`, `Taskfile*`, etc.), shared packages/modules, and CI / hooks.
4. Guardrails mode only: also find the test runner and config, the existing test layout, the test / build / lint / start commands, any path aliases, and whether hooks or CI run tests. These fill the baseline placeholders and feed the project follow-ups.

## Safety

- **Edit only the instruction file.** Do not rewrite README, source, or config "while you're at it." Project-side gaps are _reported_, never fixed (see Summary).
- **Do not invent rules** the original file never stated. You are editing, not authoring policy. Exceptions, and only these:
  - Rules the user explicitly requested in this session (e.g. "mirror the test folders"). List them in the plan as additions.
  - Guardrails-mode baseline rules from `guardrails.md`. List them in the plan as additions.
- **Do not add stack conventions from your training data** (naming prefixes, folder layouts, framework defaults) that weren't in the file.
- **Do not move cut content into another always-on file** — that defeats the point.
- **Destructive ops** (clean reinstalls, wiping lockfiles, force-pushes): if the target mentions them, keep an "ask before running" constraint.
- Never fill a placeholder (`<test-cmd>`, `<tests-root>`, …) with a guess. Resolve it from the repo or ask.
- If the entire file is redundant with the repo, say so and ask before deleting it.

## Classify

For every section / paragraph, pick one action:

| Action      | When                                                                                                                                                                             |
| ----------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Keep**    | Tool/process musts the agent would miss; non-obvious project defaults; hard constraints; pointers to canonical sources; external-doc / MCP rules with clear when-to-skip         |
| **Rewrite** | Useful rule buried in a catalog — keep the rule, drop the inventory                                                                                                              |
| **Cut**     | Directory trees, module maps, exhaustive API/type/component catalogs, full command lists, config dumps, README clones, generic "write clean code" advice, duplicate restatements |

**Inclusion test (required):** _Would the agent behave incorrectly **or silently skip verification** without this line?_ If no → cut. When unsure → cut.

The second clause only matters in guardrails mode. In default mode, apply the first clause alone.

## Reconcile (guardrails mode only)

For each rule in `guardrails.md`, compare by **intent, not wording** against the target file (including the `[!IMPORTANT]` callout):

| Status       | Meaning                                               | Action                                                                                                                                                |
| ------------ | ----------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Present**  | The file already says this or something equivalent    | Leave as-is. Do not reword it to match the baseline. Still apply normal Keep/Rewrite/Cut.                                                             |
| **Absent**   | Nothing in the file covers the intent                 | Add the baseline text under `## Workflow`, placeholders filled from the repo.                                                                         |
| **Conflict** | The file says something that contradicts the baseline | If the user's explicit request this session decides it (e.g. mirrored tests vs. sibling specs), the request wins; replace and flag it. Otherwise ask. |

Partial overlap counts as Present if the missing part is trivial; otherwise extend the existing bullet instead of adding a duplicate.

## Rewrite

- Imperative bullets; one rule per line
- Prefer **pointers** over **copies** (path to the package / module / doc, not a pasted inventory)
- Prefer **defaults / exceptions** over tutorials
- Target roughly **≤ 80–100 lines** (≤ 120 in guardrails mode) unless the user asks otherwise
- No persona preamble ("You are an expert…")
- No empty section headers
- Preserve meaning of kept rules; tighten wording only
- Section names should match **this** repo (e.g. Go / Nest / Python / Frontend) — don't force a UI "Design system" section on a backend project

Suggested shape (omit empty sections; rename to fit the stack):

```markdown
# Conventions

## Workflow <!-- guardrails mode only: requests, TDD loop, definition of done, scope, reporting -->

## Language / framework <!-- only non-obvious do/don't for this stack -->

## Layout <!-- pointers to shared packages/modules; reuse-before-add -->

## Tooling <!-- runners, hooks, docs/MCP when/skip -->
```

## Plan

Show before writing:

1. Target path and mode (default / guardrails)
2. Approximate before → after size (lines)
3. Cut / keep / rewrite bullets (short; group by reason)
4. Guardrails mode: baseline rules **added**, **already present** (left as-is), and any **conflicts** with how each was resolved
5. The proposed new file content (or a tight outline if huge)

Proceed if unambiguous; ask only on real uncertainty (wrong file, delete-entirely, an unresolved conflict, an unresolvable placeholder, or a rule that looks like a business decision).

## Execute

1. Write the optimized file to the target path.
2. Do not create parallel `AGENTS.slim.md` unless the user asked for a review-only pass.

## Summary

Report:

- Path updated and mode used
- Line count before → after
- Top cuts (what class of noise left)
- What was preserved and why (one short list)
- Guardrails mode: which baseline rules were added vs. already present
- Guardrails mode: **project follow-ups** — gaps outside the instruction file that you did not touch (see `guardrails.md`), as a short checklist for the user
