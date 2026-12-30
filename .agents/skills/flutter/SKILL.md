---
name: flutter
description: "Implement Flutter mobile features with flexible DDD, Riverpod state and Drift persistence."
---

# Flutter

Example: lib/features/recipes/{domain,data,presentation}; lib/shared; lib/main.dart. Add an application layer only when orchestration warrants it.

- Keep domain entities and rules Dart-only where useful. Data layer maps remote/local representations to domain models; repository contracts belong at a consuming boundary when useful.
- Use Riverpod for dependency injection and meaningful shared or async state. Choose provider/notifier types supported by the installed version. Keep transient widget state local. Represent loading, error and data deliberately.
- Use Drift for relational local persistence where appropriate; keep schema, queries, transactions and generated files at the data boundary. Version migrations; test upgrades and avoid destructive fallback.
- Compose small meaningful widgets, keep business decisions out of build methods and respect lifecycle/cancellation. Do not introduce a use case, mapper, repository or provider for every trivial operation.
- Preserve existing navigation and generation tooling. Run dart format, flutter analyze and relevant flutter test; run generation only as required by the existing project. Verify UI flows if tooling permits.
- Mandatory quality gates: Lefthook with dart format check and flutter analyze. Run tests separately. See [quality-gates](../quality-gates/SKILL.md).
