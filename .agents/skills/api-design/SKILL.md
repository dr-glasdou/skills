---
name: api-design
description: "Design or modify REST APIs, DTO contracts, validation, HTTP errors, pagination and API clients across NestJS and Go."
---

# API design

- Prefer REST, resource-oriented paths and HTTP methods/status semantics. Use GraphQL only when requested or established. Keep successful responses simple; do not introduce global wrappers without need.
- Validate requests at boundaries, distinguish malformed input, authentication/authorization, conflicts, not found and server errors. Enforce authorization per resource; don't leak internal errors.
- Centralize mapping to the following JSON error contract for new APIs; preserve existing contracts unless a migration is requested.

```ts
type ApiError = {
  status: number;
  message: string;
  errors: unknown[];
  stack?: string;
} & ({ traceId: string; code?: string } | { code: string; traceId?: string });
```

status matches HTTP status; message is safe and actionable; errors is always an array (empty when not applicable), with structured field/details when relevant. Require at least one of traceId (request correlation) or code (stable machine-readable category); prefer both when available. Stack only in explicitly local development, never in production or exposed environments. Log diagnostic details securely server-side; never include secrets or sensitive identifiers unnecessarily.

- Use consistent pagination/filtering and deterministic order for lists when required. Avoid overfetching and unbounded queries. Consider idempotency for retried mutations, transactions and conflicts.
- For changed public contracts update relevant docs/clients and add tests for success, validation and failure responses; verify actual status and JSON shape.
