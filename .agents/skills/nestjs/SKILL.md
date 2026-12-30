---
name: nestjs
description: "Implement or review NestJS API features, controllers, services, DTOs, Zod validation and optional repositories."
---

# NestJS

Default layout: src/users/{users.module.ts,users.controller.ts,users.service.ts,dto/}; src/common/{filters,guards,utils,constants}; app.module.ts and main.ts.

- Controllers translate HTTP input/output and delegate business behavior. Services implement feature rules and coordinate dependencies; use Nest dependency injection and module exports.
- Validate external requests with Zod using the project's supported integration, including params/query/body; derive types from schemas where practical. Preserve existing validation libraries unless migrating.
- Add a repository only when persistence complexity, test isolation or alternate storage justifies it; do not create an interface and implementation for each simple service.
- Use centralized exception handling and the api-design contract; keep sensitive metadata out of responses. Prefer built-in Nest mechanisms where adequate.
- For TypeScript SQL prefer Drizzle/PostgreSQL; MongoDB for document-shaped needs; use database skill when changing schemas.
- Use Bun for new TS projects; respect existing lockfiles and Nest runtime compatibility. Run project lint/typecheck/build and focused service/HTTP regression tests.
- Mandatory quality gates: Lefthook with Bun, Oxlint and Oxfmt for compatible new NestJS projects; use existing alternatives only when migration is out of scope. Run compiler checks separately. See [quality-gates](../quality-gates/SKILL.md).
