---
name: kotlin
description: "Implement native Android Kotlin features with flexible DDD, Jetpack Compose, ViewModel and StateFlow."
---

# Kotlin

Example packages: features.recipes.domain, features.recipes.data, features.recipes.presentation; shared for actual cross-feature code.

- Prefer Jetpack Compose and unidirectional data flow. ViewModel exposes immutable StateFlow UI state and accepts user events; collect state lifecycle-aware. Keep transient composable state local and stable keys for lists.
- Use structured coroutine scopes; inject dispatchers where testability warrants it, avoid blocking the main thread, preserve cancellation. Model UI loading/data/error and domain rules explicitly.
- Keep business decisions out of composables and Android dependencies out of the domain where practical. Repository/data boundaries should reflect actual complexity, not boilerplate.
- Reuse project DI, navigation and persistence conventions; no default database or DI framework is mandated. Add use cases only for meaningful orchestration.
- Run project Gradle tasks for relevant unit tests, lint and module assembly. Test ViewModel/domain behavior; use Compose tests for important UI behavior when feasible.
- Mandatory quality gates: Lefthook with ktlint or Spotless for formatting and style validation, plus Android Lint; Detekt only where justified. Use actual Gradle tasks. See [quality-gates](../quality-gates/SKILL.md).
