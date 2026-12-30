---
name: angular
description: "Implement Angular web features using standalone components, Signals, modern template control flow and Tailwind CSS."
---

# Angular

Default layout: src/app/users/{pages,components,services,users.routes.ts}; src/app/shared/{components,directives,pipes,utils,constants}; app.routes.ts and app.config.ts.

- Prefer standalone components and lazy feature routes where useful. Use signals for local synchronous state, computed for derived state, and effects only for genuine side effects. Use RxJS for stream composition, HTTP and cancellation when appropriate; avoid redundant copies of state.
- Use modern @if, @for (with stable track keys), @switch where supported. Favor inject where consistent with project. Keep templates readable; move business behavior out of templates.
- Prefer Tailwind utilities in new projects; reuse shared design primitives and tokens. Keep keyboard, focus, labels, responsive states and error feedback functional.
- Keep HTTP calls typed and in feature services; share only cross-feature behavior, including interceptors when justified. Prefer local state; adopt global state only when needed.
- Use existing Angular/Bun tooling. Verify affected components, relevant interactions and build/type checks. For UI changes inspect actual rendered behavior if possible; compile success alone is insufficient.
- Mandatory quality gates: Lefthook, ESLint with angular-eslint for TS and templates and Prettier; Oxfmt is a possible formatter after compatibility checks. Equivalent established alternatives are acceptable if they cover Angular templates. See [quality-gates](../quality-gates/SKILL.md).
