# Cut / keep checklist

Companion to `slim-agents-md`. Load when a block is ambiguous. Examples below are illustrative across stacks — apply the _pattern_, not the stack.

## Always cut

- Persona / expertise fluff
- Language or framework identity the repo already makes obvious (`go.mod`, `package.json`, `pyproject.toml`, imports)
- File trees and folder tours
- Exhaustive task-runner / script encyclopedias when `make help`, README, or the manifest already lists them
- Pasted config dumps (env var tables, full token/theme dictionaries, OpenAPI endpoint catalogs, protobuf field lists)
- Shared-library / component / DTO API tables (point to the package; agent reads sources)
- Architecture / data-flow essays
- CI / hook narratives already encoded in workflow or hook config files
- Generic quality slogans ("maintainable", "scalable", "follow existing patterns")
- Duplicate sections that restate the same rule
- Linter-catchable footguns when lint already runs in hooks/CI (e.g. a specific rule ID and its explanation)

## Usually keep

- "Never run X when task-runner target Y exists"
- "Ask before destructive setup"
- Project footguns: defaults or patterns agents still get wrong _here_
- Required patterns and forbidden ones **with a replacement**
- Enforced quality bars that tooling/reviews actually require (coverage, lint gate, a11y, API compatibility — only if present)
- Where shared code / contracts live + reuse-before-add
- External docs / MCP: when to fetch and when to skip
- Commit or PR standards if hooks or CI enforce them

## Guardrails mode: also keep

Generic-sounding process rules pass the inclusion test here, because nobody reviewing the output can catch the agent skipping them.

- Test-first loop and the test layout rule (stated once)
- Definition of done, including "never claim done without a passing run"
- Request clarification (vague ask → acceptance criteria → confirm)
- Scope guard (no drive-by refactors, no new dependencies without asking)
- One-command "how to run it"
- Plain-language reporting rule
- "Never delete or weaken a test to make it pass"

Still cut in guardrails mode: testing philosophy essays, framework testing tutorials, coverage-number slogans with no enforcing tool.

## Rewrite instead of keep-as-is

| Bloated                                     | Convention form                                                                          |
| ------------------------------------------- | ---------------------------------------------------------------------------------------- |
| Full design-token / theme dump              | `Tokens live in <path>. Use the project's utilities/tokens — don't hardcode raw values.` |
| Shared UI / DTO / client API table          | `Shared code: <path> — reuse before adding. Follow existing naming there.`               |
| Long script/target list + hook essay        | `Run via <runner> (<help command>). Don't bypass the runner when a target exists.`       |
| Same rule restated in 3 sections            | One bullet under the relevant section                                                    |
| Pasted env/config matrix                    | `Config: <path or tool>. Required secrets: ask; never invent values.`                    |
| Test tutorial / testing philosophy essay    | `Tests mirror <src> under <tests-root>/. Write the failing test first, then the code.`   |
| Long "how to start the project" walkthrough | `Run it: <start-cmd>.`                                                                   |

## Reconciling guardrails baseline rules

- Match by **intent**, not wording. "Always write specs before implementation" = Present for test-first.
- Present → leave as-is, even if worded differently or more verbosely than the baseline. Trim only if it fails the inclusion test.
- Present but weaker (e.g. "write tests where sensible") → extend that bullet to the hard form instead of adding a second one.
- Conflict with an explicit session request → request wins; flag it in the plan.
- Never add the same intent twice, including in the `[!IMPORTANT]` callout (it already covers "ask before assuming").

## Done when

- Almost every line fails "agent would do this anyway" (default mode), or fails "agent would do this anyway _and_ a non-programmer would notice if it didn't" (guardrails mode)
- Inventories replaced by paths
- No stack-specific advice was added that wasn't in the original (baseline rules and explicit requests excepted, and listed in the plan)
- Each baseline intent appears exactly once (guardrails mode)
- File is short enough that a human would actually maintain it
