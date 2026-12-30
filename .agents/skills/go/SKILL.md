---
name: go
description: "Implement or review idiomatic Go APIs and feature-first packages; use for handlers, services, persistence, concurrency and Go tests."
---

# Go

Default layout: cmd/api/main.go; internal/users/{handler.go,service.go,model.go}; internal/common/{middleware,database,response}. Add feature files only as needed.

- Use standard library or the project's existing HTTP framework. Pick a new router only for requirements that justify it; no mandated framework.
- Keep wiring in main/composition, feature HTTP handlers thin, business logic in feature packages. Prefer explicit constructors and concrete types; use small consumer-owned interfaces when needed. Avoid generic service/repository scaffolding.
- Propagate context for I/O; honor cancellation and timeouts. Handle errors explicitly, wrap with actionable context, map to HTTP in boundary code. Use parameterized queries and close resources.
- Prefer straightforward structs and package-level functions over artificial classes. Validate decoded requests, handle malformed JSON, enforce domain invariants. Use bounded concurrency and clean shutdown when necessary.
- Format with gofmt; run go test on affected packages (or ./... when reasonable), go vet if appropriate and race tests when concurrency changed. Test observable HTTP/domain behavior, not internals.
- Mandatory quality gates: Lefthook with gofmt (or equivalent golangci-lint formatter) and golangci-lint or go vet. Format and lint are distinct checks; run relevant tests separately. See [quality-gates](../quality-gates/SKILL.md).
